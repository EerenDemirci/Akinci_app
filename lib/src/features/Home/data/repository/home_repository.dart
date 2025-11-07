import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/features/Retail/data/models/list_retail_sales_model.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';
import 'package:synclist/src/features/Invoice/data/repositories/invoice_repository.dart';
import 'package:synclist/src/features/Accounting/data/models/invoice_purchase_model.dart';

abstract class IHomeRepository {
  Future<BaseResponse<List<ListRetailSalesModel>>?> getRecentSales(int limit);
  Future<BaseResponse<List<ListRetailSalesModel>>?> getMonthlySales(DateTime month);
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getMonthlyExpenses(DateTime month);
}

class HomeRepository extends IHomeRepository {
  final RetailRepository _retailRepository;
  final InvoiceRepository _invoiceRepository;

  HomeRepository({
    required RetailRepository retailRepository,
    required InvoiceRepository invoiceRepository,
  })  : _retailRepository = retailRepository,
        _invoiceRepository = invoiceRepository;

  @override
  Future<BaseResponse<List<ListRetailSalesModel>>?> getRecentSales(int limit) async {
    // Son satışları çek - tarihe göre azalan sıralama
    return await _retailRepository.getListRetailSales(
      'desc', // direction - azalan sıralama için
      null, // filters
      1, // page
      limit, // perPage - kaç tane satış isteniyor (ana sayfa için 5)
      '', // search
      'sale_date', // sort - tarihe göre sıralama
    );
  }

  @override
  Future<BaseResponse<List<ListRetailSalesModel>>?> getMonthlySales(DateTime month) async {
    // Belirli bir ayın satışlarını çek
    // Tarih filtresi için filters array'ini kullanabiliriz
    // Format: ['sale_date>=2025-10-01', 'sale_date<=2025-10-31']
    // TODO: API tarih filtresi formatı netleşince burada kullanılacak
    // Şimdilik tüm satışları çekip client-side filtreleme yapıyoruz
    
    return await _retailRepository.getListRetailSales(
      null, // direction
      null, // filters - TODO: Tarih filtresi eklenecek (format: ['sale_date>=2025-10-01', 'sale_date<=2025-10-31'])
      1, // page
      100, // perPage - API maksimum limiti (100)
      '', // search
      'sale_date', // sort
    );
  }

  @override
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getMonthlyExpenses(DateTime month) async {
    // Belirli bir ayın alış faturalarını çek (işletme giderleri için)
    // Tarih filtresi için filters array'ini kullanabiliriz
    // Format: ['issue_date>=2025-10-01', 'issue_date<=2025-10-31']
    
    final startDate = DateTime(month.year, month.month, 1);
    final endDate = DateTime(month.year, month.month + 1, 0, 23, 59, 59);
    
    final startDateStr = '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}';
    final endDateStr = '${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}';
    
    final filters = [
      'issue_date>=$startDateStr',
      'issue_date<=$endDateStr',
    ];
    
    return await _invoiceRepository.getPurchaseInvoices(
      page: 1,
      perPage: 100, // API maksimum limiti (100)
      search: '',
      sort: 'issue_date',
      direction: 'desc',
      filters: filters,
    );
  }
}

