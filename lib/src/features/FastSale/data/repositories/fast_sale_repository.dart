import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';
import 'package:synclist/src/features/FastSale/data/models/close_eod_session_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_active_eod_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_cash_boxes_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_customers_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';
import 'package:synclist/src/features/FastSale/data/models/barcode_process_model.dart';

// Helper fonksiyon: Meta objesi içindeki Type cast hatalarını düzelt
Map<String, dynamic> _fixMetaTypeCasts(Map<String, dynamic> json) {
  final fixed = Map<String, dynamic>.from(json);
  
  if (fixed['meta'] != null && fixed['meta'] is Map) {
    print('🔧 Fixing Meta object...');
    final metaMap = Map<String, dynamic>.from(fixed['meta'] as Map);
    
    // prefix alanı int ise String'e çevir
    if (metaMap['prefix'] != null && metaMap['prefix'] is int) {
      print('   🔄 Converting prefix from int to String: ${metaMap['prefix']}');
      metaMap['prefix'] = metaMap['prefix'].toString();
    }
    
    // message alanı int ise String'e çevir (BaseResponse içinde)
    if (fixed['message'] != null && fixed['message'] is int) {
      print('   🔄 Converting message from int to String: ${fixed['message']}');
      fixed['message'] = fixed['message'].toString();
    }
    
    // availableFilters içindeki options'ları düzelt
    if (metaMap['availableFilters'] != null && metaMap['availableFilters'] is List) {
      print('   🔧 Fixing availableFilters (${(metaMap['availableFilters'] as List).length} items)...');
      final filtersList = (metaMap['availableFilters'] as List).map((filter) {
        if (filter is Map) {
          final filterMap = Map<String, dynamic>.from(filter);
          
          // options listesini düzelt
          if (filterMap['options'] != null && filterMap['options'] is List) {
            print('      🔧 Fixing options in filter: ${filterMap['column']}');
            final optionsList = (filterMap['options'] as List).map((option) {
              if (option is Map) {
                final optionMap = Map<String, dynamic>.from(option);
                // value alanı int ise String'e çevir
                if (optionMap['value'] != null && optionMap['value'] is int) {
                  print('         🔄 Converting option.value from int to String: ${optionMap['value']}');
                  optionMap['value'] = optionMap['value'].toString();
                }
                // label alanı int ise String'e çevir
                if (optionMap['label'] != null && optionMap['label'] is int) {
                  print('         🔄 Converting option.label from int to String: ${optionMap['label']}');
                  optionMap['label'] = optionMap['label'].toString();
                }
                return optionMap;
              }
              return option;
            }).toList();
            filterMap['options'] = optionsList;
          }
          
          return filterMap;
        }
        return filter;
      }).toList();
      metaMap['availableFilters'] = filtersList;
    }
    
    fixed['meta'] = metaMap;
  }
  
  return fixed;
}

// Helper fonksiyon: Type cast hatalarını önlemek için
Map<String, dynamic> _fixTypeCasts(Map<String, dynamic> json) {
  final fixed = Map<String, dynamic>.from(json);
  
  print('🔧 _fixTypeCasts - Before fix:');
  print('   sku: ${fixed['sku']} (type: ${fixed['sku']?.runtimeType})');
  print('   barcode: ${fixed['barcode']} (type: ${fixed['barcode']?.runtimeType})');
  
  // sku ve barcode: int ise String'e çevir
  if (fixed['sku'] != null && fixed['sku'] is int) {
    print('   🔄 Converting sku from int to String: ${fixed['sku']}');
    fixed['sku'] = fixed['sku'].toString();
  }
  if (fixed['barcode'] != null && fixed['barcode'] is int) {
    print('   🔄 Converting barcode from int to String: ${fixed['barcode']}');
    fixed['barcode'] = fixed['barcode'].toString();
  }
  
  // type objesi içindeki value ve label: int ise String'e çevir
  if (fixed['type'] != null && fixed['type'] is Map) {
    print('   🔄 Fixing type object');
    final typeMap = Map<String, dynamic>.from(fixed['type'] as Map);
    print('      type.value: ${typeMap['value']} (type: ${typeMap['value']?.runtimeType})');
    print('      type.label: ${typeMap['label']} (type: ${typeMap['label']?.runtimeType})');
    
    if (typeMap['value'] != null && typeMap['value'] is int) {
      print('      🔄 Converting type.value from int to String: ${typeMap['value']}');
      typeMap['value'] = typeMap['value'].toString();
    }
    if (typeMap['label'] != null && typeMap['label'] is int) {
      print('      🔄 Converting type.label from int to String: ${typeMap['label']}');
      typeMap['label'] = typeMap['label'].toString();
    }
    fixed['type'] = typeMap;
  }
  
  // unit_code objesi içindeki value ve label: int ise String'e çevir
  if (fixed['unit_code'] != null && fixed['unit_code'] is Map) {
    print('   🔄 Fixing unit_code object');
    final unitCodeMap = Map<String, dynamic>.from(fixed['unit_code'] as Map);
    print('      unit_code.value: ${unitCodeMap['value']} (type: ${unitCodeMap['value']?.runtimeType})');
    print('      unit_code.label: ${unitCodeMap['label']} (type: ${unitCodeMap['label']?.runtimeType})');
    
    if (unitCodeMap['value'] != null && unitCodeMap['value'] is int) {
      print('      🔄 Converting unit_code.value from int to String: ${unitCodeMap['value']}');
      unitCodeMap['value'] = unitCodeMap['value'].toString();
    }
    if (unitCodeMap['label'] != null && unitCodeMap['label'] is int) {
      print('      🔄 Converting unit_code.label from int to String: ${unitCodeMap['label']}');
      unitCodeMap['label'] = unitCodeMap['label'].toString();
    }
    fixed['unit_code'] = unitCodeMap;
  }
  
  // Tüm nested objeleri kontrol et (retail_tax_rate, account_tax_rate, vs.)
  _fixNestedObjects(fixed, 'retail_tax_rate');
  _fixNestedObjects(fixed, 'account_tax_rate');
  _fixNestedObjects(fixed, 'retail_currency');
  _fixNestedObjects(fixed, 'account_currency');
  _fixNestedObjects(fixed, 'status');
  
  print('🔧 _fixTypeCasts - After fix:');
  print('   sku: ${fixed['sku']} (type: ${fixed['sku']?.runtimeType})');
  print('   barcode: ${fixed['barcode']} (type: ${fixed['barcode']?.runtimeType})');
  
  return fixed;
}

// Nested objelerdeki value/label/percentage alanlarını düzelt
void _fixNestedObjects(Map<String, dynamic> json, String key) {
  if (json[key] != null && json[key] is Map) {
    print('   🔧 Fixing nested object: $key');
    final objMap = Map<String, dynamic>.from(json[key] as Map);
    print('      Before: $objMap');
    bool changed = false;
    
    if (objMap['value'] != null && objMap['value'] is int) {
      print('      🔄 Converting $key.value from int to String: ${objMap['value']}');
      objMap['value'] = objMap['value'].toString();
      changed = true;
    }
    if (objMap['label'] != null && objMap['label'] is int) {
      print('      🔄 Converting $key.label from int to String: ${objMap['label']}');
      objMap['label'] = objMap['label'].toString();
      changed = true;
    }
    if (objMap['symbol'] != null && objMap['symbol'] is int) {
      print('      🔄 Converting $key.symbol from int to String: ${objMap['symbol']}');
      objMap['symbol'] = objMap['symbol'].toString();
      changed = true;
    }
    if (objMap['color'] != null && objMap['color'] is int) {
      print('      🔄 Converting $key.color from int to String: ${objMap['color']}');
      objMap['color'] = objMap['color'].toString();
      changed = true;
    }
    if (objMap['percentage'] != null) {
      if (objMap['percentage'] is String) {
        // percentage int olmalı, String ise int'e çevirmeye çalış
        try {
          print('      🔄 Converting $key.percentage from String to int: ${objMap['percentage']}');
          objMap['percentage'] = int.parse(objMap['percentage'] as String);
          changed = true;
        } catch (e) {
          // Parse edilemezse olduğu gibi bırak
          print('      ⚠️ Could not parse percentage: $e');
        }
      } else if (objMap['percentage'] is! int && objMap['percentage'] is num) {
        // num ise int'e çevir
        print('      🔄 Converting $key.percentage from num to int: ${objMap['percentage']}');
        objMap['percentage'] = (objMap['percentage'] as num).toInt();
        changed = true;
      }
    }
    
    print('      After: $objMap');
    if (changed) {
      json[key] = objMap;
    }
  }
}

