import 'package:flutter/material.dart';

enum InvoiceListType {
  sales, // Satış Faturaları
  purchase, // Alış Faturaları
  inbox, // Gelen Kutusu
}

// MOCK DATA CLASS - Fatura bilgileri için
class InvoiceData {
  final String id;
  final String title;
  final String date;
  final double amount;
  final String type; // "Satış Faturası" veya "Alış Faturası"
  final String status; // "Taslak", "Ödendi", vb.

  InvoiceData({
    required this.id,
    required this.title,
    required this.date,
    required this.amount,
    required this.type,
    required this.status,
  });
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

  // MOCK DATA - Satış faturaları
  final List<InvoiceData> _salesInvoices = [
    InvoiceData(
      id: '5164',
      title: 'Taslak #5164 - e-Arşiv Fatura',
      date: '2025-10-02',
      amount: 64274.0,
      type: 'Satış Faturası',
      status: 'Taslak',
    ),
    InvoiceData(
      id: '5165',
      title: 'Taslak #5165 - e-Fatura',
      date: '2025-10-01',
      amount: 12500.0,
      type: 'Satış Faturası',
      status: 'Taslak',
    ),
  ];

  // MOCK DATA - Alış faturaları
  final List<InvoiceData> _purchaseInvoices = [
    InvoiceData(
      id: '4164',
      title: 'Taslak #4164 - e-Arşiv Fatura',
      date: '2025-10-02',
      amount: 35000.0,
      type: 'Alış Faturası',
      status: 'Taslak',
    ),
    InvoiceData(
      id: '4165',
      title: 'Taslak #4165 - e-Fatura',
      date: '2025-10-01',
      amount: 18500.0,
      type: 'Alış Faturası',
      status: 'Taslak',
    ),
  ];

  List<InvoiceData> get _invoices {
    switch (widget.type) {
      case InvoiceListType.sales:
        return _salesInvoices;
      case InvoiceListType.purchase:
        return _purchaseInvoices;
      case InvoiceListType.inbox:
        return [..._salesInvoices, ..._purchaseInvoices];
    }
  }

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
  }

  @override
  void dispose() {
    _searchController.dispose();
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
              child: _invoices.isEmpty
                  ? _buildEmptyState()
                  : _buildInvoiceList(),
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

  Widget _buildInvoiceList() {
    final filteredInvoices = _invoices.where((invoice) {
      if (_searchController.text.isEmpty) {
        return true;
      }
      final query = _searchController.text.toLowerCase();
      return invoice.title.toLowerCase().contains(query) ||
          invoice.id.toLowerCase().contains(query);
    }).toList();

    if (filteredInvoices.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: filteredInvoices.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final invoice = filteredInvoices[index];
        return _buildInvoiceCard(invoice);
      },
    );
  }

  Widget _buildInvoiceCard(InvoiceData invoice) {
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
                      invoice.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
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
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          invoice.date,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black87,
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
                      invoice.type,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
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
                      invoice.status,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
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
                    '₺${invoice.amount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // İncele Butonu
                  GestureDetector(
                    onTap: () {
                      // TODO: Fatura detay sayfasına yönlendir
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
            ),
          ),
        ],
      ),
    );
  }
}

