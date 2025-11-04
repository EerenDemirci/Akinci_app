import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/accounting_data_model.dart';
import '../../data/repositories/accounting_repository.dart';

part 'accounting_event.dart';
part 'accounting_state.dart';

// Accounting sayfası cache mekanizması
class _AccountingCache {
  static AccountingLoaded? _cachedData;
  static bool _isLoading = false;

  static AccountingLoaded? get cachedData => _cachedData;
  static bool get hasCache => _cachedData != null;
  static void setCache(AccountingLoaded data) => _cachedData = data;
  static void clearCache() => _cachedData = null;
  static bool get isLoading => _isLoading;
  static void setLoading(bool loading) => _isLoading = loading;
}

class AccountingBloc extends Bloc<AccountingEvent, AccountingState> {
  final AccountingRepository _accountingRepository;

  AccountingBloc({required AccountingRepository accountingRepository})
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
    // Filtreleme yapıldığında cache'i atla (farklı veriler gerekiyor)
    // Sadece ilk açılışta ve sayfa tekrar tıklandığında cache kullan
    // AccountingReportPageWrapper'da ilk event gönderildiğinde cache kullanılabilir
    // Ancak kullanıcı filtreleme yaptığında cache'i atlamalıyız
    
    // Cache varsa ve loading flag'i yoksa cache'den yükle
    // (Loading flag'i varsa filtreleme yapılıyor demektir, cache'i atla)
    if (_AccountingCache.hasCache && !_AccountingCache.isLoading) {
      print('📊 Accounting: Cache\'den veri yükleniyor');
      emit(_AccountingCache.cachedData!);
      return;
    }

    // Eğer başka bir handler yükleme yapıyorsa bekle
    if (_AccountingCache.isLoading) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (_AccountingCache.hasCache) {
        emit(_AccountingCache.cachedData!);
        return;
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
        
        // Cache'e kaydet
        _AccountingCache.setCache(loadedState);
        emit(loadedState);
      } else {
        // Hata durumunda cache varsa onu kullan, yoksa boş veri ile yükle
        if (_AccountingCache.hasCache) {
          emit(_AccountingCache.cachedData!);
        } else {
          // Hata durumunda boş veri ile yükle (uygulama crash olmasın)
          final emptyData = AccountingData(
            totalSales: 0,
            transactionCount: 0,
            averageSale: 0,
            incomingInvoices: 0,
            customerBalance: 0,
            totalExpense: 0,
            dailyTrend: [],
          );
          emit(AccountingLoaded(accountingData: emptyData));
        }
      }
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      if (_AccountingCache.hasCache) {
        emit(_AccountingCache.cachedData!);
      } else {
        emit(AccountingError(
          message: 'Muhasebe verileri yüklenirken bir hata oluştu: ${e.toString()}',
        ));
      }
    } finally {
      _AccountingCache.setLoading(false);
    }
  }

  Future<void> _onRefreshAccountingData(
    RefreshAccountingDataEvent event,
    Emitter<AccountingState> emit,
  ) async {
    // Refresh yapıldığında cache'i temizle
    _AccountingCache.clearCache();
    
    try {
      final response = await _accountingRepository.getAccountingData(
        event.startDate,
        event.endDate,
      );

      if (response != null && response.success == true && response.data != null) {
        final loadedState = AccountingLoaded(accountingData: response.data!);
        
        // Cache'e kaydet
        _AccountingCache.setCache(loadedState);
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

