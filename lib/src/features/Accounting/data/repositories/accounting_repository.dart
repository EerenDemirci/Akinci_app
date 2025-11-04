import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';
import 'package:synclist/src/features/Accounting/data/models/accounting_data_model.dart';
import 'package:synclist/src/features/Accounting/data/models/invoice_purchase_model.dart';
import 'package:synclist/src/features/Retail/data/models/list_retail_sales_model.dart';

abstract class IAccountingRepository {
  Future<BaseResponse<AccountingData>?> getAccountingData(
    DateTime startDate,
    DateTime endDate,
  );
}

class AccountingRepository extends IAccountingRepository {
  @override
  Future<BaseResponse<AccountingData>?> getAccountingData(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      // Tarih formatı: YYYY-MM-DD
      final startDateStr = startDate.toIso8601String().split('T')[0];
      final endDateStr = endDate.toIso8601String().split('T')[0];

      // Paralel API çağrıları
      final results = await Future.wait([
        // 1. Retail Sales - Satış verileri
        _getRetailSales(startDateStr, endDateStr),
        // 2. Invoice Purchases - Gelen faturalar ve giderler
        _getInvoicePurchases(startDateStr, endDateStr),
      ]);

      final retailSalesResponse = results[0] as BaseResponse<List<ListRetailSalesModel>>?;
      final invoicePurchasesResponse = results[1] as BaseResponse<List<InvoicePurchaseModel>>?;

      // Verileri hesapla
      double totalSales = 0;
      int transactionCount = 0;
      final Map<String, double> dailySalesMap = {};

      if (retailSalesResponse != null && retailSalesResponse.success == true) {
        final sales = retailSalesResponse.data ?? [];
        transactionCount = sales.length;
        
        for (final sale in sales) {
          final amount = double.tryParse(sale.totalAmount) ?? 0;
          totalSales += amount;
          
          // Günlük trend için tarihe göre grupla
          final saleDate = sale.saleDate.toIso8601String().split('T')[0];
          dailySalesMap[saleDate] = (dailySalesMap[saleDate] ?? 0) + amount;
        }
      }

      // Gelen faturalar ve giderler
      double incomingInvoices = 0;
      double totalExpense = 0;

      if (invoicePurchasesResponse != null && invoicePurchasesResponse.success == true) {
        final invoices = invoicePurchasesResponse.data ?? [];
        
        for (final invoice in invoices) {
          final amount = invoice.amounts.payableAmount;
          incomingInvoices += amount;
          totalExpense += amount; // Alış faturaları gider olarak kabul edilir
        }
      }

      // Müşteri bakiyesi - Şu an için 0 olarak ayarlı (gerekirse API'den çekilebilir)
      double customerBalance = 0;

      // Günlük trend verilerini hazırla
      final dailyTrend = _prepareDailyTrend(dailySalesMap, startDate, endDate);

      // Ortalama satış hesapla
      final averageSale = transactionCount > 0 ? (totalSales / transactionCount).toDouble() : 0.0;

      final accountingData = AccountingData(
        totalSales: totalSales,
        transactionCount: transactionCount,
        averageSale: averageSale,
        incomingInvoices: incomingInvoices,
        customerBalance: customerBalance,
        totalExpense: totalExpense,
        dailyTrend: dailyTrend,
      );

      return BaseResponse<AccountingData>(
        data: accountingData,
        message: 'Muhasebe verileri başarıyla getirildi',
        success: true,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Muhasebe verileri alınırken hata: $e');
      }
      return BaseResponse<AccountingData>(
        data: null,
        message: 'Muhasebe verileri alınırken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  Future<BaseResponse<List<ListRetailSalesModel>>?> _getRetailSales(
    String startDate,
    String endDate,
  ) async {
    try {
      final limitedPerPage = 100; // API limiti
      
      // filters[] formatını manuel olarak oluştur
      final Map<String, dynamic> queryParams = {
        'page': 1,
        'per_page': limitedPerPage,
        'search': '',
        'sort': 'sale_date',
        'direction': 'desc',
      };
      
      // filters[] formatını manuel olarak ekle
      final filters = [
        'sale_date>=$startDate',
        'sale_date<=$endDate',
      ];
      
      // Dio ListFormat.multiCompatible ile filters[] formatını kullanır
      queryParams['filters'] = filters;
      
      final result = await RestApiService.instance.dio.get(
        '/company/retail-sales',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );

      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<ListRetailSalesModel>>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<List<ListRetailSalesModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;

          if (raw is Map<String, dynamic>) {
            if (raw['data'] is List) {
              listDynamic = raw['data'];
            } else if (raw['items'] is List) {
              listDynamic = raw['items'];
            } else {
              final firstList = raw.values.firstWhere(
                (v) => v is List,
                orElse: () => <dynamic>[],
              );
              listDynamic = firstList;
            }
          }

          final List<dynamic> list = (listDynamic as List?) ?? <dynamic>[];
          return list
              .map((e) => ListRetailSalesModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Retail Sales API hatası: $e');
      }
      return null;
    }
  }

  Future<BaseResponse<List<InvoicePurchaseModel>>?> _getInvoicePurchases(
    String startDate,
    String endDate,
  ) async {
    try {
      final limitedPerPage = 100; // API limiti
      
      // filters[] formatını manuel olarak oluştur
      final Map<String, dynamic> queryParams = {
        'page': 1,
        'per_page': limitedPerPage,
        'search': '',
      };
      
      // filters[] formatını manuel olarak ekle
      final filters = [
        'issue_date>=$startDate',
        'issue_date<=$endDate',
      ];
      
      // Dio ListFormat.multiCompatible ile filters[] formatını kullanır
      queryParams['filters'] = filters;
      
      final result = await RestApiService.instance.dio.get(
        '/company/invoices/purchases',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );

      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<InvoicePurchaseModel>>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<List<InvoicePurchaseModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;

          if (raw is Map<String, dynamic>) {
            if (raw['data'] is List) {
              listDynamic = raw['data'];
            } else if (raw['items'] is List) {
              listDynamic = raw['items'];
            } else {
              final firstList = raw.values.firstWhere(
                (v) => v is List,
                orElse: () => <dynamic>[],
              );
              listDynamic = firstList;
            }
          }

          final List<dynamic> list = (listDynamic as List?) ?? <dynamic>[];
          return list
              .map((e) {
                try {
                  return InvoicePurchaseModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  );
                } catch (err) {
                  if (kDebugMode) {
                    print('❌ Invoice Purchase parse hatası: $err');
                  }
                  rethrow;
                }
              })
              .toList();
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Invoice Purchases API hatası: $e');
      }
      return null;
    }
  }


  List<Map<String, dynamic>> _prepareDailyTrend(
    Map<String, double> dailySalesMap,
    DateTime startDate,
    DateTime endDate,
  ) {
    final List<Map<String, dynamic>> trend = [];
    
    // Tarih farkını hesapla
    final daysDifference = endDate.difference(startDate).inDays;
    
    if (daysDifference <= 7) {
      // Bugün veya Bu Hafta - Günlük
      final weekdays = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
      for (int i = 0; i <= daysDifference; i++) {
        final date = startDate.add(Duration(days: i));
        final dateStr = date.toIso8601String().split('T')[0];
        final weekday = weekdays[date.weekday - 1];
        trend.add({
          'day': weekday,
          'value': (dailySalesMap[dateStr] ?? 0).toInt(),
        });
      }
    } else if (daysDifference <= 31) {
      // Bu Ay - Haftalık
      int weekNumber = 1;
      double weekTotal = 0;
      
      for (int i = 0; i <= daysDifference; i++) {
        final date = startDate.add(Duration(days: i));
        final dateStr = date.toIso8601String().split('T')[0];
        weekTotal += dailySalesMap[dateStr] ?? 0;
        
        // Hafta sonu (Pazar) veya ay sonu
        if (date.weekday == 7 || date.day == endDate.day) {
          trend.add({
            'day': 'Hf $weekNumber',
            'value': weekTotal.toInt(),
          });
          weekNumber++;
          weekTotal = 0;
        }
      }
    } else {
      // Bu Yıl - Aylık
      final months = ['Oca', 'Şub', 'Mar', 'Nis', 'May', 'Haz', 'Tem', 'Ağu', 'Eyl', 'Eki', 'Kas', 'Ara'];
      
      for (int month = startDate.month; month <= endDate.month; month++) {
        double monthTotal = 0;
        for (final entry in dailySalesMap.entries) {
          final entryDate = DateTime.parse(entry.key);
          if (entryDate.month == month && entryDate.year == startDate.year) {
            monthTotal += entry.value;
          }
        }
        trend.add({
          'day': months[month - 1],
          'value': monthTotal.toInt(),
        });
      }
    }
    
    return trend;
  }
}

