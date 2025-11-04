import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/features/DailyReport/data/models/branch_model.dart';
import 'package:synclist/src/features/DailyReport/data/repositories/daily_report_repository.dart';
import 'package:synclist/src/features/FastSale/data/models/list_active_eod_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_cash_boxes_model.dart';

part 'daily_report_event.dart';
part 'daily_report_state.dart';
part 'daily_report_bloc.freezed.dart';

// DailyReport sayfası cache mekanizması
class _DailyReportCache {
  static DailyReportState? _cachedState;
  static bool _isLoading = false;

  static DailyReportState? get cachedState => _cachedState;
  static bool get hasCache => _cachedState != null;
  static void setCache(DailyReportState state) => _cachedState = state;
  static void clearCache() => _cachedState = null;
  static bool get isLoading => _isLoading;
  static void setLoading(bool loading) => _isLoading = loading;
}

class DailyReportBloc extends Bloc<DailyReportEvent, DailyReportState> {
  final IDailyReportRepository repository;

  DailyReportBloc({required this.repository}) : super(const DailyReportState.loading()) {
    on<LoadDataEvent>((event, emit) => _loadData(event, emit));
    on<FilterByBranchEvent>((event, emit) => _filterByBranch(event, emit));
    on<FilterByCashBoxEvent>((event, emit) => _filterByCashBox(event, emit));
    on<FilterByTimeRangeEvent>((event, emit) => _filterByTimeRange(event, emit));
  }

  // Cache'i temizle (sayfa yenilendiğinde çağrılabilir)
  static void clearCache() {
    _DailyReportCache.clearCache();
  }

  Future<void> _loadData(LoadDataEvent event, Emitter<DailyReportState> emit) async {
    // Cache varsa cache'den yükle
    if (_DailyReportCache.hasCache) {
      final cachedState = _DailyReportCache.cachedState;
      if (cachedState != null) {
        print('📊 DailyReport: Cache\'den veri yükleniyor');
        emit(cachedState);
        return;
      }
    }

    // Eğer başka bir handler yükleme yapıyorsa bekle
    if (_DailyReportCache.isLoading) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (_DailyReportCache.hasCache) {
        emit(_DailyReportCache.cachedState!);
        return;
      }
    }

    _DailyReportCache.setLoading(true);
    emit(const DailyReportState.loading());

