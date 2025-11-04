import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/features/Accounting/data/models/invoice_purchase_model.dart';
import '../../data/repositories/invoice_repository.dart';
import '../pages/invoice_list_page.dart';

part 'invoice_event.dart';
part 'invoice_state.dart';

class InvoiceBloc extends Bloc<InvoiceEvent, InvoiceState> {
  final InvoiceRepository _invoiceRepository;

  InvoiceBloc({required InvoiceRepository invoiceRepository})
      : _invoiceRepository = invoiceRepository,
        super(InvoiceInitial()) {
    on<LoadInvoicesEvent>(_onLoadInvoices);
    on<RefreshInvoicesEvent>(_onRefreshInvoices);
    on<LoadMoreInvoicesEvent>(_onLoadMoreInvoices);
  }

  Future<void> _onLoadInvoices(
    LoadInvoicesEvent event,
    Emitter<InvoiceState> emit,
  ) async {
    emit(InvoiceLoading());
    try {
      final response = event.invoiceType == InvoiceListType.sales
          ? await _invoiceRepository.getSalesInvoices(
              page: event.page,
              perPage: event.perPage,
              search: event.search,
              sort: event.sort,
              direction: event.direction,
              filters: event.filters,
            )
          : event.invoiceType == InvoiceListType.inbox
              ? await _invoiceRepository.getInboxInvoices(
                  page: event.page,
                  perPage: event.perPage,
                  search: event.search,
                  sort: event.sort,
                  direction: event.direction,
                  filters: event.filters,
                )
              : await _invoiceRepository.getPurchaseInvoices(
                  page: event.page,
                  perPage: event.perPage,
                  search: event.search,
                  sort: event.sort,
                  direction: event.direction,
                  filters: event.filters,
                );

      if (response != null && response.success == true) {
        final invoices = response.data ?? <InvoicePurchaseModel>[];
        
        // Meta bilgisini al
        int currentPageNum = event.page;
        int lastPageNum = 1;
        int totalItemsCount = invoices.length;
        
        if (response.meta != null) {
          try {
            // Meta'dan pagination bilgilerini al
            final metaMap = response.meta as dynamic;
            if (metaMap != null) {
              currentPageNum = metaMap.currentPage ?? event.page;
              lastPageNum = metaMap.lastPage ?? metaMap.totalPages ?? 1;
              totalItemsCount = metaMap.total ?? invoices.length;
            }
          } catch (e) {
            // Meta parse edilemezse varsayılan değerleri kullan
            if (kDebugMode) {
              print('⚠️ Meta parse edilemedi: $e');
            }
          }
        }
        
        final hasMore = currentPageNum < lastPageNum;
        
        emit(InvoiceLoaded(
          invoices: invoices,
          currentPage: currentPageNum,
          totalPages: lastPageNum,
          totalItems: totalItemsCount,
          invoiceType: event.invoiceType,
          hasMore: hasMore,
          isLoadingMore: false,
        ));
      } else {
        emit(InvoiceError(
          message: response?.message ?? 'Faturalar yüklenirken bir hata oluştu',
          invoiceType: event.invoiceType,
        ));
      }
    } catch (e) {
      emit(InvoiceError(
        message: 'Faturalar yüklenirken bir hata oluştu: ${e.toString()}',
        invoiceType: event.invoiceType,
      ));
    }
  }

