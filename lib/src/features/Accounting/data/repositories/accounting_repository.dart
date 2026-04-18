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
      
      // Tarih validasyonu ve debug log
      if (kDebugMode) {
        print('📊 Accounting Data Request:');
        print('   Start Date: $startDateStr (${startDate.year})');
        print('   End Date: $endDateStr (${endDate.year})');
        
        // Tarih geçerliliğini kontrol et
        final now = DateTime.now();
        if (startDate.year > now.year || endDate.year > now.year) {
          print('⚠️ UYARI: Gelecek tarih kullanılıyor! Şu anki yıl: ${now.year}');
        }
      }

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

      // Finansal hareketleri (activities) oluştur
      final List<FinancialActivity> activities = [];
      
      // Satışları ekle (Gelir)
      if (retailSalesResponse != null && retailSalesResponse.data != null) {
        for (final sale in retailSalesResponse.data!) {
          activities.add(FinancialActivity(
            title: 'Satış: ${sale.saleNumber}',
            subTitle: 'Perakende Satış',
            date: sale.saleDate,
            amount: double.tryParse(sale.totalAmount) ?? 0,
            isIncome: true,
          ));
        }
      }
      
      // Faturaları ekle (Gider)
      if (invoicePurchasesResponse != null && invoicePurchasesResponse.data != null) {
        for (final invoice in invoicePurchasesResponse.data!) {
          activities.add(FinancialActivity(
            title: invoice.customer.name,
            subTitle: 'Alış Faturası',
            date: DateTime.parse(invoice.issueDate),
            amount: invoice.amounts.payableAmount,
            isIncome: false,
          ));
        }
      }
      
      // Tarihe göre azalan sırada (en yeni en üstte) sırala
      activities.sort((a, b) => b.date.compareTo(a.date));

      final accountingData = AccountingData(
        totalSales: totalSales,
        transactionCount: transactionCount,
        averageSale: averageSale,
        incomingInvoices: incomingInvoices,
        customerBalance: customerBalance,
        totalExpense: totalExpense,
        dailyTrend: dailyTrend,
        activities: activities,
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
      // Tarih validasyonu
      if (kDebugMode) {
        print('📅 Retail Sales API - Tarih aralığı: $startDate - $endDate');
        print('ℹ️  Not: Filter API\'ye gönderilmiyor, client-side filtreleme yapılacak');
      }
      
      final limitedPerPage = 100; // API limiti
      
      // NewProjectLib'deki gibi filter GÖNDERMİYORUZ - sadece temel parametreler
      // Client-side'da filtreleme yapacağız
      final Map<String, dynamic> queryParams = {
        'page': 1,
        'per_page': limitedPerPage,
        'search': '',
        'sort': 'sale_date',
        'direction': 'desc',
      };
      
      if (kDebugMode) {
        print('📤 Retail Sales API Request:');
        print('   Query Params: $queryParams');
        print('   Filter: Client-side filtreleme yapılacak');
      }
      
      final result = await RestApiService.instance.dio.get(
        '/company/retail-sales',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      if (kDebugMode) {
        print('📥 Retail Sales API Response:');
        print('   Status Code: ${result.statusCode}');
      }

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

      // Boş liste durumunu özel olarak ele al
      final dynamic data = jsonMap['data'];
      if (data == null || (data is List && data.isEmpty)) {
        return BaseResponse<List<ListRetailSalesModel>>(
          data: [],
          message: jsonMap['message'] as String? ?? 'Perakende satışları başarıyla getirildi.',
          success: jsonMap['success'] as bool? ?? true,
          meta: null,
        );
      }

      final response = BaseResponse<List<ListRetailSalesModel>>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return <ListRetailSalesModel>[];
          final List<dynamic> list = json is List ? json : [];
          return list.map((item) {
            try {
              return ListRetailSalesModel.fromJson(
                item is String ? jsonDecode(item) as Map<String, dynamic> : item as Map<String, dynamic>,
              );
            } catch (e) {
              if (kDebugMode) {
                print('❌ Retail sale parse edilirken hata: $e');
                print('   Item: $item');
              }
              rethrow;
            }
          }).toList();
        },
      );

      // Client-side filtreleme: Tarih aralığına göre filtrele
      if (response.data != null && response.data!.isNotEmpty) {
        final startDateTime = DateTime.parse(startDate);
        final endDateTime = DateTime.parse(endDate).add(const Duration(days: 1)).subtract(const Duration(seconds: 1));
        
        final filteredSales = response.data!.where((sale) {
          final saleDate = sale.saleDate;
          // Sadece tarih kısmını karşılaştır (saat kısmını yok say)
          final saleDateOnly = DateTime(saleDate.year, saleDate.month, saleDate.day);
          final startDateOnly = DateTime(startDateTime.year, startDateTime.month, startDateTime.day);
          final endDateOnly = DateTime(endDateTime.year, endDateTime.month, endDateTime.day);
          
          // Tarih aralığı kontrolü: startDate <= saleDate <= endDate
          return (saleDateOnly.isAfter(startDateOnly.subtract(const Duration(days: 1))) &&
                  saleDateOnly.isBefore(endDateOnly.add(const Duration(days: 1))));
        }).toList();

        if (kDebugMode) {
          print('📊 Retail Sales Filtreleme:');
          print('   Toplam: ${response.data!.length}');
          print('   Filtrelenmiş: ${filteredSales.length}');
        }

        return BaseResponse<List<ListRetailSalesModel>>(
          data: filteredSales,
          message: response.message,
          success: response.success,
          meta: response.meta,
        );
      }

      return response;
    } catch (e) {
      if (kDebugMode) {
        print('❌ Retail Sales API hatası: $e');
        if (e is DioException) {
          print('   Status Code: ${e.response?.statusCode}');
          print('   Response Data: ${e.response?.data}');
          
          // 500 hatası durumunda response body'yi kontrol et
          if (e.response?.statusCode == 500) {
            final responseData = e.response?.data;
            if (responseData is Map<String, dynamic>) {
              final message = responseData['message'] as String?;
              if (message != null) {
                print('   API Mesajı: $message');
              }
            }
          }
        }
      }
      
      // Hata durumunda boş liste döndür (null yerine)
      // API'den gelen hata mesajını kullan
      String errorMessage = 'Perakende satışları getirilirken bir hata oluştu';
      if (e is DioException && e.response?.data is Map<String, dynamic>) {
        final responseData = e.response!.data as Map<String, dynamic>;
        errorMessage = responseData['message'] as String? ?? errorMessage;
      }
      
      return BaseResponse<List<ListRetailSalesModel>>(
        data: [],
        message: errorMessage,
        success: false,
      );
    }
  }

  Future<BaseResponse<List<InvoicePurchaseModel>>?> _getInvoicePurchases(
    String startDate,
    String endDate,
  ) async {
    try {
      // Tarih validasyonu
      if (kDebugMode) {
        print('📅 Invoice Purchases API - Tarih aralığı: $startDate - $endDate');
        print('ℹ️  Not: Filter API\'ye gönderilmiyor, client-side filtreleme yapılacak');
      }
      
      final limitedPerPage = 100; // API limiti
      
      // NewProjectLib'deki gibi filter GÖNDERMİYORUZ - sadece temel parametreler
      // Client-side'da filtreleme yapacağız
      final Map<String, dynamic> queryParams = {
        'page': 1,
        'per_page': limitedPerPage,
        'search': '',
      };
      
      if (kDebugMode) {
        print('📤 Invoice Purchases API Request:');
        print('   Query Params: $queryParams');
        print('   Filter: Client-side filtreleme yapılacak');
      }
      
      final result = await RestApiService.instance.dio.get(
        '/company/invoices/purchases',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      if (kDebugMode) {
        print('📥 Invoice Purchases API Response:');
        print('   Status Code: ${result.statusCode}');
      }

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

      // Boş liste durumunu özel olarak ele al (InvoiceRepository ile aynı mantık)
      final dynamic data = jsonMap['data'];
      if (data == null || (data is List && data.isEmpty)) {
        return BaseResponse<List<InvoicePurchaseModel>>(
          data: [],
          message: jsonMap['message'] as String? ?? 'Alış faturaları başarıyla getirildi.',
          success: jsonMap['success'] as bool? ?? true,
          meta: null,
        );
      }

      final response = BaseResponse<List<InvoicePurchaseModel>>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return <InvoicePurchaseModel>[];
          final List<dynamic> list = json is List ? json : [];
          return list.map((item) {
            try {
              return InvoicePurchaseModel.fromJson(item as Map<String, dynamic>);
            } catch (e) {
              if (kDebugMode) {
                print('❌ Fatura parse edilirken hata: $e');
                print('   Item: $item');
              }
              rethrow;
            }
          }).toList();
        },
      );

      // Client-side filtreleme: Tarih aralığına göre filtrele
      if (response.data != null && response.data!.isNotEmpty) {
        final startDateTime = DateTime.parse(startDate);
        final endDateTime = DateTime.parse(endDate).add(const Duration(days: 1)).subtract(const Duration(seconds: 1));
        
        final filteredInvoices = response.data!.where((invoice) {
          try {
            // issueDate formatı: "2025-10-27" (sadece tarih)
            final issueDate = DateTime.parse(invoice.issueDate);
            // Sadece tarih kısmını karşılaştır (saat kısmını yok say)
            final issueDateOnly = DateTime(issueDate.year, issueDate.month, issueDate.day);
            final startDateOnly = DateTime(startDateTime.year, startDateTime.month, startDateTime.day);
            final endDateOnly = DateTime(endDateTime.year, endDateTime.month, endDateTime.day);
            
            // Tarih aralığı kontrolü: startDate <= issueDate <= endDate
            return (issueDateOnly.isAfter(startDateOnly.subtract(const Duration(days: 1))) &&
                    issueDateOnly.isBefore(endDateOnly.add(const Duration(days: 1))));
          } catch (e) {
            if (kDebugMode) {
              print('⚠️  Fatura tarihi parse edilemedi: ${invoice.issueDate}');
            }
            return false;
          }
        }).toList();

        if (kDebugMode) {
          print('📊 Invoice Purchases Filtreleme:');
          print('   Toplam: ${response.data!.length}');
          print('   Filtrelenmiş: ${filteredInvoices.length}');
        }

        return BaseResponse<List<InvoicePurchaseModel>>(
          data: filteredInvoices,
          message: response.message,
          success: response.success,
          meta: response.meta,
        );
      }

      return response;
    } catch (e) {
      if (kDebugMode) {
        print('❌ Invoice Purchases API hatası: $e');
        if (e is DioException) {
          print('   Status Code: ${e.response?.statusCode}');
          print('   Response Data: ${e.response?.data}');
          
          // 500 hatası durumunda response body'yi kontrol et
          if (e.response?.statusCode == 500) {
            final responseData = e.response?.data;
            if (responseData is Map<String, dynamic>) {
              final message = responseData['message'] as String?;
              if (message != null) {
                print('   API Mesajı: $message');
              }
            }
          }
        }
      }
      
      // Hata durumunda boş liste döndür (null yerine)
      // API'den gelen hata mesajını kullan
      String errorMessage = 'Alış faturaları getirilirken bir hata oluştu';
      if (e is DioException && e.response?.data is Map<String, dynamic>) {
        final responseData = e.response!.data as Map<String, dynamic>;
        errorMessage = responseData['message'] as String? ?? errorMessage;
      }
      
      return BaseResponse<List<InvoicePurchaseModel>>(
        data: [],
        message: errorMessage,
        success: false,
      );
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

