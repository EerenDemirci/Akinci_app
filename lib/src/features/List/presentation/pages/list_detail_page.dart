import 'dart:async';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:synclist/src/features/List/presentation/models/list_item_websocket_response.dart';
import 'package:synclist/src/features/List/presentation/widgets/product_detail_bottom_sheet.dart';
import 'package:synclist/src/features/List/presentation/widgets/list_options_sheet.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../../core/graphql/scheme.graphql.dart';
import '../../data/models/product_model.dart';
import '../Blocs/getListDetailsBloc/get_list_details_bloc.dart';
import '../../../../core/graphql/List/mGetListDetails.graphql.dart';
import '../../domain/repositories/list_repository.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';
import 'product_add_page.dart';
import '../../../../core/graphql/Sub/GetListItemUpdates.graphql.dart';

class ShoppingItem {
  final String id; // List item ID (listItemId)
  final String itemId; // Actual product/item ID
  final String title;
  String quantity;
  String unit;
  final String icon;
  final String? addedBy;
  final String? addedByAvatar;
  bool isCompleted;
  final double? price;
  String? imageUrl;
  Input_ListItemAttachmentInput? attachment;

  ShoppingItem({
    required this.id,
    required this.itemId,
    required this.title,
    required this.quantity,
    this.unit = 'adet',
    required this.icon,
    this.addedBy,
    this.addedByAvatar,
    this.isCompleted = false,
    this.price,
    this.imageUrl,
    this.attachment,
  });

  ShoppingItem copyWith({
    bool? isCompleted,
    String? quantity,
    String? unit,
    String? imageUrl,
    Input_ListItemAttachmentInput? attachment,
  }) {
    return ShoppingItem(
      id: id,
      itemId: itemId,
      title: title,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      icon: icon,
      addedBy: addedBy,
      addedByAvatar: addedByAvatar,
      isCompleted: isCompleted ?? this.isCompleted,
      price: price,
      imageUrl: imageUrl ?? this.imageUrl,
      attachment: attachment ?? this.attachment,
    );
  }
}

class ListDetailPage extends StatefulWidget {
  final String listId;

  const ListDetailPage({super.key, required this.listId});

  @override
  State<ListDetailPage> createState() => _ListDetailPageState();
}

class _ListDetailPageState extends State<ListDetailPage> {
  List<ShoppingItem> _items = [];
  String _listName = '';

  final TextEditingController _searchController = TextEditingController();
  bool _showPrices = false;
  String _searchQuery = '';
  bool _isSearching = false;
  bool _isCompletedExpanded = false;

  // Socket related variables
  final bool _isSocketConnected = false;
  StreamSubscription<QueryResult<Subscription_GetListItemUpdates>>? _socketSubscription;

  @override
  void initState() {
    super.initState();
    // Load list details when page initializes
    context.read<GetListDetailsBloc>().add(GetListDetailsEvent.getListDetails(widget.listId));

    // Start socket listening after a delay to ensure workspace is loaded
    _startSocketListening();
  }

  @override
  void dispose() {
    _searchController.dispose();
    // Socket subscription'ı iptal et
    _socketSubscription?.cancel();
    super.dispose();
  }