  Future<void> _onRefreshInvoices(
    RefreshInvoicesEvent event,
    Emitter<InvoiceState> emit,
  ) async {
    try {
      final response = event.invoiceType == InvoiceListType.sales
          ? await _invoiceRepository.getSalesInvoices(
              page: 1,
              perPage: event.perPage ?? 10,
              search: event.search,
              sort: event.sort,
              direction: event.direction,
              filters: event.filters,
            )
          : event.invoiceType == InvoiceListType.inbox
              ? await _invoiceRepository.getInboxInvoices(
                  page: 1,
                  perPage: event.perPage ?? 10,
                  search: event.search,
                  sort: event.sort,
                  direction: event.direction,
                  filters: event.filters,
                )
              : await _invoiceRepository.getPurchaseInvoices(
                  page: 1,
                  perPage: event.perPage ?? 10,
                  search: event.search,
                  sort: event.sort,
                  direction: event.direction,
                  filters: event.filters,
                );

      if (response != null && response.success == true) {
        final invoices = response.data ?? <InvoicePurchaseModel>[];
        
        // Meta bilgisini al
        int currentPageNum = 1;
        int lastPageNum = 1;
        int totalItemsCount = invoices.length;
        
        if (response.meta != null) {
          try {
            // Meta'dan pagination bilgilerini al
            final metaMap = response.meta as dynamic;
            if (metaMap != null) {
              currentPageNum = metaMap.currentPage ?? 1;
              lastPageNum = metaMap.lastPage ?? metaMap.totalPages ?? 1;
              totalItemsCount = metaMap.total ?? invoices.length;
            }
          } catch (e) {
            // Meta parse edilemezse varsayılan değerleri kullan
            if (kDebugMode) {
              print('⚠️ Meta parse edilemedi: $e');
            }
          }
        }
        
        final hasMore = currentPageNum < lastPageNum;
        
        emit(InvoiceLoaded(
          invoices: invoices,
          currentPage: currentPageNum,
          totalPages: lastPageNum,
          totalItems: totalItemsCount,
          invoiceType: event.invoiceType,
          hasMore: hasMore,
          isLoadingMore: false,
        ));
      } else {
        emit(InvoiceError(
          message: response?.message ?? 'Faturalar yenilenirken bir hata oluştu',
          invoiceType: event.invoiceType,
        ));
      }
    } catch (e) {
      emit(InvoiceError(
        message: 'Faturalar yenilenirken bir hata oluştu: ${e.toString()}',
        invoiceType: event.invoiceType,
      ));
    }
  }

  Future<void> _onLoadMoreInvoices(
    LoadMoreInvoicesEvent event,
    Emitter<InvoiceState> emit,
  ) async {
    final currentState = state;
    if (currentState is! InvoiceLoaded) return;
    if (currentState.isLoadingMore || !currentState.hasMore) return;
    
    // Loading more state'ine geç
    emit(currentState.copyWith(isLoadingMore: true));
    
    try {
      final nextPage = currentState.currentPage + 1;
      final response = event.invoiceType == InvoiceListType.sales
          ? await _invoiceRepository.getSalesInvoices(
              page: nextPage,
              perPage: event.perPage,
              search: event.search,
              sort: event.sort,
              direction: event.direction,
              filters: event.filters,
            )
          : event.invoiceType == InvoiceListType.inbox
              ? await _invoiceRepository.getInboxInvoices(
                  page: nextPage,
                  perPage: event.perPage,
                  search: event.search,
                  sort: event.sort,
                  direction: event.direction,
                  filters: event.filters,
                )
              : await _invoiceRepository.getPurchaseInvoices(
                  page: nextPage,
                  perPage: event.perPage,
                  search: event.search,
                  sort: event.sort,
                  direction: event.direction,
                  filters: event.filters,
                );

      if (response != null && response.success == true) {
        final newInvoices = response.data ?? <InvoicePurchaseModel>[];
        
        // Meta bilgisini al
        int currentPageNum = nextPage;
        int lastPageNum = currentState.totalPages;
        int totalItemsCount = currentState.totalItems;
        
        if (response.meta != null) {
          try {
            // Meta'dan pagination bilgilerini al
            final metaMap = response.meta as dynamic;
            if (metaMap != null) {
              currentPageNum = metaMap.currentPage ?? nextPage;
              lastPageNum = metaMap.lastPage ?? metaMap.totalPages ?? currentState.totalPages;
              totalItemsCount = metaMap.total ?? currentState.totalItems;
            }
          } catch (e) {
            // Meta parse edilemezse varsayılan değerleri kullan
            if (kDebugMode) {
              print('⚠️ Meta parse edilemedi: $e');
            }
          }
        }
        
        // Mevcut faturaların üzerine yeni faturaları ekle
        final allInvoices = [...currentState.invoices, ...newInvoices];
        final hasMore = currentPageNum < lastPageNum;
        
        emit(InvoiceLoaded(
          invoices: allInvoices,
          currentPage: currentPageNum,
          totalPages: lastPageNum,
          totalItems: totalItemsCount,
          invoiceType: event.invoiceType,
          hasMore: hasMore,
          isLoadingMore: false,
        ));
      } else {
        // Hata durumunda loading more'u kapat
        emit(currentState.copyWith(isLoadingMore: false));
      }
    } catch (e) {
      // Hata durumunda loading more'u kapat
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }
}

