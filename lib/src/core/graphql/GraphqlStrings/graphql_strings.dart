import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLStrings {
  final getListItemUpdates = gql(
    r'''
    subscription GetListItemUpdates($listId: String!, $workspaceId: String!) {
  getListItemUpdates(listId: $listId, workspaceId: $workspaceId) {
    id
    item {
      id
      isActive
      isDefault
      name
      createdAt
      related_workspace
      updatedAt
      icon
    }
    purchase_unit_price
    purchased_at
    quantity
    quantityType
    unitPrice
    purchased_by {
      avatar
      id
      firstname
      lastname
    }
    is_purchased
    created_by {
      email
      firstname
      id
      lastname
      avatar
    }
    created_at
    attachment {
      description
      image
    }
    is_deleted
  }
}
  ''',
  );
  final subscribeListUpdates = gql(r'''
subscription SubscribeListUpdates($workspaceId: String!) {
  subscribeListUpdates(workspaceId: $workspaceId) {
    createdAt
    creator {
      avatar
      email
      id
      lastname
      firstname
    }
    deleted_at
    done_at
    id
    isActive
    itemCount
    itemsBought
    lastUpdater {
      email
      avatar
      firstname
      id
      lastname
    }
    guest_users {
      avatar
      firstname
      id
      lastname
    }
    progress
    name
  }
}
  
  ''');
}
