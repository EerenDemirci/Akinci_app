import 'package:synclist/src/core/graphql/List/CreateItem.graphql.dart';
import 'package:synclist/src/core/graphql/List/GetDeletedLists.graphql.dart';
import 'package:synclist/src/core/graphql/List/ItemPagination.graphql.dart';
import 'package:synclist/src/core/graphql/List/MAddItemToList.graphql.dart';
import 'package:synclist/src/core/graphql/List/MDeleteListMulti.graphql.dart';
import 'package:synclist/src/core/graphql/List/MGetWorkspaceId.graphql.dart';
import 'package:synclist/src/core/graphql/List/MRemoveItemFromList.graphql.dart';
import 'package:synclist/src/core/graphql/List/MRemoveUserFromWorkspace.graphql.dart';
import 'package:synclist/src/core/graphql/List/MRestoreList.graphql.dart';
import 'package:synclist/src/core/graphql/List/MUpdateItemDetails.graphql.dart';
import 'package:synclist/src/core/graphql/List/mCreateList.graphql.dart';
import 'package:synclist/src/core/graphql/List/mGetListDetails.graphql.dart';
import 'package:synclist/src/core/graphql/List/mToggleItemPurchasedState.graphql.dart';
import 'package:synclist/src/core/graphql/List/workspaces_list.graphql.dart';
import 'package:synclist/src/core/graphql/Sub/SubscribeListUpdates.graphql.dart';
import 'package:synclist/src/core/graphql/scheme.graphql.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../../../../core/graphql/GraphqlStrings/graphql_strings.dart';
import '../../../../core/graphql/List/CreateInvitationLinkForWorkspace.graphql.dart';
import '../../../../core/graphql/List/MCopyList.graphql.dart';
import '../../../../core/graphql/List/MCopyListMulti.graphql.dart';
import '../../../../core/graphql/List/MCreateWorkspace.graphql.dart';
import '../../../../core/graphql/List/MDeleteList.graphql.dart';
import '../../../../core/graphql/List/MDeleteWorkspace.graphql.dart';
import '../../../../core/graphql/List/MRenameList.graphql.dart';
import '../../../../core/graphql/Sub/GetListItemUpdates.graphql.dart';

abstract class IListRepository {
  Future<QueryResult<Query_WorkspacesWithLists>?> getWorkspacesWithLists();
  Future<QueryResult<Mutation_MCreateWorkspace>?> createWorkspace(String name);
  Future<QueryResult<Mutation_MRemoveUserFromWorkspace>?> removeUserFromWorkspace(String userId, String workspaceId);
  Future<QueryResult<Query_MGetListDetails>?> getListDetails(String listId);
  Future<QueryResult<Mutation_MDeleteWorkspace>?> deleteWorkspace(String workspaceId);
  Future<QueryResult<Mutation_mCreateList>?> createList(String name, String workspaceId);
  Future<QueryResult<Mutation_MDeleteList>?> deleteList(String workspaceId, String listId);
  Future<QueryResult<Mutation_MDeleteListMulti>?> deleteListMulti(String workspaceId, List<String> listIds);
  Future<QueryResult<Mutation_MCopyList>?> copyList(String destinationWorkspaceId, String workspaceId, String listId);
  Future<QueryResult<Mutation_MCopyListMulti>?> copyListMulti(
      String destinationWorkspaceId, String workspaceId, List<String> listIds);
  Future<QueryResult<Mutation_MRenameList>?> renameList(String listId, String newName, String workspaceId);
  Future<QueryResult<Mutation_MToggleItemPurchasedState>?> markItemAsPurchased(
      String listId, String itemId, String workspaceId);
  Future<QueryResult<Mutation_MToggleItemPurchasedState>?> unmarkItemAsPurchased(
      String listId, String itemId, String workspaceId);
  Future<QueryResult<Query_ItemPagination>?> getItemPagination(String? search, int page, int size, String workspaceId);
  Future<QueryResult<Mutation_MAddItemToList>?> addItemToList(String listId, String itemId, String workspaceId,
      double quantity, Enum_QuantityType quantityType, double unitPrice, Input_ListItemAttachmentInput? attachment);
  Future<QueryResult<Query_MGetWorkspaceId>?> getWorkspaceId(String workspaceId);
  Future<QueryResult<Mutation_MUpdateItemDetails>?> updateItemDetails(
      String listId,
      String itemId,
      String workspaceId,
      String name,
      String listItemId,
      double quantity,
      Enum_QuantityType quantityType,
      double unitPrice,
      Input_ListItemAttachmentInput? attachment);
  Future<QueryResult<Mutation_MRemoveItemFromList>?> removeItemFromList(
      String listId, String workspaceId, String listItemId);
  Future<QueryResult<Mutation_CreateItem>?> createItem(String name, String workspaceId);
  Future<QueryResult<Query_GetDeletedLists>?> getDeletedLists(String workspaceId);
  Future<QueryResult<Mutation_MRestoreList>?> restoreList(String listId, String workspaceId);
  Stream<QueryResult<Subscription_GetListItemUpdates>> getListItemUpdates(String listId, String workspaceId);
  Stream<QueryResult<Subscription_SubscribeListUpdates>> getListUpdates(String workspaceId);
  Future<QueryResult<Mutation_CreateInvitationLinkForWorkspace>?> createInvitationLinkForWorkspace(String workspaceId);
}

