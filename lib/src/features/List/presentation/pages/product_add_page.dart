import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/core/graphql/scheme.graphql.dart';
import 'package:synclist/src/features/List/presentation/Blocs/itemPaginationBloc/item_pagination_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

import '../../../../../gen/easy_localization_generator.dart';
import '../../data/models/product_model.dart';
import '../../domain/repositories/list_repository.dart';
import '../widgets/product_list_item.dart';
import '../../../../core/graphql/List/ItemPagination.graphql.dart';

class ProductAddPage extends StatefulWidget {
  final String listId;
  final String workspaceId;

  const ProductAddPage({
    super.key,
    required this.listId,
    required this.workspaceId,
  });

  @override
  State<ProductAddPage> createState() => _ProductAddPageState();
}

class _ProductAddPageState extends State<ProductAddPage> {
  final Map<String, int> _quantities = {};
  final Map<String, String> _selectedUnits = {};
  final Map<String, String> _customQuantities = {};
  final Map<String, String> _descriptions = {};
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final IListRepository _listRepository = ListRepository();

  String _searchQuery = '';
  List<Product> _products = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMoreData = true;
  String? _error;
  int _currentPage = 1;
  static const int _pageSize = 20;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _loadMoreProducts();
    }
  }

  Future<void> _loadProducts({bool isRefresh = false}) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _error = null;
      if (isRefresh) {
        _products.clear();
        _currentPage = 1;
        _hasMoreData = true;
      }
    });

    try {
      final result = await _listRepository.getItemPagination(
        _searchQuery.isEmpty ? null : _searchQuery,
        _currentPage,
        _pageSize,
        widget.workspaceId,
      );

      if (result?.hasException == true) {
        setState(() {
          _error = 'Ürünler yüklenirken hata oluştu';
          _isLoading = false;
        });
        return;
      }

      final itemPagination = result?.parsedData?.ItemPagination;
      final items = itemPagination?.items ?? [];
      final pagination = itemPagination?.pagination;

      final newProducts = items.map((item) => _convertApiItemToProduct(item)).toList();

      setState(() {
        if (isRefresh) {
          _products = newProducts;
        } else {
          _products.addAll(newProducts);
        }
        _hasMoreData = pagination?.page != null && pagination?.lastPage != null
            ? (pagination!.page! < pagination.lastPage!)
            : false;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Ürünler yüklenirken hata oluştu: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMoreProducts() async {
    if (_isLoadingMore || !_hasMoreData || _isLoading) return;

    setState(() {
      _isLoadingMore = true;
    });

    _currentPage++;

    try {
      final result = await _listRepository.getItemPagination(
        _searchQuery.isEmpty ? null : _searchQuery,
        _currentPage,
        _pageSize,
        widget.workspaceId,
      );

      if (result?.hasException == true) {
        _currentPage--; // Revert page increment on error
        setState(() {
          _isLoadingMore = false;
        });
        return;
      }

      final itemPagination = result?.parsedData?.ItemPagination;
      final items = itemPagination?.items ?? [];
      final pagination = itemPagination?.pagination;

      final newProducts = items.map((item) => _convertApiItemToProduct(item)).toList();

      setState(() {
        _products.addAll(newProducts);
        _hasMoreData = pagination?.page != null && pagination?.lastPage != null
            ? (pagination!.page! < pagination.lastPage!)
            : false;
        _isLoadingMore = false;
      });
    } catch (e) {
      _currentPage--; // Revert page increment on error
      setState(() {
        _isLoadingMore = false;
      });
    }
  }

  Product _convertApiItemToProduct(Query_ItemPagination_ItemPagination_items apiItem) {
    return Product(
      id: apiItem.id,
      name: apiItem.name ?? 'Unnamed Product',
      availableUnits: _getDefaultUnitsForProduct(apiItem.name ?? ''),
      imageUrl: null, // API'de imageUrl field'ı yok, null bırakıyoruz
      icon: apiItem.icon!,
    );
  }

  List<String> _getDefaultUnitsForProduct(String name) {
    // Ürün tipine göre varsayılan birimler
    final lowerName = name.toLowerCase();
    if (lowerName.contains('süt') || lowerName.contains('yağ') || lowerName.contains('su')) {
      return ['adet', 'litre'];
    } else if (lowerName.contains('un') || lowerName.contains('şeker') || lowerName.contains('tuz')) {
      return ['adet', 'gram', 'kilogram'];
    } else {
      return ['adet', 'gram', 'kilogram'];
    }
  }

  void _handleImageChanged(String productId, String? imageUrl) {
    final productIndex = _products.indexWhere((p) => p.id == productId);
    if (productIndex != -1) {
      setState(() {
        final oldProduct = _products[productIndex];
        _products[productIndex] = oldProduct.copyWith(imageUrl: imageUrl);
      });
    }
  }

  void _handleAdd(String productId) {
    setState(() {
      if (_quantities[productId] == null || _quantities[productId] == 0) {
        // If product has only one unit type, select it automatically
        final product = _products.firstWhere((p) => p.id == productId);
        if (product.availableUnits.length == 1) {
          _selectedUnits[productId] = product.availableUnits.first;
        }
      }
      _quantities[productId] = (_quantities[productId] ?? 0) + 1;
    });
  }

  void _handleRemove(String productId) {
    setState(() {
      if (_quantities[productId] != null && _quantities[productId]! > 0) {
        _quantities[productId] = _quantities[productId]! - 1;
        if (_quantities[productId] == 0) {
          _selectedUnits.remove(productId);
          _customQuantities.remove(productId);
          _descriptions.remove(productId);
        }
      }
    });
  }

  void _handleUnitSelected(String productId, String unit, String? customQuantity) {
    setState(() {
      _selectedUnits[productId] = unit;
      if (customQuantity != null) {
        _customQuantities[productId] = customQuantity;
        _quantities[productId] = 1; // Use 1 to indicate item is added
      } else {
        _customQuantities.remove(productId);
        _quantities[productId] = (_quantities[productId] ?? 0) + 1;
      }
    });
  }

  void _handleCancel(String productId) {
    setState(() {
      _quantities[productId] = 0;
      _selectedUnits.remove(productId);
      _customQuantities.remove(productId);
      _descriptions.remove(productId);
    });
  }

  void _handleDescriptionChanged(String productId, String description) {
    setState(() {
      _descriptions[productId] = description;
    });
  }

  void _handleSearch(String query) {
    if (_searchQuery == query) return;

    setState(() {
      _searchQuery = query;
      _currentPage = 1;
    });

    // Debounce search to avoid too many API calls
    Future.delayed(Duration(milliseconds: 500), () {
      if (_searchQuery == query) {
        _loadProducts(isRefresh: true);
      }
    });
  }

  void _showAddNewProductDialog() {
    final TextEditingController nameController = TextEditingController(text: _searchQuery);
    final theme = AdaptiveTheme.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.add_circle_outline,
              color: theme.theme.colorScheme.primary,
              size: 24.r,
            ),
            SizedBox(width: 8.w),
            Text(LocaleKeys.addNewProductToList.tr()),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: LocaleKeys.productName.tr(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(LocaleKeys.cancel.tr()),
          ),
          ElevatedButton(
            onPressed: () async {
              final newProductName = nameController.text.trim();
              if (newProductName.isNotEmpty) {
                setState(() {});
                final result = await _listRepository.createItem(newProductName, widget.workspaceId);
                if (result?.hasException == true) {
                  // ignore: use_build_context_synchronously
                  customToastNotification(context, LocaleKeys.productAddError.tr(), ToastificationType.error);
                } else {
                  // ignore: use_build_context_synchronously
                  context.read<ItemPaginationBloc>().add(ItemPaginationEvent.getItemPagination(
                      search: _searchQuery, page: _currentPage, size: _pageSize, workspaceId: widget.workspaceId));
                  _loadProducts(isRefresh: true);
                  // ignore: use_build_context_synchronously
                  customToastNotification(
                      context, LocaleKeys.productAddedSuccessfully.tr(), ToastificationType.success);
                  // ignore: use_build_context_synchronously
                  Navigator.pop(context);
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.theme.colorScheme.primary,
            ),
            child: Text(LocaleKeys.add.tr()),
          ),
        ],
      ),
    );
  }

  List<SelectedProduct> _getSelectedProducts() {
    final selectedProducts = <SelectedProduct>[];

    for (final product in _products) {
      final quantity = _customQuantities.containsKey(product.id)
          ? _customQuantities[product.id]!
          : _quantities[product.id]?.toString() ?? '0';

      final unit = _selectedUnits[product.id];

      if (unit != null && int.parse(quantity) > 0) {
        selectedProducts.add(
          SelectedProduct(
            id: product.id,
            title: product.name,
            quantity: quantity,
            unit: unit,
            icon: product.icon,
            imageUrl: product.imageUrl,
          ),
        );
      }
    }

    return selectedProducts;
  }

  Future<void> _saveSelectedProducts() async {
    final selectedProducts = _getSelectedProducts();

    if (selectedProducts.isEmpty) {
      // ignore: use_build_context_synchronously
      customToastNotification(context, LocaleKeys.pleaseSelectAtLeastOneProduct.tr(), ToastificationType.error);
      return; // Don't navigate back, just show toast and stay on the page
    }

    setState(() {
      _isSaving = true;
    });

    try {
      int successCount = 0;
      int totalCount = selectedProducts.length;

      for (final product in selectedProducts) {
        try {
          // Convert unit to GraphQL enum format
          final quantityType = _convertUnitToQuantityType(product.unit);
          final quantity = double.tryParse(product.quantity) ?? 1.0;

          final description = _descriptions[product.id] ?? '';
          final result = await _listRepository.addItemToList(
            widget.listId,
            product.id,
            widget.workspaceId,
            quantity,
            Enum_QuantityType.values.firstWhere((e) => e.name == quantityType),
            0.0, // unitPrice - default to 0 for now
            Input_ListItemAttachmentInput(
              image: product.imageUrl,
              description: description.isEmpty ? product.title : description,
            ),
          );

          if (result?.hasException != true) {
            successCount++;
          } else {
            if (kDebugMode) {
              print('Error adding item ${product.title}: ${result?.exception}');
            }
          }
        } catch (e) {
          if (kDebugMode) {
            print('Error adding item ${product.title}: $e');
          }
        }
      }

      setState(() {
        _isSaving = false;
      });

      if (successCount == totalCount) {
        // ignore: use_build_context_synchronously
        customToastNotification(context, LocaleKeys.productAddedSuccessfully.tr(), ToastificationType.success);
        // ignore: use_build_context_synchronously
        Navigator.pop(context, <SelectedProduct>[]); // Return empty list since items are saved to API
      } else if (successCount > 0) {
        // ignore: use_build_context_synchronously
        customToastNotification(context, LocaleKeys.productAddedSuccessfully.tr(), ToastificationType.success);
        // ignore: use_build_context_synchronously
        Navigator.pop(context, <SelectedProduct>[]);
      } else {
        // ignore: use_build_context_synchronously
        customToastNotification(context, LocaleKeys.productAddError.tr(), ToastificationType.error);
        // ignore: use_build_context_synchronously
        Navigator.pop(context, null); // Return null to indicate error
      }
    } catch (e) {
      setState(() {
        _isSaving = false;
      });

      // ignore: use_build_context_synchronously
      customToastNotification(context, '${LocaleKeys.error.tr()}: $e', ToastificationType.error);
      // ignore: use_build_context_synchronously
      Navigator.pop(context, null); // Return null to indicate error
    }
  }

  String _convertUnitToQuantityType(String unit) {
    switch (unit.toLowerCase()) {
      case 'adet':
        return 'Adet';
      case 'gram':
        return 'Gram';
      case 'kilogram':
        return 'Kilogram';
      case 'litre':
        return 'Litre';
      case 'paket':
        return 'Paket';
      default:
        return 'Adet';
    }
  }

  Widget _buildErrorWidget() {
    final theme = AdaptiveTheme.of(context);
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: theme.theme.cardColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: theme.theme.dividerColor,
          ),
        ),
        child: Column(
          children: [
            Icon(
              Icons.error_outline,
              size: 48.r,
              color: Colors.red,
            ),
            SizedBox(height: 16.h),
            Text(
              LocaleKeys.error.tr(),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              _error ?? LocaleKeys.unknownError.tr(),
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.theme.textTheme.bodySmall?.color,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            ElevatedButton.icon(
              onPressed: () => _loadProducts(isRefresh: true),
              icon: Icon(Icons.refresh),
              label: Text(LocaleKeys.tryAgain.tr()),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.theme.colorScheme.primary,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoResultsWidget() {
    final theme = AdaptiveTheme.of(context);
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: theme.theme.cardColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: theme.theme.dividerColor,
          ),
        ),
        child: Column(
          children: [
            Icon(
              Icons.search_off_outlined,
              size: 48.r,
              color: theme.theme.textTheme.bodySmall?.color,
            ),
            SizedBox(height: 16.h),
            Text(
              LocaleKeys.noProductFound.tr(),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              LocaleKeys.noProductFoundHint.tr(),
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.theme.textTheme.bodySmall?.color,
              ),
            ),
            SizedBox(height: 16.h),
            ElevatedButton.icon(
              onPressed: _showAddNewProductDialog,
              icon: Icon(Icons.add),
              label: Text('Listeye Yeni Ürün Ekle'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.theme.colorScheme.primary,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    final theme = AdaptiveTheme.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(
              color: theme.theme.colorScheme.primary,
            ),
            SizedBox(height: 16.h),
            Text(
              'Ürünler yükleniyor...',
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.theme.textTheme.bodySmall?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Scaffold(
      backgroundColor: theme.theme.colorScheme.secondary,
      appBar: AppBar(
        title: SearchBar(
          controller: _searchController,
          hintText: LocaleKeys.addProductHint.tr(),
          hintStyle: WidgetStateProperty.all(
            TextStyle(
              fontSize: 16.sp,
              // ignore: deprecated_member_use
              color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.5),
            ),
          ),
          textStyle: WidgetStateProperty.all(
            TextStyle(
              fontSize: 16.sp,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
          ),
          onChanged: _handleSearch,
          backgroundColor: WidgetStateProperty.all(
            theme.theme.brightness == Brightness.light ? const Color(0xFFF5F5F5) : const Color(0xFF2C2C2C),
          ),
          elevation: WidgetStateProperty.all(0),
          padding: WidgetStateProperty.all(
            EdgeInsets.symmetric(horizontal: 8.w),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
              side: BorderSide(
                color: theme.theme.brightness == Brightness.light ? Colors.black12 : Colors.white12,
                width: 1,
              ),
            ),
          ),
          constraints: BoxConstraints.tightFor(height: 32.h),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton.extended(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999.r),
        ),
        onPressed: _isSaving ? null : _saveSelectedProducts,
        backgroundColor: _isSaving ? Colors.grey : theme.theme.colorScheme.primary,
        icon: _isSaving
            ? SizedBox(
                width: 20.w,
                height: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Icon(Icons.check),
        label: Text(
          _isSaving ? LocaleKeys.saving.tr() : LocaleKeys.save.tr(),
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => _loadProducts(isRefresh: true),
        child: _isLoading && _products.isEmpty
            ? _buildLoadingWidget()
            : _error != null && _products.isEmpty
                ? _buildErrorWidget()
                : _products.isEmpty && !_isLoading
                    ? _buildNoResultsWidget()
                    : Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              controller: _scrollController,
                              padding: EdgeInsets.only(bottom: 200.h),
                              itemCount: _products.length + (_isLoadingMore ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == _products.length) {
                                  // Loading indicator for pagination
                                  return Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: theme.theme.colorScheme.primary,
                                      ),
                                    ),
                                  );
                                }

                                final product = _products[index];
                                return ProductListItem(
                                  product: product,
                                  quantity: _customQuantities.containsKey(product.id)
                                      ? int.tryParse(_customQuantities[product.id]!) ?? 0
                                      : _quantities[product.id] ?? 0,
                                  selectedUnit: _selectedUnits[product.id],
                                  onAdd: () => _handleAdd(product.id),
                                  onRemove: () => _handleRemove(product.id),
                                  onUnitSelected: (unit, customQuantity) =>
                                      _handleUnitSelected(product.id, unit, customQuantity),
                                  onCancel: () => _handleCancel(product.id),
                                  onImageChanged: (imageUrl) => _handleImageChanged(product.id, imageUrl),
                                  onDescriptionChanged: (description) =>
                                      _handleDescriptionChanged(product.id, description),
                                  description: _descriptions[product.id],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