    try {
      print('📊 DailyReport: Veriler yükleniyor...');
      
      // Tüm verileri paralel olarak yükle
      final branchesFuture = repository.getBranches();
      final cashBoxesFuture = repository.getCashBoxes();
      final eodSessionsFuture = repository.getActiveEodSessions();

      final branchesResult = await branchesFuture;
      final cashBoxesResult = await cashBoxesFuture;
      final eodSessionsResult = await eodSessionsFuture;

      print('📊 DailyReport: API yanıtları alındı');
      print('   Branches: ${branchesResult?.success}');
      print('   CashBoxes: ${cashBoxesResult?.success}');
      print('   EodSessions: ${eodSessionsResult?.success}');

      if (branchesResult == null || cashBoxesResult == null || eodSessionsResult == null) {
        print('❌ DailyReport: API yanıtlarından biri null');
        emit(const DailyReportState.error('Veri yüklenirken bir hata oluştu'));
        return;
      }

      final branches = branchesResult.data ?? [];
      final cashBoxes = cashBoxesResult.data ?? [];
      final eodSessions = eodSessionsResult.data ?? [];

      print('📊 DailyReport: Veriler parse edildi');
      print('   Branches count: ${branches.length}');
      print('   CashBoxes count: ${cashBoxes.length}');
      print('   EodSessions count: ${eodSessions.length}');

      if (eodSessions.isEmpty) {
        print('⚠️ DailyReport: EOD sessions boş');
      } else {
        print('📊 DailyReport: İlk EOD session örneği:');
        final firstSession = eodSessions.first;
        print('   ID: ${firstSession.id}');
        print('   Total Sales: ${firstSession.calculatedTotalSales}');
        print('   Cash Sales: ${firstSession.calculatedCashSales}');
        print('   Card Sales: ${firstSession.calculatedCardSales}');
        print('   Transactions: ${firstSession.totalTransactionsCount}');
      }

            // Verileri hesapla ve state'e gönder
            final reportData = _calculateReportData(eodSessions, TimeRange.week, null);

            print('📊 DailyReport: Rapor verileri hesaplandı');
      print('   Total Sales: ${reportData.totalSales}');
      print('   Net Sales: ${reportData.netSales}');
      print('   Cash Payment: ${reportData.cashPayment}');
      print('   Card Payment: ${reportData.cardPayment}');
      print('   Sales Trend count: ${reportData.salesTrend.length}');

      final loadedState = DailyReportState.loaded(
        branches: branches,
        cashBoxes: cashBoxes,
        eodSessions: eodSessions,
        reportData: reportData,
        selectedBranchId: null,
        selectedCashBoxId: null,
        selectedTimeRange: TimeRange.week,
      );
      
      // Cache'e kaydet
      _DailyReportCache.setCache(loadedState);
      emit(loadedState);
      
      print('✅ DailyReport: State güncellendi');
    } catch (e, stackTrace) {
      print('❌ DailyReport: Hata oluştu: $e');
      print('   Stack trace: $stackTrace');
      
      // Hata durumunda cache varsa onu kullan
      if (_DailyReportCache.hasCache) {
        emit(_DailyReportCache.cachedState!);
      } else {
        emit(DailyReportState.error('Hata: $e'));
      }
    } finally {
      _DailyReportCache.setLoading(false);
    }
  }

  void _filterByBranch(FilterByBranchEvent event, Emitter<DailyReportState> emit) {
    state.maybeMap(
      loaded: (state) {
        print('🔍 Filtreleme: Şube filtresi uygulanıyor - Branch ID: ${event.branchId}');
        
        // Önce mevcut filtreleri uygula
        var filteredSessions = state.eodSessions;
        
        // Şube filtresi
        if (event.branchId != null) {
          filteredSessions = filteredSessions.where((s) => s.branchId == event.branchId).toList();
          print('   Şube filtresi uygulandı: ${filteredSessions.length} session');
        }
        
        // Kasa filtresi (mevcut seçili)
        if (state.selectedCashBoxId != null) {
          filteredSessions = filteredSessions.where((s) => s.cashBoxId == state.selectedCashBoxId).toList();
          print('   Kasa filtresi uygulandı: ${filteredSessions.length} session');
        }
        
        // Zaman aralığı filtresi (mevcut seçili)
        final now = DateTime.now();
        DateTime startDate;
        switch (state.selectedTimeRange) {
          case TimeRange.today:
            startDate = DateTime(now.year, now.month, now.day);
            break;
          case TimeRange.week:
            final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
            startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
            break;
          case TimeRange.month:
            startDate = DateTime(now.year, now.month, 1);
            break;
          case TimeRange.year:
            startDate = DateTime(now.year, 1, 1);
            break;
        }
        filteredSessions = filteredSessions
            .where((s) => s.sessionDate.isAfter(startDate.subtract(const Duration(days: 1))))
            .toList();
        print('   Zaman filtresi uygulandı: ${filteredSessions.length} session');

        final reportData = _calculateReportData(filteredSessions, state.selectedTimeRange, state.selectedCashBoxId);

        print('✅ Filtreleme tamamlandı: ${filteredSessions.length} session, Total Sales: ${reportData.totalSales}');
        
        emit(state.copyWith(
          selectedBranchId: event.branchId,
          reportData: reportData,
        ));
      },
      orElse: () {
        print('⚠️ Filtreleme: State loaded değil, filtreleme atlandı');
      },
    );
  }

  void _filterByCashBox(FilterByCashBoxEvent event, Emitter<DailyReportState> emit) {
    state.maybeMap(
      loaded: (state) {
        print('🔍 Filtreleme: Kasa filtresi uygulanıyor - Cash Box ID: ${event.cashBoxId}');
        
        // Önce mevcut filtreleri uygula
        var filteredSessions = state.eodSessions;
        
        // Şube filtresi (mevcut seçili)
        if (state.selectedBranchId != null) {
          filteredSessions = filteredSessions.where((s) => s.branchId == state.selectedBranchId).toList();
          print('   Şube filtresi uygulandı: ${filteredSessions.length} session');
        }
        
        // Kasa filtresi
        if (event.cashBoxId != null) {
          filteredSessions = filteredSessions.where((s) => s.cashBoxId == event.cashBoxId).toList();
          print('   Kasa filtresi uygulandı: ${filteredSessions.length} session');
        }
        
        // Zaman aralığı filtresi (mevcut seçili)
        final now = DateTime.now();
        DateTime startDate;
        switch (state.selectedTimeRange) {
          case TimeRange.today:
            startDate = DateTime(now.year, now.month, now.day);
            break;
          case TimeRange.week:
            final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
            startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
            break;
          case TimeRange.month:
            startDate = DateTime(now.year, now.month, 1);
            break;
          case TimeRange.year:
            startDate = DateTime(now.year, 1, 1);
            break;
        }
        filteredSessions = filteredSessions
            .where((s) => s.sessionDate.isAfter(startDate.subtract(const Duration(days: 1))))
            .toList();
        print('   Zaman filtresi uygulandı: ${filteredSessions.length} session');

        final reportData = _calculateReportData(filteredSessions, state.selectedTimeRange, event.cashBoxId);

        print('✅ Filtreleme tamamlandı: ${filteredSessions.length} session, Total Sales: ${reportData.totalSales}');
        
        emit(state.copyWith(
          selectedCashBoxId: event.cashBoxId,
          reportData: reportData,
        ));
      },
      orElse: () {
        print('⚠️ Filtreleme: State loaded değil, filtreleme atlandı');
      },
    );
  }

  void _filterByTimeRange(FilterByTimeRangeEvent event, Emitter<DailyReportState> emit) {
    state.maybeMap(
      loaded: (state) {
        print('🔍 Filtreleme: Zaman aralığı filtresi uygulanıyor - TimeRange: ${event.timeRange}');
        
        final now = DateTime.now();
        DateTime startDate;

        switch (event.timeRange) {
          case TimeRange.today:
            startDate = DateTime(now.year, now.month, now.day);
            break;
          case TimeRange.week:
            final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
            startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
            break;
          case TimeRange.month:
            startDate = DateTime(now.year, now.month, 1);
            break;
          case TimeRange.year:
            startDate = DateTime(now.year, 1, 1);
            break;
        }

        // Önce mevcut filtreleri uygula
        var filteredSessions = state.eodSessions;
        
        // Şube filtresi (mevcut seçili)
        if (state.selectedBranchId != null) {
          filteredSessions = filteredSessions.where((s) => s.branchId == state.selectedBranchId).toList();
          print('   Şube filtresi uygulandı: ${filteredSessions.length} session');
        }
        
        // Kasa filtresi (mevcut seçili)
        if (state.selectedCashBoxId != null) {
          filteredSessions = filteredSessions.where((s) => s.cashBoxId == state.selectedCashBoxId).toList();
          print('   Kasa filtresi uygulandı: ${filteredSessions.length} session');
        }
        
        // Zaman aralığı filtresi
        filteredSessions = filteredSessions
            .where((s) => s.sessionDate.isAfter(startDate.subtract(const Duration(days: 1))))
            .toList();
        print('   Zaman filtresi uygulandı: ${filteredSessions.length} session');

        final reportData = _calculateReportData(filteredSessions, event.timeRange, state.selectedCashBoxId);

        print('✅ Filtreleme tamamlandı: ${filteredSessions.length} session, Total Sales: ${reportData.totalSales}');
        
        emit(state.copyWith(
          selectedTimeRange: event.timeRange,
          reportData: reportData,
        ));
      },
      orElse: () {
        print('⚠️ Filtreleme: State loaded değil, filtreleme atlandı');
      },
    );
  }

  DailyReportData _calculateReportData(
    List<ListActiveEodModel> sessions,
    [TimeRange? timeRange,
    int? selectedCashBoxId,]
  ) {
    print('📊 _calculateReportData: ${sessions.length} session işleniyor');
    
    // Para birimi sembolünü belirle
    // Eğer kasa filtresi varsa, o kasanın para birimini kullan
    // Aksi halde en yaygın para birimini kullan
    String currencySymbol = '₺'; // Varsayılan
    if (sessions.isNotEmpty) {
      if (selectedCashBoxId != null) {
        // Kasa filtresi varsa, o kasanın para birimini kullan
        final cashBoxSession = sessions.firstWhere(
          (s) => s.cashBoxId == selectedCashBoxId,
          orElse: () => sessions.first,
        );
        currencySymbol = cashBoxSession.currencySymbol;
        print('📊 Para birimi sembolü (kasa filtresinden): $currencySymbol');
      } else {
        // En yaygın para birimini bul
        final currencyCounts = <String, int>{};
        for (final session in sessions) {
          currencyCounts[session.currencySymbol] = (currencyCounts[session.currencySymbol] ?? 0) + 1;
        }
        if (currencyCounts.isNotEmpty) {
          currencySymbol = currencyCounts.entries
              .reduce((a, b) => a.value > b.value ? a : b)
              .key;
          print('📊 Para birimi sembolü (en yaygın): $currencySymbol');
        } else {
          currencySymbol = sessions.first.currencySymbol;
          print('📊 Para birimi sembolü (ilk session): $currencySymbol');
        }
      }
    }
    
    if (sessions.isEmpty) {
      print('⚠️ _calculateReportData: Sessions boş, boş veri döndürülüyor');
      return DailyReportData(
        totalSales: 0,
        transactionCount: 0,
        netSales: 0,
        netSalesDescription: 'İade yok',
        cashPayment: 0,
        cashPaymentDescription: 'Toplam Satışın %0',
        cardPayment: 0,
        cardPaymentDescription: 'Toplam Satışın %0',
        salesTrend: [],
        returnsTrend: [],
        netTrend: [],
        currencySymbol: currencySymbol,
      );
    }

    // Toplamları hesapla
    double totalSales = 0;
    int totalTransactions = 0;
    double totalCashSales = 0;
    double totalCardSales = 0;
    double totalCashRefunds = 0;
    double totalCardRefunds = 0;
    double totalRefunds = 0;

    for (final session in sessions) {
      final sales = double.tryParse(session.calculatedTotalSales) ?? 0;
      final cash = double.tryParse(session.calculatedCashSales) ?? 0;
      final card = double.tryParse(session.calculatedCardSales) ?? 0;
      final cashRefund = double.tryParse(session.calculatedCashRefunds) ?? 0;
      final cardRefund = double.tryParse(session.calculatedCardRefunds) ?? 0;
      final refunds = double.tryParse(session.calculatedTotalRefunds) ?? 0;
      
      totalSales += sales;
      totalTransactions += session.totalTransactionsCount;
      totalCashSales += cash;
      totalCardSales += card;
      totalCashRefunds += cashRefund;
      totalCardRefunds += cardRefund;
      totalRefunds += refunds;
      
      print('   Session ${session.id}: Sales=$sales, Cash=$cash, Card=$card, Transactions=${session.totalTransactionsCount}');
    }

    final netSales = totalSales - totalRefunds;
    final cashPayment = totalCashSales - totalCashRefunds;
    final cardPayment = totalCardSales - totalCardRefunds;

    print('📊 Toplamlar:');
    print('   Total Sales: $totalSales');
    print('   Net Sales: $netSales');
    print('   Cash Payment: $cashPayment');
    print('   Card Payment: $cardPayment');
    print('   Total Transactions: $totalTransactions');

    // Grafik verileri için trend hesapla
    final trendData = _calculateTrendData(sessions, timeRange ?? TimeRange.week);

    print('📊 Trend verileri:');
    print('   Sales trend count: ${trendData['sales']?.length ?? 0}');
    print('   Returns trend count: ${trendData['returns']?.length ?? 0}');
    print('   Net trend count: ${trendData['net']?.length ?? 0}');

    return DailyReportData(
      totalSales: totalSales,
      transactionCount: totalTransactions,
      netSales: netSales,
      netSalesDescription: totalRefunds > 0 ? 'İade: ${totalRefunds.toStringAsFixed(2)}' : 'İade yok',
      cashPayment: cashPayment,
      cashPaymentDescription: (totalSales > 0 && totalSales.isFinite && cashPayment.isFinite)
          ? 'Toplam Satışın ${((cashPayment / totalSales) * 100).toStringAsFixed(0)}%'
          : 'Toplam Satışın %0',
      cardPayment: cardPayment,
      cardPaymentDescription: (totalSales > 0 && totalSales.isFinite && cardPayment.isFinite)
          ? 'Toplam Satışın ${((cardPayment / totalSales) * 100).toStringAsFixed(0)}%'
          : 'Toplam Satışın %0',
      salesTrend: trendData['sales'] ?? [],
      returnsTrend: trendData['returns'] ?? [],
      netTrend: trendData['net'] ?? [],
      currencySymbol: currencySymbol,
    );
  }

  Map<String, List<Map<String, dynamic>>> _calculateTrendData(
    List<ListActiveEodModel> sessions,
    TimeRange timeRange,
  ) {
    if (sessions.isEmpty) {
      // Boş veri için en azından bir nokta döndür (grafik her zaman gözüksün)
      final now = DateTime.now();
      String emptyLabel;
      switch (timeRange) {
        case TimeRange.today:
          emptyLabel = DateFormat('HH:mm').format(now);
          break;
        case TimeRange.week:
          emptyLabel = DateFormat('EEE d').format(now);
          break;
        case TimeRange.month:
          emptyLabel = DateFormat('d MMM').format(now);
          break;
        case TimeRange.year:
          emptyLabel = DateFormat('MMM').format(now);
          break;
      }
      return {
        'sales': [{'day': emptyLabel, 'value': 0.0}],
        'returns': [{'day': emptyLabel, 'value': 0.0}],
        'net': [{'day': emptyLabel, 'value': 0.0}],
      };
    }

    // Günlük/haftalık/aylık gruplama yap
    final Map<String, Map<String, double>> groupedData = {};

    for (final session in sessions) {
      String key;
      switch (timeRange) {
        case TimeRange.today:
          key = _formatDate(session.sessionDate, 'HH:mm');
          break;
        case TimeRange.week:
          key = _formatDate(session.sessionDate, 'EEE d');
          break;
        case TimeRange.month:
          key = _formatDate(session.sessionDate, 'd MMM');
          break;
        case TimeRange.year:
          key = _formatDate(session.sessionDate, 'MMM');
          break;
      }

      if (!groupedData.containsKey(key)) {
        groupedData[key] = {'sales': 0, 'returns': 0, 'net': 0};
      }

      final sales = double.tryParse(session.calculatedTotalSales) ?? 0;
      final returns = double.tryParse(session.calculatedTotalRefunds) ?? 0;
      final net = sales - returns;

      groupedData[key]!['sales'] = (groupedData[key]!['sales'] ?? 0) + sales;
      groupedData[key]!['returns'] = (groupedData[key]!['returns'] ?? 0) + returns;
      groupedData[key]!['net'] = (groupedData[key]!['net'] ?? 0) + net;
    }

    final sortedKeys = groupedData.keys.toList()..sort();

    return {
      'sales': sortedKeys.map((key) => {
            'day': key,
            'value': groupedData[key]!['sales']!.round(),
          }).toList(),
      'returns': sortedKeys.map((key) => {
            'day': key,
            'value': groupedData[key]!['returns']!.round(),
          }).toList(),
      'net': sortedKeys.map((key) => {
            'day': key,
            'value': groupedData[key]!['net']!.round(),
          }).toList(),
    };
  }

  String _formatDate(DateTime date, String format) {
    // Basit formatlama - daha gelişmiş bir format için intl paketi kullanılabilir
    if (format == 'HH:mm') {
      return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } else if (format == 'EEE d') {
      final weekdays = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
      return '${weekdays[date.weekday - 1]} ${date.day}';
    } else if (format == 'd MMM') {
      final months = ['Oca', 'Şub', 'Mar', 'Nis', 'May', 'Haz', 'Tem', 'Ağu', 'Eyl', 'Eki', 'Kas', 'Ara'];
      return '${date.day} ${months[date.month - 1]}';
    } else if (format == 'MMM') {
      final months = ['Oca', 'Şub', 'Mar', 'Nis', 'May', 'Haz', 'Tem', 'Ağu', 'Eyl', 'Eki', 'Kas', 'Ara'];
      return months[date.month - 1];
    }
    return date.toString();
  }
}

// DailyReportData model
class DailyReportData {
  final double totalSales;
  final int transactionCount;
  final double netSales;
  final String netSalesDescription;
  final double cashPayment;
  final String cashPaymentDescription;
  final double cardPayment;
  final String cardPaymentDescription;
  final List<Map<String, dynamic>> salesTrend;
  final List<Map<String, dynamic>> returnsTrend;
  final List<Map<String, dynamic>> netTrend;
  final String currencySymbol; // Para birimi sembolü

  DailyReportData({
    required this.totalSales,
    required this.transactionCount,
    required this.netSales,
    required this.netSalesDescription,
    required this.cashPayment,
    required this.cashPaymentDescription,
    required this.cardPayment,
    required this.cardPaymentDescription,
    required this.salesTrend,
    required this.returnsTrend,
    required this.netTrend,
    this.currencySymbol = '₺', // Varsayılan TRY
  });
}

enum TimeRange {
  today,
  week,
  month,
  year,
}