  // Handle WebSocket updates
  void _handleWebSocketUpdate(ListItemWebsocketResponse websocketData) {
    if (mounted) {
      setState(() {
        // Check if this item already exists in the list
        final existingIndex = _items.indexWhere((item) => item.id == websocketData.id);

        if (existingIndex != -1) {
          // Update existing item
          print('🔄 WebSocket: Updating existing item - ${websocketData.item.name}');
          final existingItem = _items[existingIndex];
          final updatedItem = ShoppingItem(
            id: websocketData.id,
            itemId: websocketData.item.id,
            title: websocketData.item.name,
            quantity: websocketData.quantity.toString(),
            unit: _getUnitDisplayNameFromString(websocketData.quantityType),
            icon: websocketData.attachment.image != null && websocketData.attachment.image!.isNotEmpty
                ? websocketData.attachment.image!
                : websocketData.item.icon ?? '',
            // ignore: unnecessary_null_comparison
            addedBy: websocketData.created_by != null
                ? '${websocketData.created_by.firstname} ${websocketData.created_by.lastname}'.trim()
                : null,
            addedByAvatar: websocketData.created_by.avatar,
            isCompleted: websocketData.is_purchased,
            price: websocketData.purchase_unit_price,
            attachment: Input_ListItemAttachmentInput(
              image: websocketData.attachment.image != null && websocketData.attachment.image!.isNotEmpty
                  ? websocketData.attachment.image
                  : null,
              description: websocketData.attachment.description,
            ),
          );

          // Remove old item and add updated one
          _items.removeAt(existingIndex);
          if (updatedItem.isCompleted) {
            _items.add(updatedItem);
          } else {
            _items.insert(0, updatedItem);
          }
        } else {
          // Add new item
          print('➕ WebSocket: Adding new item to list - ${websocketData.item.name}');
          final newItem = ShoppingItem(
            id: websocketData.id,
            itemId: websocketData.item.id,
            title: websocketData.item.name,
            quantity: websocketData.quantity.toString(),
            unit: _getUnitDisplayNameFromString(websocketData.quantityType),
            icon: websocketData.attachment.image != null && websocketData.attachment.image!.isNotEmpty
                ? websocketData.attachment.image!
                : websocketData.item.icon ?? '',
            // ignore: unnecessary_null_comparison
            addedBy: websocketData.created_by != null
                ? '${websocketData.created_by.firstname} ${websocketData.created_by.lastname}'.trim()
                : null,
            addedByAvatar: websocketData.created_by.avatar,
            isCompleted: websocketData.is_purchased,
            price: websocketData.purchase_unit_price,
            attachment: Input_ListItemAttachmentInput(
              image: websocketData.attachment.image != null && websocketData.attachment.image!.isNotEmpty
                  ? websocketData.attachment.image
                  : null,
              description: websocketData.attachment.description,
            ),
          );

          if (newItem.isCompleted) {
            _items.add(newItem);
          } else {
            _items.insert(0, newItem);
          }

          print('✅ WebSocket: New item added successfully. Total items: ${_items.length}');
        }
      });
    }
  }

  // Helper method to convert quantity type string to display name
  String _getUnitDisplayNameFromString(String quantityType) {
    switch (quantityType.toLowerCase()) {
      case 'adet':
        return 'adet';
      case 'gram':
        return 'gr';
      case 'kilogram':
        return 'kg';
      case 'litre':
        return 'lt';
      case 'paket':
        return 'paket';
      default:
        return 'adet';
    }
  }

