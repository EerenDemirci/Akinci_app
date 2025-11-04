import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/features/Retail/data/models/list_retail_sales_model.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';

abstract class IHomeRepository {
  Future<BaseResponse<List<ListRetailSalesModel>>?> getRecentSales(int limit);
  Future<BaseResponse<List<ListRetailSalesModel>>?> getMonthlySales(DateTime month);
}

class HomeRepository extends IHomeRepository {
  final RetailRepository _retailRepository;

  HomeRepository({required RetailRepository retailRepository})
      : _retailRepository = retailRepository;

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
}

