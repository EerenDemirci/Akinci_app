// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Subscription_GetListItemUpdates {
  factory Variables_Subscription_GetListItemUpdates({
    required String listId,
    required String workspaceId,
  }) =>
      Variables_Subscription_GetListItemUpdates._({
        r'listId': listId,
        r'workspaceId': workspaceId,
      });

  Variables_Subscription_GetListItemUpdates._(this._$data);

  factory Variables_Subscription_GetListItemUpdates.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Subscription_GetListItemUpdates._(result$data);
  }

  Map<String, dynamic> _$data;

  String get listId => (_$data['listId'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listId = listId;
    result$data['listId'] = l$listId;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Subscription_GetListItemUpdates<
          Variables_Subscription_GetListItemUpdates>
      get copyWith => CopyWith_Variables_Subscription_GetListItemUpdates(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Subscription_GetListItemUpdates ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$listId = listId;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      l$listId,
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Variables_Subscription_GetListItemUpdates<TRes> {
  factory CopyWith_Variables_Subscription_GetListItemUpdates(
    Variables_Subscription_GetListItemUpdates instance,
    TRes Function(Variables_Subscription_GetListItemUpdates) then,
  ) = _CopyWithImpl_Variables_Subscription_GetListItemUpdates;

  factory CopyWith_Variables_Subscription_GetListItemUpdates.stub(TRes res) =
      _CopyWithStubImpl_Variables_Subscription_GetListItemUpdates;

  TRes call({
    String? listId,
    String? workspaceId,
  });
}

class _CopyWithImpl_Variables_Subscription_GetListItemUpdates<TRes>
    implements CopyWith_Variables_Subscription_GetListItemUpdates<TRes> {
  _CopyWithImpl_Variables_Subscription_GetListItemUpdates(
    this._instance,
    this._then,
  );

  final Variables_Subscription_GetListItemUpdates _instance;

  final TRes Function(Variables_Subscription_GetListItemUpdates) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listId = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Variables_Subscription_GetListItemUpdates._({
        ..._instance._$data,
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Subscription_GetListItemUpdates<TRes>
    implements CopyWith_Variables_Subscription_GetListItemUpdates<TRes> {
  _CopyWithStubImpl_Variables_Subscription_GetListItemUpdates(this._res);

  TRes _res;

  call({
    String? listId,
    String? workspaceId,
  }) =>
      _res;
}

class Subscription_GetListItemUpdates {
  Subscription_GetListItemUpdates({
    required this.getListItemUpdates,
    this.$__typename = 'Subscription',
  });

  factory Subscription_GetListItemUpdates.fromJson(Map<String, dynamic> json) {
    final l$getListItemUpdates = json['getListItemUpdates'];
    final l$$__typename = json['__typename'];
    return Subscription_GetListItemUpdates(
      getListItemUpdates:
          Subscription_GetListItemUpdates_getListItemUpdates.fromJson(
              (l$getListItemUpdates as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Subscription_GetListItemUpdates_getListItemUpdates getListItemUpdates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getListItemUpdates = getListItemUpdates;
    _resultData['getListItemUpdates'] = l$getListItemUpdates.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getListItemUpdates = getListItemUpdates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$getListItemUpdates,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription_GetListItemUpdates ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getListItemUpdates = getListItemUpdates;
    final lOther$getListItemUpdates = other.getListItemUpdates;
    if (l$getListItemUpdates != lOther$getListItemUpdates) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Subscription_GetListItemUpdates
    on Subscription_GetListItemUpdates {
  CopyWith_Subscription_GetListItemUpdates<Subscription_GetListItemUpdates>
      get copyWith => CopyWith_Subscription_GetListItemUpdates(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_GetListItemUpdates<TRes> {
  factory CopyWith_Subscription_GetListItemUpdates(
    Subscription_GetListItemUpdates instance,
    TRes Function(Subscription_GetListItemUpdates) then,
  ) = _CopyWithImpl_Subscription_GetListItemUpdates;

  factory CopyWith_Subscription_GetListItemUpdates.stub(TRes res) =
      _CopyWithStubImpl_Subscription_GetListItemUpdates;

  TRes call({
    Subscription_GetListItemUpdates_getListItemUpdates? getListItemUpdates,
    String? $__typename,
  });
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates<TRes>
      get getListItemUpdates;
}

class _CopyWithImpl_Subscription_GetListItemUpdates<TRes>
    implements CopyWith_Subscription_GetListItemUpdates<TRes> {
  _CopyWithImpl_Subscription_GetListItemUpdates(
    this._instance,
    this._then,
  );

  final Subscription_GetListItemUpdates _instance;

  final TRes Function(Subscription_GetListItemUpdates) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getListItemUpdates = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_GetListItemUpdates(
        getListItemUpdates:
            getListItemUpdates == _undefined || getListItemUpdates == null
                ? _instance.getListItemUpdates
                : (getListItemUpdates
                    as Subscription_GetListItemUpdates_getListItemUpdates),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates<TRes>
      get getListItemUpdates {
    final local$getListItemUpdates = _instance.getListItemUpdates;
    return CopyWith_Subscription_GetListItemUpdates_getListItemUpdates(
        local$getListItemUpdates, (e) => call(getListItemUpdates: e));
  }
}

class _CopyWithStubImpl_Subscription_GetListItemUpdates<TRes>
    implements CopyWith_Subscription_GetListItemUpdates<TRes> {
  _CopyWithStubImpl_Subscription_GetListItemUpdates(this._res);

  TRes _res;

  call({
    Subscription_GetListItemUpdates_getListItemUpdates? getListItemUpdates,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates<TRes>
      get getListItemUpdates =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates.stub(
              _res);
}

const documentNodeSubscriptionGetListItemUpdates = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.subscription,
    name: NameNode(value: 'GetListItemUpdates'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'listId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'workspaceId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'getListItemUpdates'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'listId'),
            value: VariableNode(name: NameNode(value: 'listId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'id'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'item'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'id'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'isActive'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'isDefault'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'name'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'createdAt'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'related_workspace'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'updatedAt'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'icon'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'purchase_unit_price'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'purchased_at'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'quantity'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'quantityType'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'unitPrice'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'purchased_by'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'avatar'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'id'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'firstname'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'lastname'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'is_purchased'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'created_by'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'email'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'firstname'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'id'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'lastname'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'avatar'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'created_at'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'attachment'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'description'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'image'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'is_deleted'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ]),
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Subscription_GetListItemUpdates _parserFn_Subscription_GetListItemUpdates(
        Map<String, dynamic> data) =>
    Subscription_GetListItemUpdates.fromJson(data);

class Options_Subscription_GetListItemUpdates
    extends graphql.SubscriptionOptions<Subscription_GetListItemUpdates> {
  Options_Subscription_GetListItemUpdates({
    String? operationName,
    required Variables_Subscription_GetListItemUpdates variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription_GetListItemUpdates? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeSubscriptionGetListItemUpdates,
          parserFn: _parserFn_Subscription_GetListItemUpdates,
        );
}

class WatchOptions_Subscription_GetListItemUpdates
    extends graphql.WatchQueryOptions<Subscription_GetListItemUpdates> {
  WatchOptions_Subscription_GetListItemUpdates({
    String? operationName,
    required Variables_Subscription_GetListItemUpdates variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription_GetListItemUpdates? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeSubscriptionGetListItemUpdates,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Subscription_GetListItemUpdates,
        );
}

class FetchMoreOptions_Subscription_GetListItemUpdates
    extends graphql.FetchMoreOptions {
  FetchMoreOptions_Subscription_GetListItemUpdates({
    required graphql.UpdateQuery updateQuery,
    required Variables_Subscription_GetListItemUpdates variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeSubscriptionGetListItemUpdates,
        );
}

extension ClientExtension_Subscription_GetListItemUpdates
    on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription_GetListItemUpdates>>
      subscribe_GetListItemUpdates(
              Options_Subscription_GetListItemUpdates options) =>
          this.subscribe(options);
  graphql.ObservableQuery<Subscription_GetListItemUpdates>
      watchSubscription_GetListItemUpdates(
              WatchOptions_Subscription_GetListItemUpdates options) =>
          this.watchQuery(options);
}

graphql.QueryResult<Subscription_GetListItemUpdates>
    useSubscription_GetListItemUpdates(
            Options_Subscription_GetListItemUpdates options) =>
        graphql_flutter.useSubscription(options);

class Subscription_GetListItemUpdates_Widget
    extends graphql_flutter.Subscription<Subscription_GetListItemUpdates> {
  Subscription_GetListItemUpdates_Widget({
    widgets.Key? key,
    required Options_Subscription_GetListItemUpdates options,
    required graphql_flutter
        .SubscriptionBuilder<Subscription_GetListItemUpdates>
        builder,
    graphql_flutter.OnSubscriptionResult<Subscription_GetListItemUpdates>?
        onSubscriptionResult,
  }) : super(
          key: key,
          options: options,
          builder: builder,
          onSubscriptionResult: onSubscriptionResult,
        );
}

class Subscription_GetListItemUpdates_getListItemUpdates {
  Subscription_GetListItemUpdates_getListItemUpdates({
    required this.id,
    required this.item,
    this.purchase_unit_price,
    this.purchased_at,
    this.quantity,
    this.quantityType,
    this.unitPrice,
    this.purchased_by,
    this.is_purchased,
    this.created_by,
    this.created_at,
    this.attachment,
    this.is_deleted,
    this.$__typename = 'ListItemWebsocketResponse',
  });

  factory Subscription_GetListItemUpdates_getListItemUpdates.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$item = json['item'];
    final l$purchase_unit_price = json['purchase_unit_price'];
    final l$purchased_at = json['purchased_at'];
    final l$quantity = json['quantity'];
    final l$quantityType = json['quantityType'];
    final l$unitPrice = json['unitPrice'];
    final l$purchased_by = json['purchased_by'];
    final l$is_purchased = json['is_purchased'];
    final l$created_by = json['created_by'];
    final l$created_at = json['created_at'];
    final l$attachment = json['attachment'];
    final l$is_deleted = json['is_deleted'];
    final l$$__typename = json['__typename'];
    return Subscription_GetListItemUpdates_getListItemUpdates(
      id: (l$id as String),
      item: Subscription_GetListItemUpdates_getListItemUpdates_item.fromJson(
          (l$item as Map<String, dynamic>)),
      purchase_unit_price: (l$purchase_unit_price as num?)?.toDouble(),
      purchased_at: (l$purchased_at as String?),
      quantity: (l$quantity as num?)?.toDouble(),
      quantityType: l$quantityType == null
          ? null
          : fromJson_Enum_QuantityType((l$quantityType as String)),
      unitPrice: (l$unitPrice as num?)?.toDouble(),
      purchased_by: l$purchased_by == null
          ? null
          : Subscription_GetListItemUpdates_getListItemUpdates_purchased_by
              .fromJson((l$purchased_by as Map<String, dynamic>)),
      is_purchased: (l$is_purchased as bool?),
      created_by: l$created_by == null
          ? null
          : Subscription_GetListItemUpdates_getListItemUpdates_created_by
              .fromJson((l$created_by as Map<String, dynamic>)),
      created_at: (l$created_at as String?),
      attachment: l$attachment == null
          ? null
          : Subscription_GetListItemUpdates_getListItemUpdates_attachment
              .fromJson((l$attachment as Map<String, dynamic>)),
      is_deleted: (l$is_deleted as bool?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Subscription_GetListItemUpdates_getListItemUpdates_item item;

  final double? purchase_unit_price;

  final String? purchased_at;

  final double? quantity;

  final Enum_QuantityType? quantityType;

  final double? unitPrice;

  final Subscription_GetListItemUpdates_getListItemUpdates_purchased_by?
      purchased_by;

  final bool? is_purchased;

  final Subscription_GetListItemUpdates_getListItemUpdates_created_by?
      created_by;

  final String? created_at;

  final Subscription_GetListItemUpdates_getListItemUpdates_attachment?
      attachment;

  final bool? is_deleted;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$item = item;
    _resultData['item'] = l$item.toJson();
    final l$purchase_unit_price = purchase_unit_price;
    _resultData['purchase_unit_price'] = l$purchase_unit_price;
    final l$purchased_at = purchased_at;
    _resultData['purchased_at'] = l$purchased_at;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$quantityType = quantityType;
    _resultData['quantityType'] = l$quantityType == null
        ? null
        : toJson_Enum_QuantityType(l$quantityType);
    final l$unitPrice = unitPrice;
    _resultData['unitPrice'] = l$unitPrice;
    final l$purchased_by = purchased_by;
    _resultData['purchased_by'] = l$purchased_by?.toJson();
    final l$is_purchased = is_purchased;
    _resultData['is_purchased'] = l$is_purchased;
    final l$created_by = created_by;
    _resultData['created_by'] = l$created_by?.toJson();
    final l$created_at = created_at;
    _resultData['created_at'] = l$created_at;
    final l$attachment = attachment;
    _resultData['attachment'] = l$attachment?.toJson();
    final l$is_deleted = is_deleted;
    _resultData['is_deleted'] = l$is_deleted;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$item = item;
    final l$purchase_unit_price = purchase_unit_price;
    final l$purchased_at = purchased_at;
    final l$quantity = quantity;
    final l$quantityType = quantityType;
    final l$unitPrice = unitPrice;
    final l$purchased_by = purchased_by;
    final l$is_purchased = is_purchased;
    final l$created_by = created_by;
    final l$created_at = created_at;
    final l$attachment = attachment;
    final l$is_deleted = is_deleted;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$item,
      l$purchase_unit_price,
      l$purchased_at,
      l$quantity,
      l$quantityType,
      l$unitPrice,
      l$purchased_by,
      l$is_purchased,
      l$created_by,
      l$created_at,
      l$attachment,
      l$is_deleted,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription_GetListItemUpdates_getListItemUpdates ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$item = item;
    final lOther$item = other.item;
    if (l$item != lOther$item) {
      return false;
    }
    final l$purchase_unit_price = purchase_unit_price;
    final lOther$purchase_unit_price = other.purchase_unit_price;
    if (l$purchase_unit_price != lOther$purchase_unit_price) {
      return false;
    }
    final l$purchased_at = purchased_at;
    final lOther$purchased_at = other.purchased_at;
    if (l$purchased_at != lOther$purchased_at) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$quantityType = quantityType;
    final lOther$quantityType = other.quantityType;
    if (l$quantityType != lOther$quantityType) {
      return false;
    }
    final l$unitPrice = unitPrice;
    final lOther$unitPrice = other.unitPrice;
    if (l$unitPrice != lOther$unitPrice) {
      return false;
    }
    final l$purchased_by = purchased_by;
    final lOther$purchased_by = other.purchased_by;
    if (l$purchased_by != lOther$purchased_by) {
      return false;
    }
    final l$is_purchased = is_purchased;
    final lOther$is_purchased = other.is_purchased;
    if (l$is_purchased != lOther$is_purchased) {
      return false;
    }
    final l$created_by = created_by;
    final lOther$created_by = other.created_by;
    if (l$created_by != lOther$created_by) {
      return false;
    }
    final l$created_at = created_at;
    final lOther$created_at = other.created_at;
    if (l$created_at != lOther$created_at) {
      return false;
    }
    final l$attachment = attachment;
    final lOther$attachment = other.attachment;
    if (l$attachment != lOther$attachment) {
      return false;
    }
    final l$is_deleted = is_deleted;
    final lOther$is_deleted = other.is_deleted;
    if (l$is_deleted != lOther$is_deleted) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Subscription_GetListItemUpdates_getListItemUpdates
    on Subscription_GetListItemUpdates_getListItemUpdates {
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates<
          Subscription_GetListItemUpdates_getListItemUpdates>
      get copyWith =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_GetListItemUpdates_getListItemUpdates<
    TRes> {
  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates(
    Subscription_GetListItemUpdates_getListItemUpdates instance,
    TRes Function(Subscription_GetListItemUpdates_getListItemUpdates) then,
  ) = _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates;

  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates;

  TRes call({
    String? id,
    Subscription_GetListItemUpdates_getListItemUpdates_item? item,
    double? purchase_unit_price,
    String? purchased_at,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    Subscription_GetListItemUpdates_getListItemUpdates_purchased_by?
        purchased_by,
    bool? is_purchased,
    Subscription_GetListItemUpdates_getListItemUpdates_created_by? created_by,
    String? created_at,
    Subscription_GetListItemUpdates_getListItemUpdates_attachment? attachment,
    bool? is_deleted,
    String? $__typename,
  });
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item<TRes>
      get item;
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<TRes>
      get purchased_by;
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by<TRes>
      get created_by;
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment<TRes>
      get attachment;
}

class _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates<TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates<TRes> {
  _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates(
    this._instance,
    this._then,
  );

  final Subscription_GetListItemUpdates_getListItemUpdates _instance;

  final TRes Function(Subscription_GetListItemUpdates_getListItemUpdates) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? item = _undefined,
    Object? purchase_unit_price = _undefined,
    Object? purchased_at = _undefined,
    Object? quantity = _undefined,
    Object? quantityType = _undefined,
    Object? unitPrice = _undefined,
    Object? purchased_by = _undefined,
    Object? is_purchased = _undefined,
    Object? created_by = _undefined,
    Object? created_at = _undefined,
    Object? attachment = _undefined,
    Object? is_deleted = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_GetListItemUpdates_getListItemUpdates(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        item: item == _undefined || item == null
            ? _instance.item
            : (item as Subscription_GetListItemUpdates_getListItemUpdates_item),
        purchase_unit_price: purchase_unit_price == _undefined
            ? _instance.purchase_unit_price
            : (purchase_unit_price as double?),
        purchased_at: purchased_at == _undefined
            ? _instance.purchased_at
            : (purchased_at as String?),
        quantity:
            quantity == _undefined ? _instance.quantity : (quantity as double?),
        quantityType: quantityType == _undefined
            ? _instance.quantityType
            : (quantityType as Enum_QuantityType?),
        unitPrice: unitPrice == _undefined
            ? _instance.unitPrice
            : (unitPrice as double?),
        purchased_by: purchased_by == _undefined
            ? _instance.purchased_by
            : (purchased_by
                as Subscription_GetListItemUpdates_getListItemUpdates_purchased_by?),
        is_purchased: is_purchased == _undefined
            ? _instance.is_purchased
            : (is_purchased as bool?),
        created_by: created_by == _undefined
            ? _instance.created_by
            : (created_by
                as Subscription_GetListItemUpdates_getListItemUpdates_created_by?),
        created_at: created_at == _undefined
            ? _instance.created_at
            : (created_at as String?),
        attachment: attachment == _undefined
            ? _instance.attachment
            : (attachment
                as Subscription_GetListItemUpdates_getListItemUpdates_attachment?),
        is_deleted: is_deleted == _undefined
            ? _instance.is_deleted
            : (is_deleted as bool?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item<TRes>
      get item {
    final local$item = _instance.item;
    return CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item(
        local$item, (e) => call(item: e));
  }

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<TRes>
      get purchased_by {
    final local$purchased_by = _instance.purchased_by;
    return local$purchased_by == null
        ? CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by
            .stub(_then(_instance))
        : CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by(
            local$purchased_by, (e) => call(purchased_by: e));
  }

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by<TRes>
      get created_by {
    final local$created_by = _instance.created_by;
    return local$created_by == null
        ? CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by
            .stub(_then(_instance))
        : CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by(
            local$created_by, (e) => call(created_by: e));
  }

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment<TRes>
      get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment
            .stub(_then(_instance))
        : CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment(
            local$attachment, (e) => call(attachment: e));
  }
}

class _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates<TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates<TRes> {
  _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates(
      this._res);

  TRes _res;

  call({
    String? id,
    Subscription_GetListItemUpdates_getListItemUpdates_item? item,
    double? purchase_unit_price,
    String? purchased_at,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    Subscription_GetListItemUpdates_getListItemUpdates_purchased_by?
        purchased_by,
    bool? is_purchased,
    Subscription_GetListItemUpdates_getListItemUpdates_created_by? created_by,
    String? created_at,
    Subscription_GetListItemUpdates_getListItemUpdates_attachment? attachment,
    bool? is_deleted,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item<TRes>
      get item =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item.stub(
              _res);

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<TRes>
      get purchased_by =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by
              .stub(_res);

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by<TRes>
      get created_by =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by
              .stub(_res);

  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment<TRes>
      get attachment =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment
              .stub(_res);
}

class Subscription_GetListItemUpdates_getListItemUpdates_item {
  Subscription_GetListItemUpdates_getListItemUpdates_item({
    required this.id,
    required this.isActive,
    this.isDefault,
    required this.name,
    required this.createdAt,
    this.related_workspace,
    required this.updatedAt,
    this.icon,
    this.$__typename = 'ItemEntity',
  });

  factory Subscription_GetListItemUpdates_getListItemUpdates_item.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$isActive = json['isActive'];
    final l$isDefault = json['isDefault'];
    final l$name = json['name'];
    final l$createdAt = json['createdAt'];
    final l$related_workspace = json['related_workspace'];
    final l$updatedAt = json['updatedAt'];
    final l$icon = json['icon'];
    final l$$__typename = json['__typename'];
    return Subscription_GetListItemUpdates_getListItemUpdates_item(
      id: (l$id as String),
      isActive: (l$isActive as bool),
      isDefault: (l$isDefault as bool?),
      name: (l$name as String),
      createdAt: (l$createdAt as String),
      related_workspace: (l$related_workspace as String?),
      updatedAt: (l$updatedAt as String),
      icon: (l$icon as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final bool isActive;

  final bool? isDefault;

  final String name;

  final String createdAt;

  final String? related_workspace;

  final String updatedAt;

  final String? icon;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isActive = isActive;
    _resultData['isActive'] = l$isActive;
    final l$isDefault = isDefault;
    _resultData['isDefault'] = l$isDefault;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$related_workspace = related_workspace;
    _resultData['related_workspace'] = l$related_workspace;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$icon = icon;
    _resultData['icon'] = l$icon;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$isActive = isActive;
    final l$isDefault = isDefault;
    final l$name = name;
    final l$createdAt = createdAt;
    final l$related_workspace = related_workspace;
    final l$updatedAt = updatedAt;
    final l$icon = icon;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$isActive,
      l$isDefault,
      l$name,
      l$createdAt,
      l$related_workspace,
      l$updatedAt,
      l$icon,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription_GetListItemUpdates_getListItemUpdates_item ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$isDefault = isDefault;
    final lOther$isDefault = other.isDefault;
    if (l$isDefault != lOther$isDefault) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$related_workspace = related_workspace;
    final lOther$related_workspace = other.related_workspace;
    if (l$related_workspace != lOther$related_workspace) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$icon = icon;
    final lOther$icon = other.icon;
    if (l$icon != lOther$icon) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Subscription_GetListItemUpdates_getListItemUpdates_item
    on Subscription_GetListItemUpdates_getListItemUpdates_item {
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item<
          Subscription_GetListItemUpdates_getListItemUpdates_item>
      get copyWith =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item<
    TRes> {
  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item(
    Subscription_GetListItemUpdates_getListItemUpdates_item instance,
    TRes Function(Subscription_GetListItemUpdates_getListItemUpdates_item) then,
  ) = _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_item;

  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_item;

  TRes call({
    String? id,
    bool? isActive,
    bool? isDefault,
    String? name,
    String? createdAt,
    String? related_workspace,
    String? updatedAt,
    String? icon,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_item<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item<TRes> {
  _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_item(
    this._instance,
    this._then,
  );

  final Subscription_GetListItemUpdates_getListItemUpdates_item _instance;

  final TRes Function(Subscription_GetListItemUpdates_getListItemUpdates_item)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? isDefault = _undefined,
    Object? name = _undefined,
    Object? createdAt = _undefined,
    Object? related_workspace = _undefined,
    Object? updatedAt = _undefined,
    Object? icon = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_GetListItemUpdates_getListItemUpdates_item(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        isActive: isActive == _undefined || isActive == null
            ? _instance.isActive
            : (isActive as bool),
        isDefault: isDefault == _undefined
            ? _instance.isDefault
            : (isDefault as bool?),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        related_workspace: related_workspace == _undefined
            ? _instance.related_workspace
            : (related_workspace as String?),
        updatedAt: updatedAt == _undefined || updatedAt == null
            ? _instance.updatedAt
            : (updatedAt as String),
        icon: icon == _undefined ? _instance.icon : (icon as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_item<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_item<TRes> {
  _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_item(
      this._res);

  TRes _res;

  call({
    String? id,
    bool? isActive,
    bool? isDefault,
    String? name,
    String? createdAt,
    String? related_workspace,
    String? updatedAt,
    String? icon,
    String? $__typename,
  }) =>
      _res;
}

class Subscription_GetListItemUpdates_getListItemUpdates_purchased_by {
  Subscription_GetListItemUpdates_getListItemUpdates_purchased_by({
    this.avatar,
    this.id,
    this.firstname,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Subscription_GetListItemUpdates_getListItemUpdates_purchased_by.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$id = json['id'];
    final l$firstname = json['firstname'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Subscription_GetListItemUpdates_getListItemUpdates_purchased_by(
      avatar: (l$avatar as String?),
      id: (l$id as String?),
      firstname: (l$firstname as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatar;

  final String? id;

  final String? firstname;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$avatar = avatar;
    final l$id = id;
    final l$firstname = firstname;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatar,
      l$id,
      l$firstname,
      l$lastname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription_GetListItemUpdates_getListItemUpdates_purchased_by ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (l$lastname != lOther$lastname) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by
    on Subscription_GetListItemUpdates_getListItemUpdates_purchased_by {
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<
          Subscription_GetListItemUpdates_getListItemUpdates_purchased_by>
      get copyWith =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<
    TRes> {
  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by(
    Subscription_GetListItemUpdates_getListItemUpdates_purchased_by instance,
    TRes Function(
            Subscription_GetListItemUpdates_getListItemUpdates_purchased_by)
        then,
  ) = _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by;

  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by;

  TRes call({
    String? avatar,
    String? id,
    String? firstname,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<
            TRes> {
  _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by(
    this._instance,
    this._then,
  );

  final Subscription_GetListItemUpdates_getListItemUpdates_purchased_by
      _instance;

  final TRes Function(
      Subscription_GetListItemUpdates_getListItemUpdates_purchased_by) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? id = _undefined,
    Object? firstname = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_GetListItemUpdates_getListItemUpdates_purchased_by(
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by<
            TRes> {
  _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_purchased_by(
      this._res);

  TRes _res;

  call({
    String? avatar,
    String? id,
    String? firstname,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}

class Subscription_GetListItemUpdates_getListItemUpdates_created_by {
  Subscription_GetListItemUpdates_getListItemUpdates_created_by({
    this.email,
    this.firstname,
    this.id,
    this.lastname,
    this.avatar,
    this.$__typename = 'Auth',
  });

  factory Subscription_GetListItemUpdates_getListItemUpdates_created_by.fromJson(
      Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$firstname = json['firstname'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$avatar = json['avatar'];
    final l$$__typename = json['__typename'];
    return Subscription_GetListItemUpdates_getListItemUpdates_created_by(
      email: (l$email as String?),
      firstname: (l$firstname as String?),
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      avatar: (l$avatar as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? email;

  final String? firstname;

  final String? id;

  final String? lastname;

  final String? avatar;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$email = email;
    _resultData['email'] = l$email;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$firstname = firstname;
    final l$id = id;
    final l$lastname = lastname;
    final l$avatar = avatar;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
      l$firstname,
      l$id,
      l$lastname,
      l$avatar,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription_GetListItemUpdates_getListItemUpdates_created_by ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (l$lastname != lOther$lastname) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Subscription_GetListItemUpdates_getListItemUpdates_created_by
    on Subscription_GetListItemUpdates_getListItemUpdates_created_by {
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by<
          Subscription_GetListItemUpdates_getListItemUpdates_created_by>
      get copyWith =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by<
    TRes> {
  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by(
    Subscription_GetListItemUpdates_getListItemUpdates_created_by instance,
    TRes Function(Subscription_GetListItemUpdates_getListItemUpdates_created_by)
        then,
  ) = _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_created_by;

  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_created_by;

  TRes call({
    String? email,
    String? firstname,
    String? id,
    String? lastname,
    String? avatar,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_created_by<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by<
            TRes> {
  _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_created_by(
    this._instance,
    this._then,
  );

  final Subscription_GetListItemUpdates_getListItemUpdates_created_by _instance;

  final TRes Function(
      Subscription_GetListItemUpdates_getListItemUpdates_created_by) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? avatar = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_GetListItemUpdates_getListItemUpdates_created_by(
        email: email == _undefined ? _instance.email : (email as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_created_by<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_created_by<
            TRes> {
  _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_created_by(
      this._res);

  TRes _res;

  call({
    String? email,
    String? firstname,
    String? id,
    String? lastname,
    String? avatar,
    String? $__typename,
  }) =>
      _res;
}

class Subscription_GetListItemUpdates_getListItemUpdates_attachment {
  Subscription_GetListItemUpdates_getListItemUpdates_attachment({
    this.description,
    this.image,
    this.$__typename = 'ListItemAttachmentResponse',
  });

  factory Subscription_GetListItemUpdates_getListItemUpdates_attachment.fromJson(
      Map<String, dynamic> json) {
    final l$description = json['description'];
    final l$image = json['image'];
    final l$$__typename = json['__typename'];
    return Subscription_GetListItemUpdates_getListItemUpdates_attachment(
      description: (l$description as String?),
      image: (l$image as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? description;

  final String? image;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$description = description;
    _resultData['description'] = l$description;
    final l$image = image;
    _resultData['image'] = l$image;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$description = description;
    final l$image = image;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$description,
      l$image,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription_GetListItemUpdates_getListItemUpdates_attachment ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (l$image != lOther$image) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Subscription_GetListItemUpdates_getListItemUpdates_attachment
    on Subscription_GetListItemUpdates_getListItemUpdates_attachment {
  CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment<
          Subscription_GetListItemUpdates_getListItemUpdates_attachment>
      get copyWith =>
          CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment<
    TRes> {
  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment(
    Subscription_GetListItemUpdates_getListItemUpdates_attachment instance,
    TRes Function(Subscription_GetListItemUpdates_getListItemUpdates_attachment)
        then,
  ) = _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_attachment;

  factory CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_attachment;

  TRes call({
    String? description,
    String? image,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_attachment<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment<
            TRes> {
  _CopyWithImpl_Subscription_GetListItemUpdates_getListItemUpdates_attachment(
    this._instance,
    this._then,
  );

  final Subscription_GetListItemUpdates_getListItemUpdates_attachment _instance;

  final TRes Function(
      Subscription_GetListItemUpdates_getListItemUpdates_attachment) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? description = _undefined,
    Object? image = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_GetListItemUpdates_getListItemUpdates_attachment(
        description: description == _undefined
            ? _instance.description
            : (description as String?),
        image: image == _undefined ? _instance.image : (image as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_attachment<
        TRes>
    implements
        CopyWith_Subscription_GetListItemUpdates_getListItemUpdates_attachment<
            TRes> {
  _CopyWithStubImpl_Subscription_GetListItemUpdates_getListItemUpdates_attachment(
      this._res);

  TRes _res;

  call({
    String? description,
    String? image,
    String? $__typename,
  }) =>
      _res;
}
