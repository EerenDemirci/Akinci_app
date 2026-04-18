import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/accounting_data_model.dart';
import '../../data/repositories/accounting_repository.dart';

part 'accounting_event.dart';
part 'accounting_state.dart';

// Accounting sayfası cache mekanizması - Her filtreleme için ayrı cache
class _AccountingCache {
  static final Map<String, AccountingLoaded> _cachedDataMap = {};
  static bool _isLoading = false;

  // Cache key oluştur (startDate ve endDate'den)
  static String _getCacheKey(DateTime startDate, DateTime endDate) {
    // Sadece tarih kısmını kullan (saat kısmını yok say)
    final startKey = '${startDate.year}-${startDate.month}-${startDate.day}';
    final endKey = '${endDate.year}-${endDate.month}-${endDate.day}';
    return '${startKey}_$endKey';
  }

  static AccountingLoaded? getCachedData(DateTime startDate, DateTime endDate) {
    final key = _getCacheKey(startDate, endDate);
    return _cachedDataMap[key];
  }

  static bool hasCache(DateTime startDate, DateTime endDate) {
    final key = _getCacheKey(startDate, endDate);
    return _cachedDataMap.containsKey(key);
  }

  static void setCache(DateTime startDate, DateTime endDate, AccountingLoaded data) {
    final key = _getCacheKey(startDate, endDate);
    _cachedDataMap[key] = data;
  }

  static void clearCache() {
    _cachedDataMap.clear();
  }

  // Belirli bir filtreleme için cache'i temizle
  static void clearCacheFor(DateTime startDate, DateTime endDate) {
    final key = _getCacheKey(startDate, endDate);
    _cachedDataMap.remove(key);
  }

  static bool get isLoading => _isLoading;
  static void setLoading(bool loading) => _isLoading = loading;
}

class AccountingBloc extends Bloc<AccountingEvent, AccountingState> {
  final IAccountingRepository _accountingRepository;

  AccountingBloc({required IAccountingRepository accountingRepository})
      : _accountingRepository = accountingRepository,
        super(AccountingInitial()) {
    on<LoadAccountingDataEvent>(_onLoadAccountingData);
    on<RefreshAccountingDataEvent>(_onRefreshAccountingData);
  }

  // Cache'i temizle (sayfa yenilendiğinde çağrılabilir)
  static void clearCache() {
    _AccountingCache.clearCache();
  }

  Future<void> _onLoadAccountingData(
    LoadAccountingDataEvent event,
    Emitter<AccountingState> emit,
  ) async {
    // Bu filtreleme için cache var mı kontrol et
    if (_AccountingCache.hasCache(event.startDate, event.endDate) && !_AccountingCache.isLoading) {
      final cachedData = _AccountingCache.getCachedData(event.startDate, event.endDate);
      if (cachedData != null) {
        print('📊 Accounting: Cache\'den veri yükleniyor (${event.startDate.toIso8601String().split('T')[0]} - ${event.endDate.toIso8601String().split('T')[0]})');
        emit(cachedData);
      return;
      }
    }

    // Eğer başka bir handler yükleme yapıyorsa bekle
    if (_AccountingCache.isLoading) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (_AccountingCache.hasCache(event.startDate, event.endDate)) {
        final cachedData = _AccountingCache.getCachedData(event.startDate, event.endDate);
        if (cachedData != null) {
          emit(cachedData);
        return;
        }
      }
    }

    _AccountingCache.setLoading(true);
    emit(AccountingLoading());
    try {
      final response = await _accountingRepository.getAccountingData(
        event.startDate,
        event.endDate,
      );

      if (response != null && response.success == true && response.data != null) {
        final loadedState = AccountingLoaded(accountingData: response.data!);
        
        // Cache'e kaydet (bu filtreleme için)
        _AccountingCache.setCache(event.startDate, event.endDate, loadedState);
        print('📊 Accounting: Veriler API\'den çekildi ve cache\'e kaydedildi (${event.startDate.toIso8601String().split('T')[0]} - ${event.endDate.toIso8601String().split('T')[0]})');
        emit(loadedState);
      } else {
        // Hata durumunda cache varsa onu kullan, yoksa boş veri ile yükle
        if (_AccountingCache.hasCache(event.startDate, event.endDate)) {
          final cachedData = _AccountingCache.getCachedData(event.startDate, event.endDate);
          if (cachedData != null) {
            emit(cachedData);
            return;
          }
        }
        
          // Hata durumunda boş veri ile yükle (uygulama crash olmasın)
          final emptyData = AccountingData(
            totalSales: 0,
            transactionCount: 0,
            averageSale: 0,
            incomingInvoices: 0,
            customerBalance: 0,
            totalExpense: 0,
            dailyTrend: [],
            activities: [],
          );
          emit(AccountingLoaded(accountingData: emptyData));
      }
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      if (_AccountingCache.hasCache(event.startDate, event.endDate)) {
        final cachedData = _AccountingCache.getCachedData(event.startDate, event.endDate);
        if (cachedData != null) {
          emit(cachedData);
          return;
        }
      }
      
        emit(AccountingError(
          message: 'Muhasebe verileri yüklenirken bir hata oluştu: ${e.toString()}',
        ));
    } finally {
      _AccountingCache.setLoading(false);
    }
  }

  Future<void> _onRefreshAccountingData(
    RefreshAccountingDataEvent event,
    Emitter<AccountingState> emit,
  ) async {
    // Refresh yapıldığında bu filtreleme için cache'i temizle
    _AccountingCache.clearCacheFor(event.startDate, event.endDate);
    
    emit(AccountingLoading());
    try {
      final response = await _accountingRepository.getAccountingData(
        event.startDate,
        event.endDate,
      );

      if (response != null && response.success == true && response.data != null) {
        final loadedState = AccountingLoaded(accountingData: response.data!);
        
        // Cache'e kaydet (bu filtreleme için)
        _AccountingCache.setCache(event.startDate, event.endDate, loadedState);
        print('📊 Accounting: Veriler yenilendi ve cache\'e kaydedildi (${event.startDate.toIso8601String().split('T')[0]} - ${event.endDate.toIso8601String().split('T')[0]})');
        emit(loadedState);
      } else {
        emit(AccountingError(
          message: response?.message ?? 'Muhasebe verileri yenilenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(AccountingError(
        message: 'Muhasebe verileri yenilenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }
}