abstract class IFastSaleRepository {
  Future<BaseResponse<List<ListProductsModel>>?> getListProducts(
      String? direction, List<String>? listIds, int page, int perPage, String search, String sort, {Map<String, dynamic>? filterMap});
  Future<BaseResponse<List<ListCustomersModel>>?> getListCustomers(
      int page, int perPage, String search, {Map<String, dynamic>? filters});
  Future<BaseResponse<ListProductsModel>?> createProduct(Map<String, dynamic> data);
  Future<dynamic> createProductWithParams({
    required String name,
    required String barcode,
    required double retailSellingPrice,
    required String retailCurrency,
    required String taxRate,
    required String unitCode,
    required String type,
    required int quantity,
    required List<int> categoryIds,
  });
  Future<BaseResponse<List<ListCashBoxesModel>>?> getListCashBoxes();
  Future<BaseResponse<dynamic>?> getCashBoxDetail(int cashBoxId);
  Future<BaseResponse<List<ListActiveEodModel>>?> getListActiveEod();
  Future<BaseResponse<ListActiveEodModel>?> getEodSessionDetail(int eodSessionId);
  Future<bool> openEod(int cashBoxId, String sessionDate, double openingBalance, String notesOpening);
  Future<BaseResponse<CloseEodSessionModel>?> getCloseEodSession(int eodSessionId, String notesClosing, double actualClosingBalance);
  Future<BaseResponse<CloseEodSessionModel>?> reconcileEodSession(int eodSessionId);
  Future<BaseResponse<BarcodeProcessModel>?> processBarcode(String barcode, String mode, {int? productId});
  Future<BaseResponse<dynamic>?> createCustomer(Map<String, dynamic> data);
  Future<BaseResponse<ListProductsModel>?> getProductDetail(int productId);
  Future<BaseResponse<dynamic>?> getCustomerDetail(int customerId);
  Future<BaseResponse<List<dynamic>>?> getCustomerTransactions(int customerId, {int page = 1, int perPage = 20, String? search});
  Future<BaseResponse<List<dynamic>>?> getListFinancialTransactions({int? customerId, String? direction, int page = 1, int perPage = 20, Map<String, dynamic>? filters});
  Future<BaseResponse<dynamic>?> getFinancialTransactionDetail(int transactionId);
  Future<BaseResponse<dynamic>?> getCustomerSummary(int customerId);
  Future<BaseResponse<dynamic>?> deleteCustomer(int customerId);
  Future<BaseResponse<dynamic>?> updateCustomer(int customerId, Map<String, dynamic> data);
  Future<BaseResponse<ListProductsModel>?> updateProduct(int productId, Map<String, dynamic> data);
  Future<BaseResponse<dynamic>?> deleteProduct(int productId);
  Future<BaseResponse<dynamic>?> createRetailSale(Map<String, dynamic> data);
  Future<BaseResponse<dynamic>?> createFinancialTransaction(Map<String, dynamic> data);
}

