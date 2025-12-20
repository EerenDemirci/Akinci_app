import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/invoice_bloc.dart';
import 'package:synclist/src/features/Accounting/data/models/invoice_purchase_model.dart';

enum InvoiceListType {
  sales, // Satış Faturaları
  purchase, // Alış Faturaları
  inbox, // Gelen Kutusu
}

class InvoiceListPage extends StatefulWidget {
  final InvoiceListType type;

  const InvoiceListPage({
    super.key,
    required this.type,
  });

  @override
  State<InvoiceListPage> createState() => _InvoiceListPageState();
}

class _InvoiceListPageState extends State<InvoiceListPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  DateTime? _lastLoadMoreTime;

  String get _emptyStateMessage {
    switch (widget.type) {
      case InvoiceListType.sales:
        return 'Satış faturası bulunamadı';
      case InvoiceListType.purchase:
        return 'Alış faturası bulunamadı';
      case InvoiceListType.inbox:
        return 'Fatura bulunamadı';
    }
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {});
    });
    
    // Scroll listener ekle - infinite scroll için
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // İlk yükleme - addPostFrameCallback kullanarak main thread'i bloklamadan yükle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      
      final state = context.read<InvoiceBloc>().state;
      bool shouldLoad = false;
      
      if (state is! InvoiceLoaded) {
        // Henüz yüklenmemiş
        shouldLoad = true;
      } else if (state.invoiceType != widget.type) {
        // Farklı tip yüklenmişse
        shouldLoad = true;
      }
      
      if (shouldLoad) {
        // Henüz yüklenmemiş veya farklı tip yüklenmişse yükle
        if (widget.type == InvoiceListType.sales || 
            widget.type == InvoiceListType.purchase || 
            widget.type == InvoiceListType.inbox) {
          context.read<InvoiceBloc>().add(LoadInvoicesEvent(
            invoiceType: widget.type,
            page: 1,
            perPage: 10,
            search: '',
            sort: 'issue_date',
            direction: 'desc',
          ));
        }
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_isLoadingMore) return; // Zaten yükleme yapılıyorsa tekrar tetikleme
    
    // Debounce: 500ms içinde birden fazla çağrıyı engelle
    final now = DateTime.now();
    if (_lastLoadMoreTime != null && 
        now.difference(_lastLoadMoreTime!) < const Duration(milliseconds: 500)) {
      return;
    }
    
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    
    // Listenin sonuna 200px kala daha fazla yükle
    if (currentScroll >= maxScroll - 200 && maxScroll > 0) {
      final state = context.read<InvoiceBloc>().state;
      if (state is InvoiceLoaded && 
          state.hasMore && 
          !state.isLoadingMore && 
          !_isLoadingMore &&
          state.invoiceType == widget.type) {
        _isLoadingMore = true;
        _lastLoadMoreTime = now;
        context.read<InvoiceBloc>().add(LoadMoreInvoicesEvent(
          invoiceType: widget.type,
          perPage: 10,
          search: _searchController.text,
          sort: 'issue_date',
          direction: 'desc',
        ));
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Search and Filter Section
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: _buildSearchAndFilter(),
            ),
            
            // Main Content Area
            Expanded(
              child: _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Row(
      children: [
        // Search Bar
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  size: 20,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Ara',
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                      filled: true,
                      fillColor: Colors.transparent,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Filter Icon
        GestureDetector(
          onTap: () {
            // TODO: Filter modalı aç
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.filter_list,
              size: 20,
              color: Colors.grey[600],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return BlocConsumer<InvoiceBloc, InvoiceState>(
      listener: (context, state) {
        // Loading more durumunu güncelle
        if (state is InvoiceLoaded) {
          _isLoadingMore = state.isLoadingMore;
        } else {
          _isLoadingMore = false;
        }
      },
      builder: (context, state) {
        if (state is InvoiceLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is InvoiceLoaded) {
          // Fatura tipi kontrolü
          if (state.invoiceType != widget.type) {
            return _buildEmptyState();
          }

          final invoices = state.invoices;
          
          // Arama filtresi uygula
          final filteredInvoices = invoices.where((invoice) {
            if (_searchController.text.isEmpty) {
              return true;
            }
            final query = _searchController.text.toLowerCase();
            final invoiceNumber = invoice.invoiceNumber?.toString().toLowerCase() ?? '';
            final customerName = invoice.customer.fullName.toLowerCase();
            final profile = invoice.profile.label.toLowerCase();
            
            return invoiceNumber.contains(query) ||
                customerName.contains(query) ||
                profile.contains(query);
          }).toList();

          if (filteredInvoices.isEmpty) {
            return _buildEmptyState();
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<InvoiceBloc>().add(RefreshInvoicesEvent(
                invoiceType: widget.type,
                perPage: 10,
                search: _searchController.text,
                sort: 'issue_date',
                direction: 'desc',
              ));
              // Biraz bekle ki state güncellensin
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: ListView.separated(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: filteredInvoices.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (context, index) {
                // Loading indicator'dan önce separator ekleme
                if (index == filteredInvoices.length - 1 && state.hasMore) {
                  return const SizedBox(height: 12);
                }
                // Loading indicator için separator ekleme
                if (index == filteredInvoices.length) {
                  return const SizedBox.shrink();
                }
                return const SizedBox(height: 12);
              },
              itemBuilder: (context, index) {
                // Loading indicator göster
                if (index == filteredInvoices.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: state.isLoadingMore
                          ? const CircularProgressIndicator()
                          : const SizedBox.shrink(),
                    ),
                  );
                }
                
                final invoice = filteredInvoices[index];
                return _buildInvoiceCard(invoice);
              },
            ),
          );
        } else if (state is InvoiceError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 80,
                  color: Colors.red[400],
                ),
                const SizedBox(height: 16),
                Text(
                  state.message,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<InvoiceBloc>().add(LoadInvoicesEvent(
                      invoiceType: widget.type,
                      page: 1,
                      perPage: 10,
                      search: _searchController.text,
                      sort: 'issue_date',
                      direction: 'desc',
                    ));
                  },
                  child: const Text(
                    'Tekrar Dene',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return _buildEmptyState();
      },
    );
  }

  Widget _buildInvoiceCard(InvoicePurchaseModel invoice) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sol Taraf - Fatura Bilgileri
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Fatura Başlığı
                    Text(
                      invoice.invoiceNumber?.toString() ?? 'Taslak #${invoice.id}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${invoice.profile.label} - ${invoice.type.label}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Fatura Tarihi
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fatura Tarihi',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          invoice.issueDate,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black87,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(width: 12),
              
              // Orta-Sağ - Taglar
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      invoice.type.label,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      invoice.status.label,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(width: 12),
              
              // Sağ Taraf - Tutar ve Buton
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Tutar
                  Text(
                    '${invoice.currency.symbol}${invoice.amounts.payableAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // İncele Butonu
                  GestureDetector(
                    onTap: () {
                      // Fatura detay sayfasına yönlendir
                      context.push('/invoice-detail/${invoice.id}');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'İncele',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            _emptyStateMessage,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }
}