  // Socket listening methods
  void _startSocketListening() {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      final sharingAreaState = context.read<SharingAreaBloc>().state;
      if (sharingAreaState.selectedAreaId == null) {
        print('⚠️ Socket: WorkspaceId not found, retrying in 2 seconds...');
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) _startSocketListening();
        });
        return;
      } else {
        final repository = ListRepository();
        final stream = repository.getListItemUpdates(widget.listId, sharingAreaState.selectedAreaId!);
        _socketSubscription = stream.listen((onData) {
          print(onData.data?['getListItemUpdates']);

          // Parse WebSocket data using the new model
          if (onData.data?['getListItemUpdates'] != null) {
            try {
              final websocketData = onData.data!['getListItemUpdates'] as Map<String, dynamic>;
              final listItemResponse = ListItemWebsocketResponse.fromJson(websocketData);
              print(listItemResponse.item.name);

              // Handle the WebSocket update
              _handleWebSocketUpdate(listItemResponse);
            } catch (e) {
              print('Error parsing WebSocket data: $e');
            }
          }
        });
      }
    });
  }

  // Convert GraphQL data to ShoppingItem
  List<ShoppingItem> _convertToShoppingItems(List<Query_MGetListDetails_mGetListDetails_items> graphqlItems) {
    return graphqlItems.map((graphqlItem) {
      // Determine if item is completed (purchased)
      final isPurchased = graphqlItem.purchased_by != null;

      // Get icon from item data or use default
      // ignore: unused_local_variable
      IconData itemIcon = Icons.shopping_cart_outlined;
      if (graphqlItem.attachment?.image != null) {
        // You can implement icon mapping logic here based on your icon system
        itemIcon = _getIconFromString(graphqlItem.attachment?.image ?? '');
      } else if (graphqlItem.item.icon != null) {
        itemIcon = _getIconFromString(graphqlItem.item.icon ?? '');
      }

      // Get creator/purchaser info
      String? addedBy;
      String? addedByAvatar;

      if (isPurchased && graphqlItem.purchased_by != null) {
        final purchaser = graphqlItem.purchased_by!;
        addedBy = '${purchaser.firstname ?? ''} ${purchaser.lastname ?? ''}'.trim();
        addedByAvatar = purchaser.avatar;
      } else if (graphqlItem.created_by != null) {
        final creator = graphqlItem.created_by!;
        addedBy = '${creator.firstname ?? ''} ${creator.lastname ?? ''}'.trim();
        addedByAvatar = creator.avatar;
      }

      // Debug: Check if item.id is null
      if (kDebugMode) {
        print('🔍 Converting GraphQL item:');
      }
      if (kDebugMode) {
        print('   📋 List item ID: ${graphqlItem.id}');
        print('   🆔 Item ID: ${graphqlItem.item.id}');
        print('   📝 Item name: ${graphqlItem.item.name}');
        print('   🖼️ Item icon: ${graphqlItem.attachment?.image ?? graphqlItem.item.icon}');
      }

      // Safety check for null itemId
      final itemId = graphqlItem.item.id;
      if (itemId.isEmpty) {
        if (kDebugMode) {
          print('⚠️ WARNING: Item ID is null or empty, using list item ID as fallback');
        }
      }

      return ShoppingItem(
        id: graphqlItem.id, // This is the listItemId
        itemId: itemId, // Use fallback if null
        title: graphqlItem.item.name,
        quantity: graphqlItem.quantityType == Enum_QuantityType.Adet ||
                graphqlItem.quantityType == Enum_QuantityType.Gram ||
                graphqlItem.quantityType == Enum_QuantityType.Paket
            ? graphqlItem.quantity?.toInt().toString() ?? '1'
            : graphqlItem.quantity?.toString() ?? '1',
        unit: _getUnitDisplayName(graphqlItem.quantityType),
        icon: graphqlItem.attachment?.image ?? graphqlItem.item.icon ?? '',
        addedBy: addedBy?.isNotEmpty == true ? addedBy : null,
        addedByAvatar: addedByAvatar,
        isCompleted: isPurchased,
        price: graphqlItem.purchase_unit_price,
        attachment: graphqlItem.attachment != null
            ? Input_ListItemAttachmentInput(
                image: graphqlItem.attachment?.image,
                description: graphqlItem.attachment?.description,
              )
            : null,
      );
    }).toList();
  }

  // Helper method to convert icon string to IconData
  IconData _getIconFromString(String iconString) {
    // Implement your icon mapping logic here
    // For now, return default icons based on common categories
    switch (iconString.toLowerCase()) {
      case 'drink':
      case 'beverage':
        return Icons.local_drink_outlined;
      case 'food':
      case 'meal':
        return Icons.restaurant_outlined;
      case 'dairy':
        return Icons.breakfast_dining_outlined;
      case 'bread':
      case 'bakery':
        return Icons.bakery_dining_outlined;
      case 'egg':
        return Icons.egg_outlined;
      case 'fish':
      case 'seafood':
        return Icons.set_meal_outlined;
      default:
        return Icons.shopping_cart_outlined;
    }
  }

  // Helper method to convert quantity type to display name
  String _getUnitDisplayName(Enum_QuantityType? quantityType) {
    if (quantityType == null) return 'adet';

    switch (quantityType) {
      case Enum_QuantityType.Adet:
        return 'adet';
      case Enum_QuantityType.Gram:
        return 'gr';
      case Enum_QuantityType.Kilogram:
        return 'kg';
      case Enum_QuantityType.Litre:
        return 'lt';
      case Enum_QuantityType.Paket:
        return 'paket';
      case Enum_QuantityType.$unknown:
        return 'adet';
    }
  }

  List<ShoppingItem> get _filteredItems {
    if (_searchQuery.isEmpty) return _items;
    return _items.where((item) => item.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
  }

  List<ShoppingItem> get _completedItems => _filteredItems.where((item) => item.isCompleted).toList();
  List<ShoppingItem> get _activeItems => _filteredItems.where((item) => !item.isCompleted).toList();

  void _updateSearchQuery(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isNotEmpty) {
        final hasCompletedMatch = _items
            .where((item) => item.isCompleted && item.title.toLowerCase().contains(query.toLowerCase()))
            .isNotEmpty;
        if (hasCompletedMatch) {
          _isCompletedExpanded = true;
        }
      }
    });
  }

  Future<void> _toggleItem(String itemId) async {
    final sharingAreaState = context.read<SharingAreaBloc>().state;
    if (sharingAreaState.selectedAreaId == null) {
      customToastNotification(context, LocaleKeys.workspaceIdNotFound.tr(), ToastificationType.error);
      return;
    }

    final itemIndex = _items.indexWhere((item) => item.id == itemId);
    if (itemIndex == -1) return;

    final item = _items[itemIndex];
    final wasCompleted = item.isCompleted;
    final workspaceId = sharingAreaState.selectedAreaId!;

    try {
      // Optimistically update UI
      setState(() {
        item.isCompleted = !item.isCompleted;
        if (item.isCompleted) {
          _items.removeAt(itemIndex);
          _items.add(item);
        } else {
          _items.removeAt(itemIndex);
          _items.insert(0, item);
        }
      });

      // Call API
      final repository = ListRepository();
      final result = wasCompleted
          ? await repository.unmarkItemAsPurchased(widget.listId, itemId, workspaceId)
          : await repository.markItemAsPurchased(widget.listId, itemId, workspaceId);

      if (result?.hasException == true) {
        // Revert optimistic update on error
        setState(() {
          final currentIndex = _items.indexWhere((item) => item.id == itemId);
          if (currentIndex != -1) {
            final revertItem = _items[currentIndex];
            revertItem.isCompleted = wasCompleted;
            _items.removeAt(currentIndex);
            if (wasCompleted) {
              _items.add(revertItem);
            } else {
              _items.insert(0, revertItem);
            }
          }
        });

        // Show error message
        if (mounted) {
          customToastNotification(
              context,
              'İşlem başarısız: ${result?.exception?.toString() ?? LocaleKeys.unknownError.tr()}',
              ToastificationType.error);
        }
      }
    } catch (e) {
      // Revert optimistic update on error
      setState(() {
        final currentIndex = _items.indexWhere((item) => item.id == itemId);
        if (currentIndex != -1) {
          final revertItem = _items[currentIndex];
          revertItem.isCompleted = wasCompleted;
          _items.removeAt(currentIndex);
          if (wasCompleted) {
            _items.add(revertItem);
          } else {
            _items.insert(0, revertItem);
          }
        }
      });

      if (mounted) {
        customToastNotification(context, 'Hata oluştu: $e', ToastificationType.error);
      }
    }
  }

  Future<void> _updateItem(String itemId, String quantity, String unit, bool isCompleted, double? price) async {
    final sharingAreaState = context.read<SharingAreaBloc>().state;
    if (sharingAreaState.selectedAreaId == null) {
      customToastNotification(context, LocaleKeys.workspaceIdNotFound.tr(), ToastificationType.error);
      return;
    }

    final itemIndex = _items.indexWhere((item) => item.id == itemId);
    if (itemIndex == -1) return;

    final oldItem = _items[itemIndex];
    final wasCompleted = oldItem.isCompleted;
    final workspaceId = sharingAreaState.selectedAreaId!;

    final newItem = ShoppingItem(
      id: oldItem.id,
      itemId: oldItem.itemId,
      title: oldItem.title,
      quantity: quantity,
      unit: unit,
      icon: oldItem.icon,
      addedBy: oldItem.addedBy,
      addedByAvatar: oldItem.addedByAvatar,
      isCompleted: isCompleted,
      price: price,
      imageUrl: oldItem.imageUrl,
    );

    try {
      // Optimistically update UI
      setState(() {
        _items[itemIndex] = newItem;
        if (isCompleted && !oldItem.isCompleted) {
          _items.removeAt(itemIndex);
          _items.add(newItem);
        } else if (!isCompleted && oldItem.isCompleted) {
          _items.removeAt(itemIndex);
          _items.insert(0, newItem);
        }
      });

      // Call API only if completion status changed
      if (isCompleted != wasCompleted) {
        final repository = ListRepository();
        final result = wasCompleted
            ? await repository.unmarkItemAsPurchased(widget.listId, itemId, workspaceId)
            : await repository.markItemAsPurchased(widget.listId, itemId, workspaceId);

        if (result?.hasException == true) {
          // Revert optimistic update on error
          setState(() {
            final currentIndex = _items.indexWhere((item) => item.id == itemId);
            if (currentIndex != -1) {
              _items[currentIndex] = oldItem;
              _items.removeAt(currentIndex);
              if (wasCompleted) {
                _items.add(oldItem);
              } else {
                _items.insert(0, oldItem);
              }
            }
          });

          if (mounted) {
            customToastNotification(
                context,
                'İşlem başarısız: ${result?.exception?.toString() ?? LocaleKeys.unknownError.tr()}',
                ToastificationType.error);
          }
        }
      }
    } catch (e) {
      // Revert optimistic update on error
      setState(() {
        final currentIndex = _items.indexWhere((item) => item.id == itemId);
        if (currentIndex != -1) {
          _items[currentIndex] = oldItem;
          _items.removeAt(currentIndex);
          if (wasCompleted) {
            _items.add(oldItem);
          } else {
            _items.insert(0, oldItem);
          }
        }
      });

      if (mounted) {
        customToastNotification(context, 'Hata oluştu: $e', ToastificationType.error);
      }
    }
  }

  void _deleteItem(String itemId) async {
    final sharingAreaState = context.read<SharingAreaBloc>().state;
    if (sharingAreaState.selectedAreaId == null) {
      customToastNotification(context, LocaleKeys.workspaceIdNotFound.tr(), ToastificationType.error);
      return;
    }

    final repository = ListRepository();
    final result = await repository.removeItemFromList(widget.listId, sharingAreaState.selectedAreaId!, itemId);
    if (result?.hasException == true) {
      customToastNotification(
          context,
          'İşlem başarısız: ${result?.exception?.toString() ?? LocaleKeys.unknownError.tr()}',
          ToastificationType.error);
    }
    setState(() {
      _items.removeWhere((item) => item.id == itemId);
    });
  }

  String _formatQuantity(ShoppingItem item) {
    return '${item.quantity} ${item.unit}';
  }

  double get _progressFromItems {
    if (_items.isEmpty) return 0.0;
    return _items.where((item) => item.isCompleted).length / _items.length;
  }

  void _toggleShowPrices(bool value) {
    setState(() {
      _showPrices = value;
    });
  }

  void _handleAddProducts() async {
    final sharingAreaState = context.read<SharingAreaBloc>().state;
    if (sharingAreaState.selectedAreaId == null) {
      customToastNotification(context, LocaleKeys.workspaceIdNotFound.tr(), ToastificationType.error);
      return;
    }

    final result = await Navigator.push<List<SelectedProduct>?>(
      context,
      MaterialPageRoute(
        builder: (context) => ProductAddPage(
          listId: widget.listId,
          workspaceId: sharingAreaState.selectedAreaId!,
        ),
      ),
    );

    // If products were added successfully (result is not null), refresh the list
    if (result != null) {
      // Refresh list details from API
      if (mounted) {
        context.read<GetListDetailsBloc>().add(
              GetListDetailsEvent.getListDetails(widget.listId),
            );
      }
    }
  }

  void _showProductDetail(ShoppingItem item) {
    final sharingAreaState = context.read<SharingAreaBloc>().state;
    if (sharingAreaState.selectedAreaId == null) {
      customToastNotification(context, LocaleKeys.workspaceIdNotFound.tr(), ToastificationType.error);
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductDetailBottomSheet(
        title: item.title,
        quantity: item.quantity,
        unit: item.unit,
        price: item.price,
        product: SelectedProduct(
          id: item.itemId,
          title: item.title,
          quantity: item.quantity,
          unit: item.unit,
          icon: item.icon,
          isCompleted: item.isCompleted,
          price: item.price,
          imageUrl: item.imageUrl,
          attachment: item.attachment,
        ),
        listId: widget.listId,
        workspaceId: sharingAreaState.selectedAreaId!,
        listItemId: item.id,
        itemId: item.itemId,
        isCompleted: item.isCompleted,
        onImageChanged: (imageUrl) {
          setState(() {
            final index = _items.indexWhere((i) => i.id == item.id);
            if (index != -1) {
              _items[index] = _items[index].copyWith(imageUrl: imageUrl);
            }
          });
        },
        onComplete: (quantity, unit, isCompleted, price) async {
          await _updateItem(item.id, quantity, unit, isCompleted, price);
        },
        onDelete: () {
          Navigator.pop(context);
          _deleteItem(item.id);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 30.w,
        leading: IconButton(
          onPressed: () {
            context.read<GetWorkspacesWithListsBloc>().add(GetWorkspacesWithListsEvent.getWorkspacesWithLists());
            context.pop();
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: _isSearching
            ? SearchBar(
                controller: _searchController,
                hintText: LocaleKeys.searchProduct.tr(),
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
                onChanged: _updateSearchQuery,
              )
            : Text(
                _listName.isNotEmpty ? _listName : '',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.theme.textTheme.displayLarge?.color,
                ),
              ),
        actions: [
          // Socket durumu göstergesi (sadece gösterge)

          IconButton(
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                  _updateSearchQuery('');
                }
              });
            },
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
          ),
          if (!_isSearching)
            IconButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => ListOptionsSheet(
                    showPrices: _showPrices,
                    onShowPrices: _toggleShowPrices,
                    onShowHistory: () {
                      // TODO: Implement show history
                    },
                    onSort: () {
                      // TODO: Implement sort
                    },
                  ),
                );
              },
              icon: Icon(
                Icons.more_horiz_outlined,
                color: theme.theme.textTheme.displayLarge?.color,
              ),
            ),
        ],
      ),
      body: BlocListener<GetListDetailsBloc, GetListDetailsState>(
        listener: (context, state) {
          state.when(
            loading: () {},
            loaded: (listDetails) {
              setState(() {
                _listName = listDetails.name;
                _items = _convertToShoppingItems(listDetails.items);
              });
            },
            error: (error) {
              customToastNotification(context, '${LocaleKeys.error.tr()}: $error', ToastificationType.error);
            },
          );
        },
        child: BlocBuilder<GetListDetailsBloc, GetListDetailsState>(
          builder: (context, state) {
            return state.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64.r,
                      // ignore: deprecated_member_use
                      color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.5),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      LocaleKeys.somethingWentWrong.tr(),
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.theme.textTheme.displayLarge?.color,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      error,
                      style: TextStyle(
                        fontSize: 14.sp,
                        // ignore: deprecated_member_use
                        color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16.h),
                    ElevatedButton(
                      onPressed: () {
                        context.read<GetListDetailsBloc>().add(
                              GetListDetailsEvent.getListDetails(widget.listId),
                            );
                      },
                      child: Text(LocaleKeys.tryAgain.tr()),
                    ),
                  ],
                ),
              ),
              loaded: (listDetails) => _buildLoadedContent(theme),
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startDocked,
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999.r),
        ),
        onPressed: _handleAddProducts,
        backgroundColor: theme.theme.colorScheme.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildLoadedContent(AdaptiveThemeManager<ThemeData> theme) {
    final filteredActiveItems = _activeItems;
    final filteredCompletedItems = _completedItems;
    final bool hasNoResults = _searchQuery.isNotEmpty && filteredActiveItems.isEmpty && filteredCompletedItems.isEmpty;
    final bool isListEmpty = _searchQuery.isEmpty && _items.isEmpty;

    if (isListEmpty) {
      return SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // İllustration with multiple layers for depth
            Stack(
              alignment: Alignment.center,
              children: [
                // Background circle with gradient
                Container(
                  width: 200.w,
                  height: 200.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        // ignore: deprecated_member_use
                        theme.theme.colorScheme.primary.withOpacity(0.1),
                        // ignore: deprecated_member_use
                        theme.theme.colorScheme.primary.withOpacity(0.05),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: theme.theme.colorScheme.primary.withOpacity(0.1),
                        blurRadius: 30,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                ),
                // Main illustration container
                Container(
                  width: 140.w,
                  height: 140.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.theme.scaffoldBackgroundColor,
                    border: Border.all(
                      // ignore: deprecated_member_use
                      color: theme.theme.colorScheme.primary.withOpacity(0.2),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: theme.theme.shadowColor.withOpacity(0.1),
                        blurRadius: 20,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Shopping cart icon
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 60.r,
                        // ignore: deprecated_member_use
                        color: theme.theme.colorScheme.primary.withOpacity(0.8),
                      ),
                      // Small floating icons around the cart
                      Positioned(
                        top: 25.h,
                        right: 25.w,
                        child: Container(
                          width: 24.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // ignore: deprecated_member_use
                            color: Colors.orange.withOpacity(0.2),
                          ),
                          child: Icon(
                            Icons.add,
                            size: 14.r,
                            color: Colors.orange,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 30.h,
                        left: 20.w,
                        child: Container(
                          width: 20.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // ignore: deprecated_member_use
                            color: Colors.green.withOpacity(0.2),
                          ),
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            size: 12.r,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Floating elements
                Positioned(
                  top: 30.h,
                  left: 40.w,
                  child: Container(
                    width: 12.w,
                    height: 12.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      // ignore: deprecated_member_use
                      color: theme.theme.colorScheme.primary.withOpacity(0.3),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 40.h,
                  right: 50.w,
                  child: Container(
                    width: 8.w,
                    height: 8.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      // ignore: deprecated_member_use
                      color: theme.theme.colorScheme.secondary.withOpacity(0.4),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 40.h),

            // Title with better typography
            Text(
              LocaleKeys.shoppingListEmpty.tr(),
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w700,
                color: theme.theme.textTheme.displayLarge?.color,
                letterSpacing: -0.5,
              ),
            ),

            SizedBox(height: 12.h),

            // Subtitle
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: Text(
                LocaleKeys.shoppingListEmptyHint.tr(),
                style: TextStyle(
                  fontSize: 16.sp,
                  // ignore: deprecated_member_use
                  color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.6),
                  height: 1.5,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 40.h),

            // Action button with animation
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: theme.theme.colorScheme.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: _handleAddProducts,
                style: ElevatedButton.styleFrom(
                  // ignore: deprecated_member_use
                  backgroundColor: theme.theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 0,
                ),
                icon: Container(
                  width: 24.w,
                  height: 24.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // ignore: deprecated_member_use
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Icon(
                    Icons.add,
                    size: 16.r,
                    color: Colors.white,
                  ),
                ),
                label: Text(
                  LocaleKeys.addFirstProduct.tr(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Helper text
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: theme.theme.colorScheme.surfaceContainerHighest.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  // ignore: deprecated_member_use
                  color: theme.theme.dividerColor.withOpacity(0.5),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 18.r,
                    // ignore: deprecated_member_use
                    color: theme.theme.colorScheme.primary.withOpacity(0.7),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    LocaleKeys.shoppingListEmptyHint2.tr(),
                    style: TextStyle(
                      fontSize: 13.sp,
                      // ignore: deprecated_member_use
                      color: theme.theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (hasNoResults) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64.r,
              // ignore: deprecated_member_use
              color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              '"$_searchQuery" ile eşleşen',
              style: TextStyle(
                fontSize: 16.sp,
                // ignore: deprecated_member_use
                color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.7),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'ürün bulunamadı',
              style: TextStyle(
                fontSize: 16.sp,
                // ignore: deprecated_member_use
                color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.7),
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: theme.theme.colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 18.r,
                    // ignore: deprecated_member_use
                    color: theme.theme.colorScheme.primary,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    LocaleKeys.tryDifferentSearch.tr(),
                    style: TextStyle(
                      fontSize: 14.sp,
                      // ignore: deprecated_member_use
                      color: theme.theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: EdgeInsets.only(top: 10.h, bottom: 120.h),
      children: [
        // Progress bar
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          height: 9.h,
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: theme.theme.colorScheme.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(2.r),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: _progressFromItems,
            child: Container(
              decoration: BoxDecoration(
                color: theme.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
        ),
        if (filteredActiveItems.isNotEmpty) ...[
          SizedBox(height: 24.h),
          // Shopping list items
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: filteredActiveItems.length,
            separatorBuilder: (context, index) => Divider(
              height: 32.h,
              color: theme.theme.dividerColor,
            ),
            itemBuilder: (context, index) {
              final item = filteredActiveItems[index];
              return _buildShoppingListItem(item, theme);
            },
          ),
        ],
        SizedBox(height: 16.h),
        // Completed section
        if (filteredCompletedItems.isNotEmpty) _buildCompletedSection(theme),
      ],
    );
  }

  Widget _buildShoppingListItem(
    ShoppingItem item,
    AdaptiveThemeManager<ThemeData> theme,
  ) {
    final textColor = item.isCompleted
        // ignore: deprecated_member_use
        ? theme.theme.textTheme.displayLarge?.color?.withOpacity(0.5)
        : theme.theme.textTheme.displayLarge?.color;

    return InkWell(
      onTap: () => _showProductDetail(item),
      child: Row(
        children: [
          Container(
            width: 45.r,
            height: 45.r,
            decoration: BoxDecoration(
              color: theme.theme.colorScheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: () {
                // Priority: imageUrl > attachment?.image > icon
                final imageToShow = item.imageUrl ?? item.attachment?.image ?? item.icon;

                if (imageToShow.isNotEmpty) {
                  return CachedNetworkImage(
                    imageUrl: Config.fileUrl + imageToShow,
                    fit: BoxFit.cover,
                    key: ValueKey('${item.id}_$imageToShow'), // Unique key to force rebuild
                    placeholder: (context, url) => Container(
                      color: theme.theme.colorScheme.surfaceContainerHighest,
                      child: Icon(
                        Icons.image_outlined,
                        color: theme.theme.iconTheme.color?.withOpacity(0.5),
                        size: 20.r,
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: theme.theme.colorScheme.surfaceContainerHighest,
                      child: Icon(
                        Icons.shopping_cart_outlined,
                        color: theme.theme.iconTheme.color?.withOpacity(0.5),
                        size: 20.r,
                      ),
                    ),
                  );
                } else {
                  return Container(
                    color: theme.theme.colorScheme.surfaceContainerHighest,
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      color: theme.theme.iconTheme.color?.withOpacity(0.5),
                      size: 20.r,
                    ),
                  );
                }
              }(),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                    decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                if (item.addedBy != null) ...[
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Text(
                        '${item.addedBy} ${item.isCompleted ? LocaleKeys.bought.tr() : LocaleKeys.added.tr()}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color:
                              item.isCompleted ? const Color(0xFF34C759) : theme.theme.textTheme.displayMedium?.color,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      CircleAvatar(
                        radius: 8.r,
                        backgroundImage: (item.addedByAvatar != null &&
                                item.addedByAvatar!.isNotEmpty &&
                                (item.addedByAvatar!.startsWith('http://') ||
                                    item.addedByAvatar!.startsWith('https://')))
                            ? NetworkImage(item.addedByAvatar!)
                            : null,
                        backgroundColor: theme.theme.colorScheme.surfaceContainerHighest,
                        child: (item.addedByAvatar == null ||
                                item.addedByAvatar!.isEmpty ||
                                (!item.addedByAvatar!.startsWith('http://') &&
                                    !item.addedByAvatar!.startsWith('https://')))
                            ? Icon(
                                Icons.person,
                                size: 12.r,
                                color: theme.theme.textTheme.displayLarge?.color?.withOpacity(0.7),
                              )
                            : null,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatQuantity(item),
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                  decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
              if (_showPrices && item.price != null) ...[
                SizedBox(height: 4.h),
                Text(
                  '${item.price!.toStringAsFixed(2)}₺',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.theme.textTheme.bodyMedium?.color,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(width: 16.w),
          GestureDetector(
            onTap: () => _toggleItem(item.id),
            child: Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: item.isCompleted ? const Color(0xFF34C759) : theme.theme.dividerColor,
                  width: 2.w,
                ),
                color: item.isCompleted ? const Color(0xFF34C759) : Colors.transparent,
              ),
              child: item.isCompleted
                  ? Icon(
                      Icons.check,
                      size: 16.r,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedSection(AdaptiveThemeManager<ThemeData> theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          initiallyExpanded: _isCompletedExpanded,
          onExpansionChanged: (expanded) {
            setState(() {
              _isCompletedExpanded = expanded;
            });
          },
          backgroundColor: Colors.transparent,
          collapsedBackgroundColor: Colors.transparent,
          title: Row(
            children: [
              Text(
                LocaleKeys.completed.tr(),
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.theme.textTheme.displayLarge?.color,
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: theme.theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  _completedItems.length.toString(),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    // ignore: deprecated_member_use
                    color: theme.theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          trailing: Icon(
            Icons.keyboard_arrow_down,
            // ignore: deprecated_member_use
            color: theme.theme.textTheme.displayLarge?.color,
          ),
          children: [
            Container(
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: theme.theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12.r),
                  bottomRight: Radius.circular(12.r),
                ),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                itemCount: _completedItems.length,
                itemBuilder: (context, index) {
                  final item = _completedItems[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: index != _completedItems.length - 1 ? 16.h : 0),
                    child: _buildShoppingListItem(item, theme),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