class ListRepository extends IListRepository {
  @override
  Future<QueryResult<Query_WorkspacesWithLists>?> getWorkspacesWithLists() async {
    try {
      final result = await Config.client.query_WorkspacesWithLists();
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MCreateWorkspace>?> createWorkspace(String name) async {
    try {
      final result = await Config.client.mutate_MCreateWorkspace(Options_Mutation_MCreateWorkspace(
          variables:
              Variables_Mutation_MCreateWorkspace(createWorkspaceInput: Input_MobileCreateWorkspaceInput(name: name))));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MRemoveUserFromWorkspace>?> removeUserFromWorkspace(
      String userId, String workspaceId) async {
    try {
      final result = await Config.client.mutate_MRemoveUserFromWorkspace(Options_Mutation_MRemoveUserFromWorkspace(
          variables: Variables_Mutation_MRemoveUserFromWorkspace(userId: userId, workspaceId: workspaceId)));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Query_MGetListDetails>?> getListDetails(String listId) async {
    try {
      final result = await Config.client.query_MGetListDetails(
          Options_Query_MGetListDetails(variables: Variables_Query_MGetListDetails(listId: listId)));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MDeleteWorkspace>?> deleteWorkspace(String workspaceId) async {
    try {
      final result = await Config.client.mutate_MDeleteWorkspace(
          Options_Mutation_MDeleteWorkspace(variables: Variables_Mutation_MDeleteWorkspace(workspaceId: workspaceId)));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_mCreateList>?> createList(String name, String workspaceId) async {
    try {
      final result = await Config.client.mutate_mCreateList(Options_Mutation_mCreateList(
          variables: Variables_Mutation_mCreateList(
              input: Input_MobileCreateListInput(name: name, workspaceId: workspaceId))));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MDeleteList>?> deleteList(String workspaceId, String listId) async {
    try {
      final result = await Config.client.mutate_MDeleteList(Options_Mutation_MDeleteList(
          variables: Variables_Mutation_MDeleteList(workspaceId: workspaceId, listId: listId)));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MDeleteListMulti>?> deleteListMulti(String workspaceId, List<String> listIds) async {
    try {
      final result = await Config.client.mutate_MDeleteListMulti(Options_Mutation_MDeleteListMulti(
          variables: Variables_Mutation_MDeleteListMulti(listIds: listIds, workspaceId: workspaceId)));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MCopyList>?> copyList(
      String destinationWorkspaceId, String workspaceId, String listId) async {
    print('🚀 Repository copyList called:');
    print('   📍 Source workspace: $workspaceId');
    print('   🎯 Destination workspace: $destinationWorkspaceId');
    print('   📋 List ID: $listId');

    try {
      final result = await Config.client.mutate_MCopyList(Options_Mutation_MCopyList(
          variables: Variables_Mutation_MCopyList(
              destinationWorkspaceId: destinationWorkspaceId, workspaceId: workspaceId, listId: listId)));

      print('📡 API call completed');
      print('   ✅ Has result: ${result != null}');
      print('   ❌ Has exception: ${result?.hasException}');

      if (result?.hasException == true) {
        print('   🔴 Exception details: ${result?.exception}');
        print('   🔴 GraphQL errors: ${result?.exception?.graphqlErrors}');
        print('   🔴 Link exception: ${result?.exception?.linkException}');
      }

      if (result?.data != null) {
        print('   📊 Response data: ${result?.data}');
      }

      return result;
    } catch (e) {
      print('💥 Repository copyList error: $e');
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MCopyListMulti>?> copyListMulti(
      String destinationWorkspaceId, String workspaceId, List<String> listIds) async {
    print('🚀 Repository copyListMulti called:');
    print('   📍 Source workspace: $workspaceId');
    print('   🎯 Destination workspace: $destinationWorkspaceId');
    print('   📋 List IDs: $listIds (${listIds.length} lists)');

    try {
      final result = await Config.client.mutate_MCopyListMulti(Options_Mutation_MCopyListMulti(
          variables: Variables_Mutation_MCopyListMulti(
              destinationWorkspaceId: destinationWorkspaceId, workspaceId: workspaceId, listIds: listIds)));

      print('📡 Multi copy API call completed');
      print('   ✅ Has result: ${result != null}');
      print('   ❌ Has exception: ${result?.hasException}');

      if (result?.hasException == true) {
        print('   🔴 Exception details: ${result?.exception}');
        print('   🔴 GraphQL errors: ${result?.exception?.graphqlErrors}');
        print('   🔴 Link exception: ${result?.exception?.linkException}');
      }

      if (result?.data != null) {
        print('   📊 Response data: ${result?.data}');
      }

      return result;
    } catch (e) {
      print('💥 Repository copyListMulti error: $e');
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MRenameList>?> renameList(String listId, String newName, String workspaceId) async {
    try {
      final result = await Config.client.mutate_MRenameList(Options_Mutation_MRenameList(
          variables: Variables_Mutation_MRenameList(listId: listId, newName: newName, workspaceId: workspaceId)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MToggleItemPurchasedState>?> markItemAsPurchased(
      String listId, String itemId, String workspaceId) async {
    try {
      final result = await Config.client.mutate_MToggleItemPurchasedState(Options_Mutation_MToggleItemPurchasedState(
          variables: Variables_Mutation_MToggleItemPurchasedState(
              input: Input_MarkItemAsPurchasedInput(listId: listId, listItemId: itemId, workspaceId: workspaceId),
              isPurchased: true)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MToggleItemPurchasedState>?> unmarkItemAsPurchased(
      String listId, String itemId, String workspaceId) async {
    try {
      final result = await Config.client.mutate_MToggleItemPurchasedState(Options_Mutation_MToggleItemPurchasedState(
          variables: Variables_Mutation_MToggleItemPurchasedState(
              input: Input_MarkItemAsPurchasedInput(listId: listId, listItemId: itemId, workspaceId: workspaceId),
              isPurchased: false)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Query_ItemPagination>?> getItemPagination(
      String? search, int page, int size, String workspaceId) async {
    try {
      final result = await Config.client.query_ItemPagination(Options_Query_ItemPagination(
          variables: Variables_Query_ItemPagination(
              args: Input_PaginateItemInput(search: search, page: page, size: size, workspaceId: workspaceId))));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MAddItemToList>?> addItemToList(
      String listId,
      String itemId,
      String workspaceId,
      double quantity,
      Enum_QuantityType quantityType,
      double unitPrice,
      Input_ListItemAttachmentInput? attachment) async {
    try {
      final result = await Config.client.mutate_MAddItemToList(Options_Mutation_MAddItemToList(
          variables: Variables_Mutation_MAddItemToList(
              input: Input_AddItemToListInput(
                  listId: listId,
                  itemId: itemId,
                  workspaceId: workspaceId,
                  quantity: quantity,
                  quantityType: quantityType,
                  unitPrice: unitPrice,
                  attachment: attachment))));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Query_MGetWorkspaceId>?> getWorkspaceId(String workspaceId) async {
    try {
      final result = await Config.client.query_MGetWorkspaceId(
          Options_Query_MGetWorkspaceId(variables: Variables_Query_MGetWorkspaceId(workspaceId: workspaceId)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MUpdateItemDetails>?> updateItemDetails(
      String listId,
      String itemId,
      String workspaceId,
      String name,
      String listItemId,
      double quantity,
      Enum_QuantityType quantityType,
      double unitPrice,
      Input_ListItemAttachmentInput? attachment) async {
    try {
      final result = await Config.client.mutate_MUpdateItemDetails(Options_Mutation_MUpdateItemDetails(
          variables: Variables_Mutation_MUpdateItemDetails(
              input: Input_UpdateItemDetailsInput(
        listId: listId,
        itemId: itemId,
        workspaceId: workspaceId,
        name: name,
        listItemId: listItemId,
        quantity: quantity,
        quantityType: quantityType,
        unitPrice: unitPrice,
        attachment: attachment,
      ))));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MRemoveItemFromList>?> removeItemFromList(
      String listId, String workspaceId, String listItemId) async {
    try {
      final result = await Config.client.mutate_MRemoveItemFromList(Options_Mutation_MRemoveItemFromList(
          variables: Variables_Mutation_MRemoveItemFromList(
              listId: listId, workspaceId: workspaceId, listItemId: listItemId)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_CreateItem>?> createItem(String name, String workspaceId) async {
    try {
      final result = await Config.client.mutate_CreateItem(Options_Mutation_CreateItem(
          variables: Variables_Mutation_CreateItem(
              createItemInput: Input_MobileCreateItemInput(name: name, related_workspace: workspaceId))));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Query_GetDeletedLists>?> getDeletedLists(String workspaceId) async {
    try {
      final result = await Config.client.query_GetDeletedLists(
          Options_Query_GetDeletedLists(variables: Variables_Query_GetDeletedLists(workspaceId: workspaceId)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_MRestoreList>?> restoreList(String listId, String workspaceId) async {
    try {
      final result = await Config.client.mutate_MRestoreList(Options_Mutation_MRestoreList(
          variables: Variables_Mutation_MRestoreList(
              input: Input_RestoreListInput(listId: listId, workspaceId: workspaceId))));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Stream<QueryResult<Subscription_GetListItemUpdates>> getListItemUpdates(String listId, String workspaceId) {
    try {
      final stream = Config.client.subscribe<Subscription_GetListItemUpdates>(SubscriptionOptions(
        document: GraphQLStrings().getListItemUpdates,
        variables: {
          'listId': listId,
          'workspaceId': workspaceId,
        },
      ));

      return stream;
    } catch (e) {
      print('Error creating subscription: $e');
      return Stream.empty();
    }
  }

  @override
  Stream<QueryResult<Subscription_SubscribeListUpdates>> getListUpdates(String workspaceId) {
    try {
      final stream = Config.client.subscribe<Subscription_SubscribeListUpdates>(SubscriptionOptions(
        document: GraphQLStrings().subscribeListUpdates,
        variables: {
          'workspaceId': workspaceId,
        },
      ));

      return stream;
    } catch (e) {
      print('Error creating subscription: $e');
      return Stream.empty();
    }
  }

  @override
  Future<QueryResult<Mutation_CreateInvitationLinkForWorkspace>?> createInvitationLinkForWorkspace(
      String workspaceId) async {
    try {
      final result = await Config.client.mutate_CreateInvitationLinkForWorkspace(
          Options_Mutation_CreateInvitationLinkForWorkspace(
              variables: Variables_Mutation_CreateInvitationLinkForWorkspace(workspaceId: workspaceId)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
