import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import '../../data/repository/home_repository.dart';
import '../../../Retail/data/models/list_retail_sales_model.dart';

part 'home_event.dart';
part 'home_state.dart';

// Home sayfası cache mekanizması
class _HomeCache {
  static HomeLoaded? _cachedData;
  static bool _isLoading = false;

  static HomeLoaded? get cachedData => _cachedData;
  static bool get hasCache => _cachedData != null;
  static void setCache(HomeLoaded data) => _cachedData = data;
  static void clearCache() => _cachedData = null;
  static bool get isLoading => _isLoading;
  static void setLoading(bool loading) => _isLoading = loading;
}

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository _homeRepository;

  HomeBloc({required HomeRepository homeRepository})
      : _homeRepository = homeRepository,
        super(HomeInitial()) {
    on<LoadHomeDataEvent>(_onLoadHomeData);
    on<RefreshHomeDataEvent>(_onRefreshHomeData);
  }

  // Cache'i temizle (sayfa yenilendiğinde çağrılabilir)
  static void clearCache() {
    _HomeCache.clearCache();
  }

  Future<void> _onLoadHomeData(
    LoadHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    // Cache varsa cache'den yükle
    if (_HomeCache.hasCache) {
      if (kDebugMode) {
        print('🏠 Home: Cache\'den veri yükleniyor');
      }
      emit(_HomeCache.cachedData!);
      return;
    }

    // Eğer başka bir handler yükleme yapıyorsa bekle
    if (_HomeCache.isLoading) {
      if (kDebugMode) {
        print('⏳ Home: Başka bir yükleme devam ediyor, bekleniyor...');
      }
      // Maksimum 5 saniye bekle
      for (int i = 0; i < 50; i++) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (_HomeCache.hasCache) {
          if (kDebugMode) {
            print('✅ Home: Cache\'den veri yüklendi (bekleme sonrası)');
          }
        emit(_HomeCache.cachedData!);
          return;
        }
        if (!_HomeCache.isLoading) {
          break;
        }
      }
      // Eğer hala yükleniyorsa, yeni bir yükleme başlatma
      if (_HomeCache.isLoading) {
        if (kDebugMode) {
          print('⚠️ Home: Yükleme çok uzun sürdü, işlem iptal ediliyor');
        }
        return;
      }
    }

    _HomeCache.setLoading(true);
    emit(HomeLoading());
    try {
      final now = DateTime.now();
      final previousMonth = DateTime(now.year, now.month - 1, 1);
      final twoMonthsAgo = DateTime(now.year, now.month - 2, 1);
      
      if (kDebugMode) {
        print('📅 Veriler paralel olarak çekiliyor...');
        print('   - Mevcut Ay: ${now.month}/${now.year}');
        print('   - Önceki Ay: ${previousMonth.month}/${previousMonth.year}');
        print('   - 2 Ay Önce: ${twoMonthsAgo.month}/${twoMonthsAgo.year}');
      }
      
      // Tüm verileri paralel olarak çek (performans için)
      final results = await Future.wait([
        _homeRepository.getRecentSales(10),
        _homeRepository.getMonthlySales(now),
        _homeRepository.getMonthlySales(previousMonth),
        _homeRepository.getMonthlySales(twoMonthsAgo),
        _homeRepository.getMonthlyExpenses(now),
      ]);
      
      final recentSalesResponse = results[0] as dynamic;
      final currentMonthResponse = results[1] as dynamic;
      final previousMonthResponse = results[2] as dynamic;
      final twoMonthsAgoResponse = results[3] as dynamic;
      final currentMonthExpensesResponse = results[4] as dynamic;
      
      // LOG: Mevcut ay response durumu
      if (kDebugMode) {
        if (currentMonthResponse == null) {
          print('❌ Mevcut Ay Verisi: NULL - API\'dan veri gelmedi');
        } else if (currentMonthResponse.success != true) {
          print('❌ Mevcut Ay Verisi: BAŞARISIZ');
          print('   Hata Mesajı: ${currentMonthResponse.message}');
        } else {
          print('✅ Mevcut Ay Verisi: BAŞARILI');
          print('   Çekilen Satış Sayısı: ${currentMonthResponse.data?.length ?? 0}');
        }
      }

      if (recentSalesResponse != null && recentSalesResponse.success == true) {
        final recentSales = recentSalesResponse.data ?? <ListRetailSalesModel>[];

        // LOG: Son satışlar
        if (kDebugMode) {
          print('📊 === ANA SAYFA VERİLERİ ===');
          print('📦 Son Satışlar (${recentSales.length} adet):');
          for (var i = 0; i < recentSales.length && i < 5; i++) {
            final sale = recentSales[i];
            print('  ${i + 1}. ${sale.saleNumber} - ${sale.customer.fullName}');
            print('     Tarih: ${sale.saleDate}');
            print('     Tutar: ${sale.totalAmount} ${sale.currency}');
            print('     Durum: ${sale.status}');
          }
        }

        // Mevcut ay toplamını hesapla
        double monthlyTotal = 0.0;
        String currency = 'TRY';
        int currentMonthCount = 0;
        
        if (currentMonthResponse != null && currentMonthResponse.success == true) {
          final currentMonthSales = currentMonthResponse.data ?? [];
          if (kDebugMode) {
            print('📅 Mevcut Ay Satışları: ${currentMonthSales.length} adet çekildi');
          }
          for (var sale in currentMonthSales) {
            // Sadece mevcut ayın satışlarını topla
            if (sale.saleDate.year == now.year && sale.saleDate.month == now.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              monthlyTotal += amount;
              currency = sale.currency;
              currentMonthCount++;
            }
          }
          
          // LOG: Ay verileri
          if (kDebugMode) {
            print('💰 Mevcut Ay Toplamı:');
            print('   Ay: ${now.month}/${now.year}');
            print('   Bu Ay Satış Sayısı: $currentMonthCount');
            print('   Toplam Tutar: $monthlyTotal $currency');
          }
        }

        // Büyüme yüzdesini hesapla
        double? growthPercentage;
        double previousMonthTotal = 0.0;
        int previousMonthCount = 0;
        
        if (previousMonthResponse != null && previousMonthResponse.success == true) {
          final previousMonthSales = previousMonthResponse.data ?? [];
          if (kDebugMode) {
            print('📅 Önceki Ay Satışları: ${previousMonthSales.length} adet çekildi');
          }
          
          for (var sale in previousMonthSales) {
            if (sale.saleDate.year == previousMonth.year && 
                sale.saleDate.month == previousMonth.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              previousMonthTotal += amount;
              previousMonthCount++;
            }
          }

          if (previousMonthTotal > 0) {
            growthPercentage = ((monthlyTotal - previousMonthTotal) / previousMonthTotal) * 100;
          }
          
          // LOG: Büyüme hesaplaması
          if (kDebugMode) {
            print('📈 Büyüme Analizi:');
            print('   Önceki Ay (${previousMonth.month}/${previousMonth.year}): $previousMonthCount satış, $previousMonthTotal $currency');
            print('   Mevcut Ay (${now.month}/${now.year}): $currentMonthCount satış, $monthlyTotal $currency');
            print('   Büyüme: ${growthPercentage?.toStringAsFixed(2) ?? "N/A"}%');
          }
        }

        // Pie chart verileri: Toplam gelir ve işletme giderleri (mevcut ay)
        double totalRevenue = monthlyTotal; // Mevcut ayın toplam satışları
        double totalExpenses = 0.0;
        
        // Mevcut ayın işletme giderlerini hesapla (zaten paralel çekildi)
        if (currentMonthExpensesResponse != null && currentMonthExpensesResponse.success == true) {
          final expenses = currentMonthExpensesResponse.data ?? [];
          for (var expense in expenses) {
            // Sadece mevcut ayın faturalarını topla
            final issueDate = DateTime.tryParse(expense.issueDate);
            if (issueDate != null && 
                issueDate.year == now.year && 
                issueDate.month == now.month) {
              totalExpenses += expense.amounts.payableAmount;
            }
          }
        }
        
        // Area chart verileri: Son 3 ay (2 ay önce, 1 ay önce, şu anki ay)
        // NOT: Tüm veriler zaten paralel çekildi, sadece hesaplama yapıyoruz
        final List<Map<String, dynamic>> monthlyChartData = [];
        final monthNames = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
          'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];
        
        // 2 ay önceki ayın verilerini hesapla (zaten paralel çekildi)
        double twoMonthsAgoTotal = 0.0;
        if (twoMonthsAgoResponse != null && twoMonthsAgoResponse.success == true) {
          final twoMonthsAgoSales = twoMonthsAgoResponse.data ?? [];
          for (var sale in twoMonthsAgoSales) {
            if (sale.saleDate.year == twoMonthsAgo.year && 
                sale.saleDate.month == twoMonthsAgo.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              twoMonthsAgoTotal += amount;
            }
          }
        }
        
        // Önceki ayın toplamını hesapla (zaten çekilmiş veriden)
        double previousMonthTotalForChart = 0.0;
        if (previousMonthResponse != null && previousMonthResponse.success == true) {
          final previousMonthSalesForChart = previousMonthResponse.data ?? [];
          for (var sale in previousMonthSalesForChart) {
            if (sale.saleDate.year == previousMonth.year && 
                sale.saleDate.month == previousMonth.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              previousMonthTotalForChart += amount;
            }
          }
        }
        
        // Grafik verilerini oluştur (2 ay önce, 1 ay önce, şu anki ay)
        monthlyChartData.add({
          'month': monthNames[twoMonthsAgo.month - 1],
          'amount': twoMonthsAgoTotal,
        });
        monthlyChartData.add({
          'month': monthNames[previousMonth.month - 1],
          'amount': previousMonthTotalForChart,
        });
        monthlyChartData.add({
          'month': monthNames[now.month - 1],
          'amount': monthlyTotal,
        });

        // LOG: Özet
        if (kDebugMode) {
          print('✅ ANA SAYFA VERİLERİ YÜKLENDİ');
          print('   - Son Satışlar: ${recentSales.length} adet');
          print('   - Ay Toplamı: $monthlyTotal $currency');
          print('   - Büyüme: ${growthPercentage?.toStringAsFixed(2) ?? "N/A"}%');
          print('   - Toplam Gelir (Pie): $totalRevenue $currency');
          print('   - İşletme Giderleri (Pie): $totalExpenses $currency');
          print('   - Area Chart (Son 3 ay):');
          for (var data in monthlyChartData) {
            print('     ${data['month']}: ${data['amount']} $currency');
          }
          print('===============================\n');
        }

        final loadedState = HomeLoaded(
          recentSales: recentSales,
          monthlyTotalAmount: monthlyTotal,
          growthPercentage: growthPercentage,
          currency: currency,
          totalRevenue: totalRevenue,
          totalExpenses: totalExpenses,
          monthlyChartData: monthlyChartData,
        );
        
        // Cache'e kaydet
        _HomeCache.setCache(loadedState);
        emit(loadedState);
      } else {
        // Hata durumunda cache varsa onu kullan
        if (_HomeCache.hasCache) {
          emit(_HomeCache.cachedData!);
        } else {
          emit(HomeError(
            message: recentSalesResponse?.message ?? 'Ana sayfa verileri yüklenirken bir hata oluştu',
          ));
        }
      }
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      if (_HomeCache.hasCache) {
        emit(_HomeCache.cachedData!);
      } else {
        emit(HomeError(
          message: 'Ana sayfa verileri yüklenirken bir hata oluştu: ${e.toString()}',
        ));
      }
    } finally {
      _HomeCache.setLoading(false);
    }
  }

  Future<void> _onRefreshHomeData(
    RefreshHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    // Refresh yapıldığında cache'i temizle
    _HomeCache.clearCache();
    
    try {
      final now = DateTime.now();
      final previousMonth = DateTime(now.year, now.month - 1, 1);
      final twoMonthsAgo = DateTime(now.year, now.month - 2, 1);
      
      if (kDebugMode) {
        print('🔄 Veriler yenileniyor (paralel)...');
      }
      
      // Tüm verileri paralel olarak çek (performans için)
      final results = await Future.wait([
        _homeRepository.getRecentSales(10),
        _homeRepository.getMonthlySales(now),
        _homeRepository.getMonthlySales(previousMonth),
        _homeRepository.getMonthlySales(twoMonthsAgo),
        _homeRepository.getMonthlyExpenses(now),
      ]);
      
      final recentSalesResponse = results[0] as dynamic;
      final currentMonthResponse = results[1] as dynamic;
      final previousMonthResponse = results[2] as dynamic;
      final twoMonthsAgoResponse = results[3] as dynamic;
      final currentMonthExpensesResponse = results[4] as dynamic;

      if (recentSalesResponse != null && recentSalesResponse.success == true) {
        final recentSales = recentSalesResponse.data ?? <ListRetailSalesModel>[];

        // LOG: Son satışlar (Refresh)
        if (kDebugMode) {
          print('🔄 ANA SAYFA VERİLERİ YENİLENİYOR...');
          print('📦 Son Satışlar (${recentSales.length} adet)');
        }

        // Mevcut ay toplamını hesapla
        double monthlyTotal = 0.0;
        String currency = 'TRY';
        int currentMonthCount = 0;
        
        if (currentMonthResponse != null && currentMonthResponse.success == true) {
          final currentMonthSales = currentMonthResponse.data ?? [];
          for (var sale in currentMonthSales) {
            // Sadece mevcut ayın satışlarını topla
            if (sale.saleDate.year == now.year && sale.saleDate.month == now.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              monthlyTotal += amount;
              currency = sale.currency;
              currentMonthCount++;
            }
          }
        }

        // Büyüme yüzdesini hesapla
        double? growthPercentage;
        double previousMonthTotal = 0.0;
        int previousMonthCount = 0;
        
        if (previousMonthResponse != null && previousMonthResponse.success == true) {
          final previousMonthSales = previousMonthResponse.data ?? [];
          
          for (var sale in previousMonthSales) {
            if (sale.saleDate.year == previousMonth.year && 
                sale.saleDate.month == previousMonth.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              previousMonthTotal += amount;
              previousMonthCount++;
            }
          }

          if (previousMonthTotal > 0) {
            growthPercentage = ((monthlyTotal - previousMonthTotal) / previousMonthTotal) * 100;
          }
        }

        // Pie chart verileri: Toplam gelir ve işletme giderleri (mevcut ay)
        double totalRevenue = monthlyTotal; // Mevcut ayın toplam satışları
        double totalExpenses = 0.0;
        
        // Mevcut ayın işletme giderlerini hesapla (zaten paralel çekildi)
        if (currentMonthExpensesResponse != null && currentMonthExpensesResponse.success == true) {
          final expenses = currentMonthExpensesResponse.data ?? [];
          for (var expense in expenses) {
            // Sadece mevcut ayın faturalarını topla
            final issueDate = DateTime.tryParse(expense.issueDate);
            if (issueDate != null && 
                issueDate.year == now.year && 
                issueDate.month == now.month) {
              totalExpenses += expense.amounts.payableAmount;
            }
          }
        }
        
        // Area chart verileri: Son 3 ay (2 ay önce, 1 ay önce, şu anki ay)
        // NOT: Tüm veriler zaten paralel çekildi, sadece hesaplama yapıyoruz
        final List<Map<String, dynamic>> monthlyChartData = [];
        final monthNames = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
          'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];
        
        // 2 ay önceki ayın verilerini hesapla (zaten paralel çekildi)
        double twoMonthsAgoTotal = 0.0;
        if (twoMonthsAgoResponse != null && twoMonthsAgoResponse.success == true) {
          final twoMonthsAgoSales = twoMonthsAgoResponse.data ?? [];
          for (var sale in twoMonthsAgoSales) {
            if (sale.saleDate.year == twoMonthsAgo.year && 
                sale.saleDate.month == twoMonthsAgo.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              twoMonthsAgoTotal += amount;
            }
          }
        }
        
        // Önceki ayın toplamını hesapla (zaten çekilmiş veriden)
        double previousMonthTotalForChart = 0.0;
        if (previousMonthResponse != null && previousMonthResponse.success == true) {
          final previousMonthSalesForChart = previousMonthResponse.data ?? [];
          for (var sale in previousMonthSalesForChart) {
            if (sale.saleDate.year == previousMonth.year && 
                sale.saleDate.month == previousMonth.month) {
              final amount = double.tryParse(sale.totalAmount) ?? 0.0;
              previousMonthTotalForChart += amount;
            }
          }
        }
        
        // Grafik verilerini oluştur (2 ay önce, 1 ay önce, şu anki ay)
        monthlyChartData.add({
          'month': monthNames[twoMonthsAgo.month - 1],
          'amount': twoMonthsAgoTotal,
        });
        monthlyChartData.add({
          'month': monthNames[previousMonth.month - 1],
          'amount': previousMonthTotalForChart,
        });
        monthlyChartData.add({
          'month': monthNames[now.month - 1],
          'amount': monthlyTotal,
        });

        if (kDebugMode) {
          print('✅ VERİLER YENİLENDİ');
          print('   Mevcut Ay: $monthlyTotal $currency ($currentMonthCount satış)');
          if (previousMonthTotal > 0) {
            print('   Önceki Ay: $previousMonthTotal $currency ($previousMonthCount satış)');
          }
          print('   Büyüme: ${growthPercentage?.toStringAsFixed(2) ?? "N/A"}%');
          print('   Toplam Gelir (Pie): $totalRevenue $currency');
          print('   İşletme Giderleri (Pie): $totalExpenses $currency\n');
        }

        final loadedState = HomeLoaded(
          recentSales: recentSales,
          monthlyTotalAmount: monthlyTotal,
          growthPercentage: growthPercentage,
          currency: currency,
          totalRevenue: totalRevenue,
          totalExpenses: totalExpenses,
          monthlyChartData: monthlyChartData,
        );
        
        // Cache'e kaydet
        _HomeCache.setCache(loadedState);
        emit(loadedState);
      } else {
        emit(HomeError(
          message: recentSalesResponse?.message ?? 'Ana sayfa verileri yenilenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(HomeError(
        message: 'Ana sayfa verileri yenilenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }
}