class FastSaleRepository extends IFastSaleRepository {
  @override
  Future<BaseResponse<List<ListProductsModel>>?> getListProducts(
      String? direction, List<String>? filters, int page, int perPage, String search, String sort, {Map<String, dynamic>? filterMap}) async {
    try {
      // Per_page maksimum 100 ile sınırlandır (API limiti)
      final int limitedPerPage = perPage > 100 ? 100 : perPage;
      
      final Map<String, dynamic> queryParams = {
        'page': page,
        'per_page': limitedPerPage,
        if (search.isNotEmpty) 'search': search,
      };

      // Filtreleri ekle
      if (filterMap != null) {
        if (filterMap['is_active'] != null) {
          queryParams['filters[is_active]'] = filterMap['is_active'];
        }
        if (filterMap['tracking_type'] != null) {
          queryParams['filters[tracking_type]'] = filterMap['tracking_type'];
        }
        if (filterMap['is_weighted'] != null) {
          queryParams['filters[is_weighted]'] = filterMap['is_weighted'];
        }
        if (filterMap['unit_id'] != null) {
          queryParams['filters[unit_id]'] = filterMap['unit_id'];
        }
        if (filterMap['category_id'] != null) {
          queryParams['filters[category_id]'] = filterMap['category_id'];
        }
        if (filterMap['created_at_from'] != null) {
          queryParams['filters[created_at_from]'] = filterMap['created_at_from'];
        }
        if (filterMap['created_at_to'] != null) {
          queryParams['filters[created_at_to]'] = filterMap['created_at_to'];
        }
      }
      
      final result = await RestApiService.instance.dio.get(
        '/company/products',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      // Handle non-JSON (e.g., HTML) responses gracefully
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<ListProductsModel>>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML). Lütfen API yanıtını kontrol edin.',
            success: false,
          );
        }
      }

      Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      // Meta objesini düzelt (availableFilters içindeki options'lardaki value alanlarını)
      jsonMap = _fixMetaTypeCasts(jsonMap);
      
      // DEBUG: BaseResponse parsing öncesi
      print('📦 BaseResponse parsing - jsonMap keys: ${jsonMap.keys.toList()}');
      print('   data type: ${jsonMap['data']?.runtimeType}');
      print('   message type: ${jsonMap['message']?.runtimeType}, value: ${jsonMap['message']}');
      print('   success type: ${jsonMap['success']?.runtimeType}, value: ${jsonMap['success']}');
      print('   meta type: ${jsonMap['meta']?.runtimeType}');
      if (jsonMap['meta'] != null && jsonMap['meta'] is Map) {
        print('   meta keys: ${(jsonMap['meta'] as Map).keys.toList()}');
      }
      print('   user type: ${jsonMap['user']?.runtimeType}');
      
      try {
        return BaseResponse<List<ListProductsModel>>.fromJson(
          jsonMap,
          (json) {
            print('📋 fromJsonT called with json type: ${json.runtimeType}');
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
            print('📋 Parsing ${list.length} products...');
            return list.map((e) {
              try {
                Map<String, dynamic> itemMap = e is String 
                    ? jsonDecode(e) as Map<String, dynamic> 
                    : e as Map<String, dynamic>;
                
                // Type cast hatalarını önlemek için esnek parsing
                itemMap = _fixTypeCasts(itemMap);
                
                final product = ListProductsModel.fromJson(itemMap);
                return product;
              } catch (error, stackTrace) {
                print('❌ ERROR parsing product:');
                print('   Error: $error');
                print('   Error type: ${error.runtimeType}');
                print('   Stack trace: $stackTrace');
                print('   Product data: $e');
                rethrow;
              }
            }).toList();
          },
        );
      } catch (error, stackTrace) {
        print('❌ ERROR in BaseResponse.fromJson:');
        print('   Error: $error');
        print('   Error type: ${error.runtimeType}');
        print('   Stack trace: $stackTrace');
        print('   jsonMap keys: ${jsonMap.keys.toList()}');
        rethrow;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<BaseResponse<ListProductsModel>?> createProduct(Map<String, dynamic> data) async {
    try {
      final result = await RestApiService.instance.dio.post(
        '/company/products',
        data: data,
        options: Options(headers: {'Accept': 'application/json'}),
      );
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<ListProductsModel>.fromJson(
        jsonMap,
        (json) => ListProductsModel.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<dynamic> createProductWithParams({
    required String name,
    required String barcode,
    required double retailSellingPrice,
    required String retailCurrency,
    required String taxRate,
    required String unitCode,
    required String type,
    required int quantity,
    required List<int> categoryIds,
  }) async {
    try {
      final payload = <String, dynamic>{
        'name': name,
        'sku': '',
        'barcode': barcode,
        'is_weighted': false,
        'type': type, // tracked | untracked
        'is_active': true,
        'account_buying_price': 0,
        'account_selling_price': 0,
        'account_tax_rate': taxRate,
        'account_currency': retailCurrency,
        'retail_buying_price': retailSellingPrice,
        'retail_selling_price': retailSellingPrice,
        'retail_tax_rate': taxRate,
        'retail_currency': retailCurrency, // TRY | USD | EUR | GBP
        'unit_code': unitCode, // e.g. C62
        'description': null,
        'gtip_code': null,
        'shelf_number': null,
        'origin': null,
        'critical_stock_level': 0,
        'quantity': quantity.toString(),
        'category_ids': [1, 3],
        'variations': <dynamic>[],
      };
      final result = await RestApiService.instance.dio.post(
        '/company/products',
        data: payload,
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
          },
          followRedirects: false,
          validateStatus: (status) => status != null && status < 400,
        ),
      );
      return result.data;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<BaseResponse<List<ListCustomersModel>>?> getListCustomers(
      int page, int perPage, String search, {Map<String, dynamic>? filters}) async {
    try {
      // Per_page maksimum 100 ile sınırlandır (API limiti)
      final int limitedPerPage = perPage > 100 ? 100 : perPage;
      
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': limitedPerPage,
        if (search.isNotEmpty) 'search': search,
      };

      // Filtre parametrelerini ekle
      if (filters != null && filters.isNotEmpty) {
        if (filters['type'] != null) {
          queryParams['filters[type]'] = filters['type'];
        }
        if (filters['customer_legal_type'] != null) {
          queryParams['filters[customer_legal_type]'] = filters['customer_legal_type'];
        }
        if (filters['groups'] != null && filters['groups'] is List) {
          final groups = filters['groups'] as List;
          for (int i = 0; i < groups.length; i++) {
            queryParams['filters[groups][$i]'] = groups[i];
          }
        }
        if (filters['branch_id'] != null) {
          queryParams['filters[branch_id]'] = filters['branch_id'];
        }
        if (filters['is_active'] != null) {
          queryParams['filters[is_active]'] = filters['is_active'];
        }
      }
      
      final result = await RestApiService.instance.dio.get(
        '/company/customers',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );

      // Handle non-JSON (e.g., HTML) responses gracefully
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<ListCustomersModel>>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML). Lütfen API yanıtını kontrol edin.',
            success: false,
          );
        }
      }

      Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      // Meta objesini düzelt (availableFilters içindeki options'lardaki value alanlarını)
      jsonMap = _fixMetaTypeCasts(jsonMap);

      try {
        return BaseResponse<List<ListCustomersModel>>.fromJson(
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
            return list.map((e) {
              try {
                Map<String, dynamic> itemMap = e is String 
                    ? jsonDecode(e) as Map<String, dynamic> 
                    : e as Map<String, dynamic>;
                
                return ListCustomersModel.fromJson(itemMap);
              } catch (error, stackTrace) {
                print('❌ ERROR parsing customer:');
                print('   Error: $error');
                print('   Error type: ${error.runtimeType}');
                print('   Stack trace: $stackTrace');
                print('   Customer data: $e');
                rethrow;
              }
            }).toList();
          },
        );
      } catch (error, stackTrace) {
        print('❌ ERROR in BaseResponse.fromJson for customers:');
        print('   Error: $error');
        print('   Error type: ${error.runtimeType}');
        print('   Stack trace: $stackTrace');
        rethrow;
      }
    } catch (e) {
      print('❌ ERROR in getListCustomers: $e');
      return null;
    }
  }

  @override
  Future<BaseResponse<List<ListCashBoxesModel>>?> getListCashBoxes() async {
    final result = await RestApiService.instance.dio.get('/company/cash-boxes');
    try {
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<List<ListCashBoxesModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;
          // Some endpoints may wrap list data inside an object like { data: [...] }
          if (raw is Map<String, dynamic>) {
            if (raw['data'] is List) {
              listDynamic = raw['data'];
            } else if (raw['items'] is List) {
              listDynamic = raw['items'];
            } else {
              // Fallback: take the first list value if present
              final firstList = raw.values.firstWhere(
                (v) => v is List,
                orElse: () => <dynamic>[],
              );
              listDynamic = firstList;
            }
          }
          final List<dynamic> list = (listDynamic as List?) ?? <dynamic>[];
          return list
              .map((e) => ListCashBoxesModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getCashBoxDetail(int cashBoxId) async {
    try {
      if (kDebugMode) {
        print('📤 Cash Box Detail API Request:');
        print('   URL: /company/cash-boxes/$cashBoxId');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/cash-boxes/$cashBoxId',
      );

      if (kDebugMode) {
        print('📥 Cash Box Detail API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<dynamic>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Kasa detayı alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Kasa detayı getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<List<ListActiveEodModel>>?> getListActiveEod() async {
    final result = await RestApiService.instance.dio.get('/company/eod-sessions/active');
    try {
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<List<ListActiveEodModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;
          if (raw is Map<String, dynamic>) {
            if (raw['data'] is List) {
              listDynamic = raw['data'];
            }
          }
          final List<dynamic> list = (listDynamic as List?) ?? <dynamic>[];
          return list
              .map((e) => ListActiveEodModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<bool> openEod(int cashBoxId, String sessionDate, double openingBalance, String notesOpening) async {
    try {
      print('📤 Opening EOD session for cash box: $cashBoxId');
      print('   Date: $sessionDate');
      print('   Opening balance: $openingBalance');
      print('   Notes opening: ${notesOpening.isEmpty ? "null" : notesOpening}');
      
      Response? result;
      try {
        // Retry mekanizmasını devre dışı bırakmak için extra'ya retryCount ekle
        result = await RestApiService.instance.dio.post(
          '/company/eod-sessions',
          data: {
            'cash_box_id': cashBoxId,
            'session_date': sessionDate,
            'opening_balance': openingBalance,
            if (notesOpening.isNotEmpty) 'notes_opening': notesOpening,
          },
          options: Options(
            validateStatus: (status) {
              // Tüm status kodlarını kabul et (retry mekanizmasını atlatmak için)
              return status != null && status < 600;
            },
            extra: {
              'retryCount': 999, // Retry mekanizmasını devre dışı bırak
              'skipRetry': true, // Retry mekanizmasını atla
            },
            receiveTimeout: const Duration(seconds: 30), // Timeout süresini azalt
            sendTimeout: const Duration(seconds: 30),
          ),
        );
        
        print('✅ OpenEod response received');
        print('   Status code: ${result.statusCode}');
        print('   Response data: ${result.data}');
        print('   Response data type: ${result.data.runtimeType}');
      } on DioException catch (dioError) {
        print('❌ DioException in openEod:');
        print('   Error type: ${dioError.type}');
        print('   Message: ${dioError.message}');
        print('   Response: ${dioError.response?.data}');
        print('   Status code: ${dioError.response?.statusCode}');
        print('   Request path: ${dioError.requestOptions.path}');
        print('   Request data: ${dioError.requestOptions.data}');
        
        // Eğer response varsa (400, 422 gibi validation hataları), işlemi devam ettir
        if (dioError.response != null) {
          print('⚠️ Response var ama exception fırlatıldı, response u kullan');
          result = dioError.response;
        } else {
          // Response yoksa (timeout, connection error) - retry mekanizması çalışıyor olabilir
          print('❌ No response from server - timeout or connection error');
          
          // Eğer retry mekanizması çok fazla çalıştıysa, işlemi durdur
          final retryCount = dioError.requestOptions.extra['retryCount'] ?? 0;
          if (retryCount >= 3) {
            print('❌ Too many retries, giving up');
            return false;
          }
          
          return false;
        }
      } catch (e, stackTrace) {
        print('❌ Unexpected error in openEod: $e');
        print('   Error type: ${e.runtimeType}');
        print('   Stack trace: $stackTrace');
        return false;
      }
      
      if (result == null) {
        print('❌ Result is null');
        return false;
      }
      
      // 500 hatası kontrolü - HTML response geliyorsa
      if (result.statusCode == 500) {
        print('❌ Server Error (500)');
        final responseData = result.data;
        if (responseData is String && responseData.contains('Sunucu Hatası')) {
          print('   Server returned HTML error page');
          print('   This usually means:');
          print('   - A session already exists for this date');
          print('   - Database constraint violation');
          print('   - Server-side validation error');
        }
        return false;
      }
      
      // 400-499 arası hatalar (validation errors)
      if (result.statusCode != null && result.statusCode! >= 400 && result.statusCode! < 500) {
        print('❌ Client Error (${result.statusCode})');
        final responseData = result.data;
        
        // Eğer JSON response varsa, mesajı çıkar
        if (responseData is Map) {
          final message = responseData['message'] ?? responseData['error'] ?? 'Validation error';
          print('   Error message: $message');
        } else if (responseData is String) {
          print('   Error response: $responseData');
        }
        
        return false;
      }
      
      // API dokümantasyonuna göre:
      // - 200: true döner
      // - 201: success: true, message, data, user döner (BaseResponse formatında)
      if (result.statusCode == 200 || result.statusCode == 201) {
        final responseData = result.data;
        print('   Response data value: $responseData');
        print('   Response data type: ${responseData.runtimeType}');
        
        // 200 durumu: Boolean true veya string "true" dönebilir
        if (result.statusCode == 200) {
          if (responseData == true || responseData == 'true' || responseData == null) {
            print('✅ EOD session opened successfully (200 - boolean/string true)');
            return true;
          }
        }
        
        // 201 durumu: BaseResponse formatında JSON döner
        if (result.statusCode == 201) {
          try {
            final Map<String, dynamic> jsonMap =
                responseData is String ? jsonDecode(responseData) as Map<String, dynamic> : responseData as Map<String, dynamic>;
            
            // BaseResponse formatını parse et
            final success = jsonMap['success'] as bool?;
            final message = jsonMap['message'] as String?;
            
            if (success == true) {
              print('✅ EOD session opened successfully (201 - BaseResponse)');
              print('   Message: $message');
              
              // Data field'ı varsa parse et (opsiyonel)
              if (jsonMap['data'] != null) {
                try {
                  final dataMap = jsonMap['data'] is Map<String, dynamic> 
                      ? jsonMap['data'] as Map<String, dynamic>
                      : jsonDecode(jsonMap['data'] as String) as Map<String, dynamic>;
                  
                  // ListActiveEodModel formatında parse edilebilir ama şimdilik sadece log
                  print('   Session ID: ${dataMap['id'] ?? 'N/A'}');
                } catch (e) {
                  print('⚠️ Data parse edilemedi ama işlem başarılı: $e');
                }
              }
              
              return true;
            } else {
              print('❌ EOD session open failed: $message');
              return false;
            }
          } catch (parseError) {
            print('❌ Response parse hatası: $parseError');
            print('   Response data: $responseData');
            // Parse hatası olsa bile status code 201 ise başarılı say
            return true;
          }
        }
        
        // Eğer response bir JSON objesi ise (genel durum)
        if (responseData is Map) {
          final success = responseData['success'];
          if (success == true) {
            print('✅ EOD session opened successfully (from JSON Map)');
            return true;
          } else {
            print('❌ EOD session open failed: ${responseData['message'] ?? 'Unknown error'}');
            return false;
          }
        }
        
        print('⚠️ Unexpected response format: $responseData');
        // Yine de status code başarılıysa true döndür
        return true;
      }
      
      print('❌ OpenEod failed with status code: ${result.statusCode}');
      if (result.data != null) {
        print('   Response error data: ${result.data}');
      }
      return false;
    } catch (e, stackTrace) {
      print('❌ ERROR in openEod: $e');
      print('   Error type: ${e.runtimeType}');
      print('   Stack trace: $stackTrace');
      return false;
    }
  }

  @override
  Future<BaseResponse<BarcodeProcessModel>?> processBarcode(String barcode, String mode, {int? productId}) async {
    print('[LOG] ============================================');
    print('[LOG] 🌐 API: BARKOD PROCESS BAŞLATIYOR');
    print('[LOG] ============================================');
    print('[LOG] 📋 Request Detayları:');
    print('[LOG]    Barkod: "$barcode"');
    print('[LOG]    Mode: $mode');
    print('[LOG]    Product ID: ${productId ?? "null"}');
    print('[LOG]    Endpoint: /utils/barcode/process');
    print('[LOG]    Method: POST');
    print('[LOG]    Timestamp: ${DateTime.now().toIso8601String()}');
    
    try {
      Response? result;
      try {
        print('[LOG] 🔄 HTTP Request gönderiliyor...');
        
        // 500 hataları için retry mekanizmasını devre dışı bırak
        result = await RestApiService.instance.dio.post(
          '/utils/barcode/process',
          data: {
            'barcode': barcode,
            'mode': mode,
            if (productId != null) 'product_id': productId,
          },
          options: Options(
            validateStatus: (status) {
              // Tüm status kodlarını kabul et (500 dahil - response'u görmek için)
              return status != null && status < 600;
            },
            extra: {
              'retryCount': 999, // Retry mekanizmasını devre dışı bırak
              'skipRetry': true, // Retry mekanizmasını atla
            },
            receiveTimeout: const Duration(seconds: 30),
            sendTimeout: const Duration(seconds: 30),
          ),
        );

        print('[LOG] ✅ HTTP Response alındı');
        print('[LOG]    Status Code: ${result.statusCode}');
        print('[LOG]    Response Headers: ${result.headers}');
        print('[LOG]    Response Data Type: ${result.data.runtimeType}');
        print('[LOG]    Response Data: ${result.data}');
      } on DioException catch (dioError) {
        print('[LOG] ============================================');
        print('[LOG] ❌ DioException OLUŞTU');
        print('[LOG] ============================================');
        print('[LOG] ❌ Hata Türü: ${dioError.type}');
        print('[LOG] ❌ Hata Mesajı: ${dioError.message}');
        print('[LOG] ❌ Request Path: ${dioError.requestOptions.path}');
        print('[LOG] ❌ Request Data: ${dioError.requestOptions.data}');
        print('[LOG] ❌ Request Headers: ${dioError.requestOptions.headers}');
        print('[LOG] ❌ Response Status Code: ${dioError.response?.statusCode ?? "null"}');
        print('[LOG] ❌ Response Data: ${dioError.response?.data ?? "null"}');
        print('[LOG] ❌ Response Headers: ${dioError.response?.headers ?? "null"}');
        print('[LOG] ❌ Error: ${dioError.error}');
        print('[LOG] ❌ Stack Trace:');
        print('[LOG] ${dioError.stackTrace}');
        print('[LOG] ============================================');
        
        // Eğer response varsa (400, 422, 500 gibi), response'u kullan
        if (dioError.response != null) {
          print('[LOG] ⚠️ Response mevcut, response kullanılıyor');
          result = dioError.response;
        } else {
          print('[LOG] ❌ Response yok, null döndürülüyor');
          return null;
        }
      }

      if (result == null) {
        print('[LOG] ❌ Result null, null döndürülüyor');
        return null;
      }

      print('[LOG] 📊 Response Analizi:');
      print('[LOG]    Status Code: ${result.statusCode}');

      // 500 hatası kontrolü
      if (result.statusCode == 500) {
        print('[LOG] ============================================');
        print('[LOG] ❌ SERVER ERROR (500)');
        print('[LOG] ============================================');
        print('[LOG] ❌ Status Code: 500');
        final responseData = result.data;
        print('[LOG] ❌ Response Data Type: ${responseData.runtimeType}');
        print('[LOG] ❌ Response Data: $responseData');
        
        if (responseData is Map) {
          // API response'u BaseResponse formatında geliyor
          final Map<String, dynamic> jsonMap = responseData as Map<String, dynamic>;
          print('[LOG] 🔄 JSON Mape çevriliyor...');
          print('[LOG]    JSON Map Keys: ${jsonMap.keys}');
          print('[LOG]    Success: ${jsonMap['success']}');
          print('[LOG]    Message: ${jsonMap['message']}');
          print('[LOG]    Data: ${jsonMap['data']}');
          
          // data null olabilir, bu durumda null döndür
          try {
            print('[LOG] 🔄 BaseResponse parse ediliyor...');
            final parsedResponse = BaseResponse<BarcodeProcessModel>.fromJson(
              jsonMap,
              (json) {
                // BaseResponse'ın _$nullableGenericFromJson fonksiyonu null kontrolü yapıyor
                // Bu yüzden burada null olsa bile parse etmeye çalışalım
                if (json == null) {
                  throw Exception('Data is null');
                }
                final dynamic raw = json is String ? jsonDecode(json) : json;
                if (raw is Map<String, dynamic>) {
                  return BarcodeProcessModel.fromJson(raw);
                }
                throw Exception('Invalid data format');
              },
            );
            print('[LOG] ✅ BaseResponse parse edildi');
            print('[LOG]    Parsed Success: ${parsedResponse.success}');
            print('[LOG]    Parsed Message: ${parsedResponse.message}');
            print('[LOG]    Parsed Data: ${parsedResponse.data}');
            return parsedResponse;
          } catch (e, stackTrace) {
            print('[LOG] ❌ BaseResponse parse hatası:');
            print('[LOG]    Hata: $e');
            print('[LOG]    Hata Türü: ${e.runtimeType}');
            print('[LOG]    Stack Trace:');
            print('[LOG] $stackTrace');
            // BaseResponse oluştur ama data null olsun
            final errorResponse = BaseResponse<BarcodeProcessModel>(
              success: jsonMap['success'] as bool? ?? false,
              message: jsonMap['message'] ?? 'Server error',
              data: null,
            );
            print('[LOG] ⚠️ Hata response oluşturuldu');
            print('[LOG]    Error Response Success: ${errorResponse.success}');
            print('[LOG]    Error Response Message: ${errorResponse.message}');
            return errorResponse;
          }
        }
        print('[LOG] ❌ Response Data Map değil, null döndürülüyor');
        return null;
      }

      // 400-499 arası hatalar (validation errors)
      if (result.statusCode != null && result.statusCode! >= 400 && result.statusCode! < 500) {
        print('[LOG] ============================================');
        print('[LOG] ❌ CLIENT ERROR (${result.statusCode})');
        print('[LOG] ============================================');
        print('[LOG] ❌ Status Code: ${result.statusCode}');
        final responseData = result.data;
        print('[LOG] ❌ Response Data Type: ${responseData.runtimeType}');
        print('[LOG] ❌ Response Data: $responseData');
        
        if (responseData is Map) {
          final Map<String, dynamic> jsonMap = responseData as Map<String, dynamic>;
          print('[LOG] 🔄 JSON Mape çevriliyor...');
          print('[LOG]    JSON Map Keys: ${jsonMap.keys}');
          print('[LOG]    Success: ${jsonMap['success']}');
          print('[LOG]    Message: ${jsonMap['message']}');
          print('[LOG]    Data: ${jsonMap['data']}');
          
          try {
            print('[LOG] 🔄 BaseResponse parse ediliyor...');
            final parsedResponse = BaseResponse<BarcodeProcessModel>.fromJson(
              jsonMap,
              (json) {
                if (json == null) {
                  throw Exception('Data is null');
                }
                final dynamic raw = json is String ? jsonDecode(json) : json;
                if (raw is Map<String, dynamic>) {
                  return BarcodeProcessModel.fromJson(raw);
                }
                throw Exception('Invalid data format');
              },
            );
            print('[LOG] ✅ BaseResponse parse edildi');
            print('[LOG]    Parsed Success: ${parsedResponse.success}');
            print('[LOG]    Parsed Message: ${parsedResponse.message}');
            return parsedResponse;
          } catch (e, stackTrace) {
            print('[LOG] ❌ BaseResponse parse hatası:');
            print('[LOG]    Hata: $e');
            print('[LOG]    Hata Türü: ${e.runtimeType}');
            print('[LOG]    Stack Trace:');
            print('[LOG] $stackTrace');
            // BaseResponse oluştur ama data null olsun
            final errorResponse = BaseResponse<BarcodeProcessModel>(
              success: jsonMap['success'] as bool? ?? false,
              message: jsonMap['message'] ?? 'Client error',
              data: null,
            );
            print('[LOG] ⚠️ Hata response oluşturuldu');
            return errorResponse;
          }
        }
        print('[LOG] ❌ Response Data Map değil, null döndürülüyor');
        return null;
      }

      // Başarılı response
      print('[LOG] ============================================');
      print('[LOG] ✅ BAŞARILI RESPONSE (${result.statusCode})');
      print('[LOG] ============================================');
      final dynamic body = result.data;
      print('[LOG] 📦 Response Body Type: ${body.runtimeType}');
      print('[LOG] 📦 Response Body: $body');
      
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      print('[LOG] 🔄 JSON Map oluşturuldu');
      print('[LOG]    JSON Map Keys: ${jsonMap.keys}');
      print('[LOG]    Success: ${jsonMap['success']}');
      print('[LOG]    Message: ${jsonMap['message']}');
      print('[LOG]    Data: ${jsonMap['data']}');

      print('[LOG] 🔄 BaseResponse parse ediliyor...');
      
      // Data'yı düzelt - tip uyumsuzluklarını çöz
      if (jsonMap['data'] != null && jsonMap['data'] is Map) {
        final dataMap = Map<String, dynamic>.from(jsonMap['data'] as Map);
        if (dataMap['product'] != null && dataMap['product'] is Map) {
          final productMap = Map<String, dynamic>.from(dataMap['product'] as Map);
          
          // retail_selling_price: String ise double'a çevir
          if (productMap['retail_selling_price'] != null) {
            final priceValue = productMap['retail_selling_price'];
            if (priceValue is String) {
              print('[LOG]    🔧 retail_selling_price String\'den double\'a çevriliyor: $priceValue');
              double? doublePrice;
              
              // Önce direkt parse etmeyi dene
              doublePrice = double.tryParse(priceValue);
              
              // Başarısız olursa, noktaları kaldır (binlik ayracı olabilir)
              if (doublePrice == null) {
                final withoutDots = priceValue.replaceAll('.', '');
                doublePrice = double.tryParse(withoutDots);
              }
              
              // Hala başarısız olursa, virgülü noktaya çevir (Türkçe format)
              if (doublePrice == null) {
                final withComma = priceValue.replaceAll(',', '.');
                doublePrice = double.tryParse(withComma);
              }
              
              // Hala başarısız olursa, hem noktaları kaldır hem virgülü noktaya çevir
              if (doublePrice == null) {
                final cleaned = priceValue.replaceAll('.', '').replaceAll(',', '.');
                doublePrice = double.tryParse(cleaned);
              }
              
              productMap['retail_selling_price'] = doublePrice ?? 0.0;
              print('[LOG]    ✅ retail_selling_price çevrildi: ${productMap['retail_selling_price']}');
            } else if (priceValue is num) {
              // Zaten num ise, double'a çevir
              productMap['retail_selling_price'] = priceValue.toDouble();
            }
          }
          
          // retail_tax_rate_value: int ise String'e çevir
          if (productMap['retail_tax_rate_value'] != null) {
            final taxRateValue = productMap['retail_tax_rate_value'];
            if (taxRateValue is int) {
              print('[LOG]    🔧 retail_tax_rate_value int\'den String\'e çevriliyor: $taxRateValue');
              productMap['retail_tax_rate_value'] = taxRateValue.toString();
              print('[LOG]    ✅ retail_tax_rate_value çevrildi: ${productMap['retail_tax_rate_value']}');
            } else if (taxRateValue is num) {
              productMap['retail_tax_rate_value'] = taxRateValue.toString();
            }
          }
          
          // stock_quantity: int ise double'a çevir
          if (productMap['stock_quantity'] != null) {
            final stockQty = productMap['stock_quantity'];
            if (stockQty is int) {
              print('[LOG]    🔧 stock_quantity int\'den double\'a çevriliyor: $stockQty');
              productMap['stock_quantity'] = stockQty.toDouble();
              print('[LOG]    ✅ stock_quantity çevrildi: ${productMap['stock_quantity']}');
            } else if (stockQty is num) {
              productMap['stock_quantity'] = stockQty.toDouble();
            }
          }
          
          dataMap['product'] = productMap;
          jsonMap['data'] = dataMap;
        }
      }
      
      final parsedResponse = BaseResponse<BarcodeProcessModel>.fromJson(
        jsonMap,
        (json) {
          // data null ise throw et, BaseResponse bunu handle edecek
          if (json == null) {
            throw Exception('Data is null');
          }
          final dynamic raw = json is String ? jsonDecode(json) : json;
          if (raw is Map<String, dynamic>) {
            print('[LOG]    🔄 BarcodeProcessModel parse ediliyor...');
            final model = BarcodeProcessModel.fromJson(raw);
            print('[LOG]    ✅ BarcodeProcessModel parse edildi');
            print('[LOG]       Model Status: ${model.status}');
            print('[LOG]       Model Message: ${model.message}');
            print('[LOG]       Model Product: ${model.product != null ? "var" : "null"}');
            if (model.product != null) {
              print('[LOG]       Product ID: ${model.product!.id}');
              print('[LOG]       Product Name: ${model.product!.name}');
            }
            print('[LOG]       Scanned Quantity: ${model.scannedQuantity}');
            return model;
          }
          throw Exception('Invalid data format');
        },
      );
      
      print('[LOG] ✅ BaseResponse parse edildi');
      print('[LOG]    Parsed Success: ${parsedResponse.success}');
      print('[LOG]    Parsed Message: ${parsedResponse.message}');
      print('[LOG]    Parsed Data: ${parsedResponse.data}');
      print('[LOG] ============================================');
      print('[LOG] ✅ API: BARKOD PROCESS BAŞARIYLA TAMAMLANDI');
      print('[LOG] ============================================');
      
      return parsedResponse;
    } catch (e, stackTrace) {
      print('[LOG] ============================================');
      print('[LOG] ❌ GENEL HATA: processBarcode');
      print('[LOG] ============================================');
      print('[LOG] ❌ Hata Türü: ${e.runtimeType}');
      print('[LOG] ❌ Hata Mesajı: $e');
      print('[LOG] ❌ Stack Trace:');
      print('[LOG] $stackTrace');
      print('[LOG] ============================================');
      return null;
    }
  }

  @override
  Future<BaseResponse<CloseEodSessionModel>?> getCloseEodSession(int eodSessionId, String notesClosing, double actualClosingBalance) async {
    try {
      print('📤 Closing EOD session: $eodSessionId');
      print('   Actual closing balance: $actualClosingBalance');
      print('   Notes closing: ${notesClosing.isEmpty ? "null" : notesClosing}');
      
      Response? result;
      try {
        result = await RestApiService.instance.dio.post(
          '/company/eod-sessions/$eodSessionId/close',
          data: {
            "actual_closing_balance": actualClosingBalance,
            if (notesClosing.isNotEmpty) "notes_closing": notesClosing,
          },
          options: Options(
            validateStatus: (status) {
              // Tüm status kodlarını kabul et
              return status != null && status < 600;
            },
            receiveTimeout: const Duration(seconds: 30),
            sendTimeout: const Duration(seconds: 30),
          ),
        );
        
        print('✅ CloseEod response received');
        print('   Status code: ${result.statusCode}');
        print('   Response data: ${result.data}');
        print('   Response data type: ${result.data.runtimeType}');
      } on DioException catch (dioError) {
        print('❌ DioException in getCloseEodSession:');
        print('   Error type: ${dioError.type}');
        print('   Message: ${dioError.message}');
        print('   Response: ${dioError.response?.data}');
        print('   Status code: ${dioError.response?.statusCode}');
        
        // Eğer response varsa (400, 422 gibi validation hataları), işlemi devam ettir
        if (dioError.response != null) {
          print('⚠️ Response var ama exception fırlatıldı, response u kullan');
          result = dioError.response;
        } else {
          print('❌ No response from server - timeout or connection error');
          return null;
        }
      } catch (e, stackTrace) {
        print('❌ Unexpected error in getCloseEodSession: $e');
        print('   Error type: ${e.runtimeType}');
        print('   Stack trace: $stackTrace');
        return null;
      }
      
      if (result == null) {
        print('❌ Result is null');
        return null;
      }
      
      // 500 hatası kontrolü
      if (result.statusCode == 500) {
        print('❌ Server Error (500)');
        return BaseResponse<CloseEodSessionModel>(
          data: null,
          message: 'Sunucu hatası oluştu',
          success: false,
        );
      }
      
      // 400-499 arası hatalar (validation errors)
      if (result.statusCode != null && result.statusCode! >= 400 && result.statusCode! < 500) {
        print('❌ Client Error (${result.statusCode})');
        final responseData = result.data;
        
        String errorMessage = 'Gün kapatılırken bir hata oluştu';
        if (responseData is Map) {
          errorMessage = responseData['message'] ?? responseData['error'] ?? errorMessage;
        } else if (responseData is String) {
          errorMessage = responseData;
        }
        
        return BaseResponse<CloseEodSessionModel>(
          data: null,
          message: errorMessage,
          success: false,
        );
      }
      
      // API dokümantasyonuna göre response BaseResponse<CloseEodSessionModel> formatında
      // success: true, message, data, user döner
      if (result.statusCode == 200 || result.statusCode == 201) {
        final dynamic body = result.data;
        
        try {
          final Map<String, dynamic> jsonMap =
              body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
          
          print('   Parsing BaseResponse...');
          print('   Success: ${jsonMap['success']}');
          print('   Message: ${jsonMap['message']}');
          print('   Data: ${jsonMap['data']}');
          
          // Response başarılıysa parsing'i dene
          if (jsonMap['success'] == true) {
            try {
              // BaseResponse'ı parse et
              final response = BaseResponse<CloseEodSessionModel>.fromJson(
                jsonMap,
                (json) {
                  // data field'ı null olabilir
                  if (json == null) {
                    throw Exception('Data is null');
                  }
                  
                  // data field'ı Map veya String olabilir
                  final dynamic raw = json is String ? jsonDecode(json) : json;
                  if (raw is Map<String, dynamic>) {
                    print('   Parsing CloseEodSessionModel...');
                    final model = CloseEodSessionModel.fromJson(raw);
                    print('   ✅ CloseEodSessionModel parsed successfully');
                    print('   Session ID: ${model.id}');
                    print('   Status: ${model.status}');
                    return model;
                  }
                  throw Exception('Invalid data format: ${raw.runtimeType}');
                },
              );
              
              print('✅ EOD session closed successfully');
              return response;
            } catch (parseError, stackTrace) {
              // Parsing hatası varsa ama işlem başarılıysa, sadece success döndür
              print('⚠️ WARNING: Parsing error but operation successful: $parseError');
              print('   Stack trace: $stackTrace');
              print('   Response data: ${jsonMap['data']}');
              
              // Success response döndür (data olmadan)
              return BaseResponse<CloseEodSessionModel>(
                data: null,
                message: jsonMap['message'] as String? ?? 'Gün sonu oturumu başarıyla kapatıldı.',
                success: true,
              );
            }
          } else {
            // Success false ise
            print('❌ API returned success: false');
            return BaseResponse<CloseEodSessionModel>(
              data: null,
              message: jsonMap['message'] as String? ?? 'Gün kapatılırken bir hata oluştu',
              success: false,
            );
          }
        } catch (e, stackTrace) {
          print('❌ ERROR parsing response: $e');
          print('   Stack trace: $stackTrace');
          print('   Response body: $body');
          
          // Eğer body true ise (POST API bazen sadece true döndürüyor)
          if (body == true || body == 'true') {
            print('⚠️ Response is boolean true, returning success');
            return BaseResponse<CloseEodSessionModel>(
              data: null,
              message: 'Gün sonu oturumu başarıyla kapatıldı.',
              success: true,
            );
          }
          
          return BaseResponse<CloseEodSessionModel>(
            data: null,
            message: 'Yanıt parse edilemedi: $e',
            success: false,
          );
        }
      }
      
      print('❌ Unexpected status code: ${result.statusCode}');
      return BaseResponse<CloseEodSessionModel>(
        data: null,
        message: 'Beklenmeyen yanıt kodu: ${result.statusCode}',
        success: false,
      );
    } catch (e, stackTrace) {
      print('❌ ERROR in getCloseEodSession: $e');
      print('   Error type: ${e.runtimeType}');
      print('   Stack trace: $stackTrace');
      return BaseResponse<CloseEodSessionModel>(
        data: null,
        message: 'Gün kapatılırken bir hata oluştu: $e',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<ListActiveEodModel>?> getEodSessionDetail(int eodSessionId) async {
    try {
      print('📤 Getting EOD session detail: $eodSessionId');
      
      final result = await RestApiService.instance.dio.get(
        '/company/eod-sessions/$eodSessionId',
      );
      
      print('✅ EOD session detail response received');
      print('   Status code: ${result.statusCode}');
      
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<ListActiveEodModel>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<ListActiveEodModel>.fromJson(
        jsonMap,
        (json) {
          if (json == null) {
            throw Exception('Data is null');
          }
          final dynamic raw = json is String ? jsonDecode(json) : json;
          if (raw is Map<String, dynamic>) {
            return ListActiveEodModel.fromJson(raw);
          }
          throw Exception('Invalid data format');
        },
      );
    } catch (e, stackTrace) {
      print('❌ ERROR in getEodSessionDetail: $e');
      print('   Stack trace: $stackTrace');
      return BaseResponse<ListActiveEodModel>(
        data: null,
        message: 'EOD session detayı yüklenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<CloseEodSessionModel>?> reconcileEodSession(int eodSessionId) async {
    try {
      print('📤 Reconciling EOD session: $eodSessionId');
      
      final result = await RestApiService.instance.dio.post(
        '/company/eod-sessions/$eodSessionId/reconcile',
        options: Options(
          validateStatus: (status) {
            return status != null && status < 600;
          },
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 30),
        ),
      );
      
      print('✅ Reconcile EOD response received');
      print('   Status code: ${result.statusCode}');
      
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<CloseEodSessionModel>.fromJson(
        jsonMap,
        (json) {
          if (json == null) {
            throw Exception('Data is null');
          }
          final dynamic raw = json is String ? jsonDecode(json) : json;
          if (raw is Map<String, dynamic>) {
            return CloseEodSessionModel.fromJson(raw);
          }
          throw Exception('Invalid data format');
        },
      );
    } catch (e, stackTrace) {
      print('❌ ERROR in reconcileEodSession: $e');
      print('   Stack trace: $stackTrace');
      return BaseResponse<CloseEodSessionModel>(
        data: null,
        message: 'EOD session mutabakatı yapılırken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> createCustomer(Map<String, dynamic> data) async {
    try {
      final result = await RestApiService.instance.dio.post(
        '/company/customers',
        data: data,
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
          },
          followRedirects: false,
          validateStatus: (status) => status != null && status < 400,
        ),
      );
      
      final dynamic body = result.data;
      Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in createCustomer: $e');
      return null;
    }
  }

  @override
  Future<BaseResponse<ListProductsModel>?> getProductDetail(int productId) async {
    try {
      final result = await RestApiService.instance.dio.get('/company/products/$productId');
      
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<ListProductsModel>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      // Meta objesini düzelt (eğer varsa)
      jsonMap = _fixMetaTypeCasts(jsonMap);
      
      return BaseResponse<ListProductsModel>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          Map<String, dynamic> itemMap = raw is Map<String, dynamic>
              ? raw
              : (raw is String ? jsonDecode(raw) as Map<String, dynamic> : {});
          
          // Type cast hatalarını önlemek için esnek parsing
          itemMap = _fixMetaTypeCasts(itemMap);
          
          return ListProductsModel.fromJson(itemMap);
        },
      );
    } catch (e) {
      print('❌ ERROR in getProductDetail: $e');
      return BaseResponse<ListProductsModel>(
        data: null,
        message: 'Ürün detayı yüklenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getCustomerDetail(int customerId) async {
    try {
      final result = await RestApiService.instance.dio.get('/company/customers/$customerId');
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in getCustomerDetail: $e');
      return null;
    }
  }

  @override
  Future<BaseResponse<List<dynamic>>?> getCustomerTransactions(int customerId, {int page = 1, int perPage = 20, String? search}) async {
    try {
      final result = await RestApiService.instance.dio.get(
        '/company/customers/$customerId/transactions',
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (search != null && search.isNotEmpty) 'search': search,
        },
      );
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<List<dynamic>>.fromJson(
        jsonMap,
        (json) => (json as List).map((e) => e as dynamic).toList(),
      );
    } catch (e) {
      print('❌ ERROR in getCustomerTransactions: $e');
      return null;
    }
  }

  @override
  Future<BaseResponse<List<dynamic>>?> getListFinancialTransactions({int? customerId, String? direction, int page = 1, int perPage = 20, Map<String, dynamic>? filters}) async {
    try {
      final int limitedPerPage = perPage > 100 ? 100 : perPage;
      
      final Map<String, dynamic> queryParams = {
        'page': page,
        'per_page': limitedPerPage,
        if (direction != null) 'direction': direction,
      };

      // Customer ID filtresi
      if (customerId != null) {
        queryParams['filters[customer_id]'] = customerId;
      }

      // Diğer filtreler
      if (filters != null && filters.isNotEmpty) {
        filters.forEach((key, value) {
          if (value != null && key != 'customer_id') {
            queryParams['filters[$key]'] = value;
          }
        });
      }
      
      final result = await RestApiService.instance.dio.get(
        '/company/financial-transactions',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      final dynamic body = result.data;
      Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      // Meta objesini düzelt (type cast hatalarını önlemek için)
      jsonMap = _fixMetaTypeCasts(jsonMap);
      
      try {
        return BaseResponse<List<dynamic>>.fromJson(
          jsonMap,
          (json) {
            if (json == null) return <dynamic>[];
            if (json is List) {
              return json.map((e) => e as dynamic).toList();
            }
            return <dynamic>[];
          },
        );
      } catch (parseError, stackTrace) {
        print('❌ ERROR parsing BaseResponse in getListFinancialTransactions:');
        print('   Error: $parseError');
        print('   Stack trace: $stackTrace');
        print('   Response data: ${jsonMap['data']}');
        
        // Meta parsing hatası varsa, Meta'yı null yap ve tekrar dene
        if (jsonMap['meta'] != null) {
          final jsonMapWithoutMeta = Map<String, dynamic>.from(jsonMap);
          jsonMapWithoutMeta['meta'] = null;
          try {
            return BaseResponse<List<dynamic>>.fromJson(
              jsonMapWithoutMeta,
              (json) {
                if (json == null) return <dynamic>[];
                if (json is List) {
                  return json.map((e) => e as dynamic).toList();
                }
                return <dynamic>[];
              },
            );
          } catch (e2) {
            print('❌ ERROR even without Meta: $e2');
            // Son çare: Manuel BaseResponse oluştur
            return BaseResponse<List<dynamic>>(
              success: jsonMap['success'] as bool? ?? false,
              message: jsonMap['message'] is String 
                  ? jsonMap['message'] as String 
                  : jsonMap['message']?.toString() ?? 'Finansal işlemler yüklenirken bir hata oluştu',
              data: jsonMap['data'] is List 
                  ? (jsonMap['data'] as List).map((e) => e as dynamic).toList()
                  : <dynamic>[],
            );
          }
        }
        rethrow;
      }
    } catch (e, stackTrace) {
      print('❌ ERROR in getListFinancialTransactions: $e');
      print('❌ Stack trace: $stackTrace');
      return null;
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getCustomerSummary(int customerId) async {
    try {
      final result = await RestApiService.instance.dio.get('/company/customers/$customerId/summary');
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in getCustomerSummary: $e');
      return null;
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getFinancialTransactionDetail(int transactionId) async {
    try {
      final result = await RestApiService.instance.dio.get(
        '/company/financial-transactions/$transactionId',
      );
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in getFinancialTransactionDetail: $e');
      return BaseResponse<dynamic>(
        data: null,
        message: 'Finansal işlem detayı yüklenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> deleteCustomer(int customerId) async {
    try {
      final result = await RestApiService.instance.dio.delete('/company/customers/$customerId');
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in deleteCustomer: $e');
      return BaseResponse<dynamic>(
        data: null,
        message: 'Müşteri silinirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> updateCustomer(int customerId, Map<String, dynamic> data) async {
    try {
      final result = await RestApiService.instance.dio.put(
        '/company/customers/$customerId',
        data: data,
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
          },
          followRedirects: false,
          validateStatus: (status) => status != null && status < 400,
        ),
      );
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in updateCustomer: $e');
      return BaseResponse<dynamic>(
        data: null,
        message: 'Müşteri güncellenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<ListProductsModel>?> updateProduct(int productId, Map<String, dynamic> data) async {
    try {
      final result = await RestApiService.instance.dio.put(
        '/company/products/$productId',
        data: data,
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
          },
          followRedirects: false,
          validateStatus: (status) => status != null && status < 400,
        ),
      );
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<ListProductsModel>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          Map<String, dynamic> itemMap = raw is Map<String, dynamic>
              ? raw
              : (raw is String ? jsonDecode(raw) as Map<String, dynamic> : {});
          itemMap = _fixMetaTypeCasts(itemMap);
          return ListProductsModel.fromJson(itemMap);
        },
      );
    } catch (e) {
      print('❌ ERROR in updateProduct: $e');
      return BaseResponse<ListProductsModel>(
        data: null,
        message: 'Ürün güncellenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> deleteProduct(int productId) async {
    try {
      final result = await RestApiService.instance.dio.delete('/company/products/$productId');
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in deleteProduct: $e');
      return BaseResponse<dynamic>(
        data: null,
        message: 'Ürün silinirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> createRetailSale(Map<String, dynamic> data) async {
    try {
      print('🛒 [FastSaleRepository] createRetailSale başlatılıyor...');
      print('📦 Request Data: $data');
      
      final result = await RestApiService.instance.dio.post(
        '/company/retail-sales',
        data: data,
      );
      
      print('✅ [FastSaleRepository] createRetailSale başarılı');
      print('📥 Response Status: ${result.statusCode}');
      
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      print('❌ ERROR in createRetailSale: $e');
      return BaseResponse<dynamic>(
        data: null,
        message: 'Satış oluşturulurken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> createFinancialTransaction(Map<String, dynamic> data) async {
    try {
      print('💰 [FastSaleRepository] createFinancialTransaction başlatılıyor...');
      print('📦 Request Data: $data');
      
      final result = await RestApiService.instance.dio.post(
        '/company/financial-transactions',
        data: data,
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      );
      
      print('✅ [FastSaleRepository] createFinancialTransaction başarılı');
      print('📥 Response Status: ${result.statusCode}');
      print('📥 Response Body: ${result.data}');
      
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } on DioException catch (e) {
      print('❌ ERROR in createFinancialTransaction: $e');
      if (e.response != null) {
        print('❌ Response Status: ${e.response!.statusCode}');
        print('❌ Response Data: ${e.response!.data}');
        return BaseResponse<dynamic>(
          success: false,
          message: e.response!.data['message'] ?? 'API hatası oluştu',
          data: e.response!.data,
        );
      }
      return BaseResponse<dynamic>(
        success: false,
        message: 'Finansal işlem oluşturulurken bir hata oluştu: ${e.message}',
        data: null,
      );
    } catch (e) {
      print('❌ ERROR in createFinancialTransaction: $e');
      return BaseResponse<dynamic>(
        success: false,
        message: 'Finansal işlem oluşturulurken beklenmeyen bir hata oluştu: ${e.toString()}',
        data: null,
      );
    }
  }
}
