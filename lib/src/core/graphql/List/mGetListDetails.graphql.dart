// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Query_MGetListDetails {
  factory Variables_Query_MGetListDetails({required String listId}) =>
      Variables_Query_MGetListDetails._({
        r'listId': listId,
      });

  Variables_Query_MGetListDetails._(this._$data);

  factory Variables_Query_MGetListDetails.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    return Variables_Query_MGetListDetails._(result$data);
  }

  Map<String, dynamic> _$data;

  String get listId => (_$data['listId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listId = listId;
    result$data['listId'] = l$listId;
    return result$data;
  }

  CopyWith_Variables_Query_MGetListDetails<Variables_Query_MGetListDetails>
      get copyWith => CopyWith_Variables_Query_MGetListDetails(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Query_MGetListDetails ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$listId = listId;
    return Object.hashAll([l$listId]);
  }
}

abstract class CopyWith_Variables_Query_MGetListDetails<TRes> {
  factory CopyWith_Variables_Query_MGetListDetails(
    Variables_Query_MGetListDetails instance,
    TRes Function(Variables_Query_MGetListDetails) then,
  ) = _CopyWithImpl_Variables_Query_MGetListDetails;

  factory CopyWith_Variables_Query_MGetListDetails.stub(TRes res) =
      _CopyWithStubImpl_Variables_Query_MGetListDetails;

  TRes call({String? listId});
}

class _CopyWithImpl_Variables_Query_MGetListDetails<TRes>
    implements CopyWith_Variables_Query_MGetListDetails<TRes> {
  _CopyWithImpl_Variables_Query_MGetListDetails(
    this._instance,
    this._then,
  );

  final Variables_Query_MGetListDetails _instance;

  final TRes Function(Variables_Query_MGetListDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? listId = _undefined}) =>
      _then(Variables_Query_MGetListDetails._({
        ..._instance._$data,
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
      }));
}

class _CopyWithStubImpl_Variables_Query_MGetListDetails<TRes>
    implements CopyWith_Variables_Query_MGetListDetails<TRes> {
  _CopyWithStubImpl_Variables_Query_MGetListDetails(this._res);

  TRes _res;

  call({String? listId}) => _res;
}

class Query_MGetListDetails {
  Query_MGetListDetails({
    required this.mGetListDetails,
    this.$__typename = 'Query',
  });

  factory Query_MGetListDetails.fromJson(Map<String, dynamic> json) {
    final l$mGetListDetails = json['mGetListDetails'];
    final l$$__typename = json['__typename'];
    return Query_MGetListDetails(
      mGetListDetails: Query_MGetListDetails_mGetListDetails.fromJson(
          (l$mGetListDetails as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query_MGetListDetails_mGetListDetails mGetListDetails;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mGetListDetails = mGetListDetails;
    _resultData['mGetListDetails'] = l$mGetListDetails.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mGetListDetails = mGetListDetails;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mGetListDetails,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetListDetails || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mGetListDetails = mGetListDetails;
    final lOther$mGetListDetails = other.mGetListDetails;
    if (l$mGetListDetails != lOther$mGetListDetails) {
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

extension UtilityExtension_Query_MGetListDetails on Query_MGetListDetails {
  CopyWith_Query_MGetListDetails<Query_MGetListDetails> get copyWith =>
      CopyWith_Query_MGetListDetails(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Query_MGetListDetails<TRes> {
  factory CopyWith_Query_MGetListDetails(
    Query_MGetListDetails instance,
    TRes Function(Query_MGetListDetails) then,
  ) = _CopyWithImpl_Query_MGetListDetails;

  factory CopyWith_Query_MGetListDetails.stub(TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails;

  TRes call({
    Query_MGetListDetails_mGetListDetails? mGetListDetails,
    String? $__typename,
  });
  CopyWith_Query_MGetListDetails_mGetListDetails<TRes> get mGetListDetails;
}

class _CopyWithImpl_Query_MGetListDetails<TRes>
    implements CopyWith_Query_MGetListDetails<TRes> {
  _CopyWithImpl_Query_MGetListDetails(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails _instance;

  final TRes Function(Query_MGetListDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mGetListDetails = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetListDetails(
        mGetListDetails:
            mGetListDetails == _undefined || mGetListDetails == null
                ? _instance.mGetListDetails
                : (mGetListDetails as Query_MGetListDetails_mGetListDetails),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_MGetListDetails_mGetListDetails<TRes> get mGetListDetails {
    final local$mGetListDetails = _instance.mGetListDetails;
    return CopyWith_Query_MGetListDetails_mGetListDetails(
        local$mGetListDetails, (e) => call(mGetListDetails: e));
  }
}

class _CopyWithStubImpl_Query_MGetListDetails<TRes>
    implements CopyWith_Query_MGetListDetails<TRes> {
  _CopyWithStubImpl_Query_MGetListDetails(this._res);

  TRes _res;

  call({
    Query_MGetListDetails_mGetListDetails? mGetListDetails,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_MGetListDetails_mGetListDetails<TRes> get mGetListDetails =>
      CopyWith_Query_MGetListDetails_mGetListDetails.stub(_res);
}

const documentNodeQueryMGetListDetails = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'MGetListDetails'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'listId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mGetListDetails'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'listId'),
            value: VariableNode(name: NameNode(value: 'listId')),
          )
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
            name: NameNode(value: 'name'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'progress'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'guest_users'),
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
            name: NameNode(value: 'isActive'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'itemCount'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'itemsBought'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'items'),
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
Query_MGetListDetails _parserFn_Query_MGetListDetails(
        Map<String, dynamic> data) =>
    Query_MGetListDetails.fromJson(data);
typedef OnQueryComplete_Query_MGetListDetails = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query_MGetListDetails?,
);

class Options_Query_MGetListDetails
    extends graphql.QueryOptions<Query_MGetListDetails> {
  Options_Query_MGetListDetails({
    String? operationName,
    required Variables_Query_MGetListDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_MGetListDetails? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete_Query_MGetListDetails? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          pollInterval: pollInterval,
          context: context,
          onComplete: onComplete == null
              ? null
              : (data) => onComplete(
                    data,
                    data == null ? null : _parserFn_Query_MGetListDetails(data),
                  ),
          onError: onError,
          document: documentNodeQueryMGetListDetails,
          parserFn: _parserFn_Query_MGetListDetails,
        );

  final OnQueryComplete_Query_MGetListDetails? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions_Query_MGetListDetails
    extends graphql.WatchQueryOptions<Query_MGetListDetails> {
  WatchOptions_Query_MGetListDetails({
    String? operationName,
    required Variables_Query_MGetListDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_MGetListDetails? typedOptimisticResult,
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
          document: documentNodeQueryMGetListDetails,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Query_MGetListDetails,
        );
}

class FetchMoreOptions_Query_MGetListDetails extends graphql.FetchMoreOptions {
  FetchMoreOptions_Query_MGetListDetails({
    required graphql.UpdateQuery updateQuery,
    required Variables_Query_MGetListDetails variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryMGetListDetails,
        );
}

extension ClientExtension_Query_MGetListDetails on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query_MGetListDetails>> query_MGetListDetails(
          Options_Query_MGetListDetails options) async =>
      await this.query(options);
  graphql.ObservableQuery<Query_MGetListDetails> watchQuery_MGetListDetails(
          WatchOptions_Query_MGetListDetails options) =>
      this.watchQuery(options);
  void writeQuery_MGetListDetails({
    required Query_MGetListDetails data,
    required Variables_Query_MGetListDetails variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryMGetListDetails),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query_MGetListDetails? readQuery_MGetListDetails({
    required Variables_Query_MGetListDetails variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation:
            graphql.Operation(document: documentNodeQueryMGetListDetails),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query_MGetListDetails.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query_MGetListDetails> useQuery_MGetListDetails(
        Options_Query_MGetListDetails options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query_MGetListDetails> useWatchQuery_MGetListDetails(
        WatchOptions_Query_MGetListDetails options) =>
    graphql_flutter.useWatchQuery(options);

class Query_MGetListDetails_Widget
    extends graphql_flutter.Query<Query_MGetListDetails> {
  Query_MGetListDetails_Widget({
    widgets.Key? key,
    required Options_Query_MGetListDetails options,
    required graphql_flutter.QueryBuilder<Query_MGetListDetails> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query_MGetListDetails_mGetListDetails {
  Query_MGetListDetails_mGetListDetails({
    required this.id,
    required this.name,
    required this.progress,
    this.guest_users,
    required this.isActive,
    required this.itemCount,
    required this.itemsBought,
    required this.items,
    this.$__typename = 'ListEntity',
  });

  factory Query_MGetListDetails_mGetListDetails.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$progress = json['progress'];
    final l$guest_users = json['guest_users'];
    final l$isActive = json['isActive'];
    final l$itemCount = json['itemCount'];
    final l$itemsBought = json['itemsBought'];
    final l$items = json['items'];
    final l$$__typename = json['__typename'];
    return Query_MGetListDetails_mGetListDetails(
      id: (l$id as String),
      name: (l$name as String),
      progress: (l$progress as num).toDouble(),
      guest_users: (l$guest_users as List<dynamic>?)
          ?.map((e) =>
              Query_MGetListDetails_mGetListDetails_guest_users.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      isActive: (l$isActive as bool),
      itemCount: (l$itemCount as num).toDouble(),
      itemsBought: (l$itemsBought as num).toDouble(),
      items: (l$items as List<dynamic>)
          .map((e) => Query_MGetListDetails_mGetListDetails_items.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final double progress;

  final List<Query_MGetListDetails_mGetListDetails_guest_users>? guest_users;

  final bool isActive;

  final double itemCount;

  final double itemsBought;

  final List<Query_MGetListDetails_mGetListDetails_items> items;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$progress = progress;
    _resultData['progress'] = l$progress;
    final l$guest_users = guest_users;
    _resultData['guest_users'] = l$guest_users?.map((e) => e.toJson()).toList();
    final l$isActive = isActive;
    _resultData['isActive'] = l$isActive;
    final l$itemCount = itemCount;
    _resultData['itemCount'] = l$itemCount;
    final l$itemsBought = itemsBought;
    _resultData['itemsBought'] = l$itemsBought;
    final l$items = items;
    _resultData['items'] = l$items.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$progress = progress;
    final l$guest_users = guest_users;
    final l$isActive = isActive;
    final l$itemCount = itemCount;
    final l$itemsBought = itemsBought;
    final l$items = items;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$progress,
      l$guest_users == null
          ? null
          : Object.hashAll(l$guest_users.map((v) => v)),
      l$isActive,
      l$itemCount,
      l$itemsBought,
      Object.hashAll(l$items.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetListDetails_mGetListDetails ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$progress = progress;
    final lOther$progress = other.progress;
    if (l$progress != lOther$progress) {
      return false;
    }
    final l$guest_users = guest_users;
    final lOther$guest_users = other.guest_users;
    if (l$guest_users != null && lOther$guest_users != null) {
      if (l$guest_users.length != lOther$guest_users.length) {
        return false;
      }
      for (int i = 0; i < l$guest_users.length; i++) {
        final l$guest_users$entry = l$guest_users[i];
        final lOther$guest_users$entry = lOther$guest_users[i];
        if (l$guest_users$entry != lOther$guest_users$entry) {
          return false;
        }
      }
    } else if (l$guest_users != lOther$guest_users) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$itemCount = itemCount;
    final lOther$itemCount = other.itemCount;
    if (l$itemCount != lOther$itemCount) {
      return false;
    }
    final l$itemsBought = itemsBought;
    final lOther$itemsBought = other.itemsBought;
    if (l$itemsBought != lOther$itemsBought) {
      return false;
    }
    final l$items = items;
    final lOther$items = other.items;
    if (l$items.length != lOther$items.length) {
      return false;
    }
    for (int i = 0; i < l$items.length; i++) {
      final l$items$entry = l$items[i];
      final lOther$items$entry = lOther$items[i];
      if (l$items$entry != lOther$items$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Query_MGetListDetails_mGetListDetails
    on Query_MGetListDetails_mGetListDetails {
  CopyWith_Query_MGetListDetails_mGetListDetails<
          Query_MGetListDetails_mGetListDetails>
      get copyWith => CopyWith_Query_MGetListDetails_mGetListDetails(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetListDetails_mGetListDetails<TRes> {
  factory CopyWith_Query_MGetListDetails_mGetListDetails(
    Query_MGetListDetails_mGetListDetails instance,
    TRes Function(Query_MGetListDetails_mGetListDetails) then,
  ) = _CopyWithImpl_Query_MGetListDetails_mGetListDetails;

  factory CopyWith_Query_MGetListDetails_mGetListDetails.stub(TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails;

  TRes call({
    String? id,
    String? name,
    double? progress,
    List<Query_MGetListDetails_mGetListDetails_guest_users>? guest_users,
    bool? isActive,
    double? itemCount,
    double? itemsBought,
    List<Query_MGetListDetails_mGetListDetails_items>? items,
    String? $__typename,
  });
  TRes guest_users(
      Iterable<Query_MGetListDetails_mGetListDetails_guest_users>? Function(
              Iterable<
                  CopyWith_Query_MGetListDetails_mGetListDetails_guest_users<
                      Query_MGetListDetails_mGetListDetails_guest_users>>?)
          _fn);
  TRes items(
      Iterable<Query_MGetListDetails_mGetListDetails_items> Function(
              Iterable<
                  CopyWith_Query_MGetListDetails_mGetListDetails_items<
                      Query_MGetListDetails_mGetListDetails_items>>)
          _fn);
}

class _CopyWithImpl_Query_MGetListDetails_mGetListDetails<TRes>
    implements CopyWith_Query_MGetListDetails_mGetListDetails<TRes> {
  _CopyWithImpl_Query_MGetListDetails_mGetListDetails(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails_mGetListDetails _instance;

  final TRes Function(Query_MGetListDetails_mGetListDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? progress = _undefined,
    Object? guest_users = _undefined,
    Object? isActive = _undefined,
    Object? itemCount = _undefined,
    Object? itemsBought = _undefined,
    Object? items = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetListDetails_mGetListDetails(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        progress: progress == _undefined || progress == null
            ? _instance.progress
            : (progress as double),
        guest_users: guest_users == _undefined
            ? _instance.guest_users
            : (guest_users
                as List<Query_MGetListDetails_mGetListDetails_guest_users>?),
        isActive: isActive == _undefined || isActive == null
            ? _instance.isActive
            : (isActive as bool),
        itemCount: itemCount == _undefined || itemCount == null
            ? _instance.itemCount
            : (itemCount as double),
        itemsBought: itemsBought == _undefined || itemsBought == null
            ? _instance.itemsBought
            : (itemsBought as double),
        items: items == _undefined || items == null
            ? _instance.items
            : (items as List<Query_MGetListDetails_mGetListDetails_items>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes guest_users(
          Iterable<Query_MGetListDetails_mGetListDetails_guest_users>? Function(
                  Iterable<
                      CopyWith_Query_MGetListDetails_mGetListDetails_guest_users<
                          Query_MGetListDetails_mGetListDetails_guest_users>>?)
              _fn) =>
      call(
          guest_users: _fn(_instance.guest_users?.map(
              (e) => CopyWith_Query_MGetListDetails_mGetListDetails_guest_users(
                    e,
                    (i) => i,
                  )))?.toList());

  TRes items(
          Iterable<Query_MGetListDetails_mGetListDetails_items> Function(
                  Iterable<
                      CopyWith_Query_MGetListDetails_mGetListDetails_items<
                          Query_MGetListDetails_mGetListDetails_items>>)
              _fn) =>
      call(
          items: _fn(_instance.items
              .map((e) => CopyWith_Query_MGetListDetails_mGetListDetails_items(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails<TRes>
    implements CopyWith_Query_MGetListDetails_mGetListDetails<TRes> {
  _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    double? progress,
    List<Query_MGetListDetails_mGetListDetails_guest_users>? guest_users,
    bool? isActive,
    double? itemCount,
    double? itemsBought,
    List<Query_MGetListDetails_mGetListDetails_items>? items,
    String? $__typename,
  }) =>
      _res;

  guest_users(_fn) => _res;

  items(_fn) => _res;
}

class Query_MGetListDetails_mGetListDetails_guest_users {
  Query_MGetListDetails_mGetListDetails_guest_users({
    this.id,
    this.firstname,
    this.lastname,
    this.avatar,
    this.$__typename = 'Auth',
  });

  factory Query_MGetListDetails_mGetListDetails_guest_users.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$firstname = json['firstname'];
    final l$lastname = json['lastname'];
    final l$avatar = json['avatar'];
    final l$$__typename = json['__typename'];
    return Query_MGetListDetails_mGetListDetails_guest_users(
      id: (l$id as String?),
      firstname: (l$firstname as String?),
      lastname: (l$lastname as String?),
      avatar: (l$avatar as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? firstname;

  final String? lastname;

  final String? avatar;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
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
    final l$id = id;
    final l$firstname = firstname;
    final l$lastname = lastname;
    final l$avatar = avatar;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstname,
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
    if (other is! Query_MGetListDetails_mGetListDetails_guest_users ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension_Query_MGetListDetails_mGetListDetails_guest_users
    on Query_MGetListDetails_mGetListDetails_guest_users {
  CopyWith_Query_MGetListDetails_mGetListDetails_guest_users<
          Query_MGetListDetails_mGetListDetails_guest_users>
      get copyWith =>
          CopyWith_Query_MGetListDetails_mGetListDetails_guest_users(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetListDetails_mGetListDetails_guest_users<
    TRes> {
  factory CopyWith_Query_MGetListDetails_mGetListDetails_guest_users(
    Query_MGetListDetails_mGetListDetails_guest_users instance,
    TRes Function(Query_MGetListDetails_mGetListDetails_guest_users) then,
  ) = _CopyWithImpl_Query_MGetListDetails_mGetListDetails_guest_users;

  factory CopyWith_Query_MGetListDetails_mGetListDetails_guest_users.stub(
          TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_guest_users;

  TRes call({
    String? id,
    String? firstname,
    String? lastname,
    String? avatar,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_MGetListDetails_mGetListDetails_guest_users<TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_guest_users<TRes> {
  _CopyWithImpl_Query_MGetListDetails_mGetListDetails_guest_users(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails_mGetListDetails_guest_users _instance;

  final TRes Function(Query_MGetListDetails_mGetListDetails_guest_users) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstname = _undefined,
    Object? lastname = _undefined,
    Object? avatar = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetListDetails_mGetListDetails_guest_users(
        id: id == _undefined ? _instance.id : (id as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_guest_users<TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_guest_users<TRes> {
  _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_guest_users(
      this._res);

  TRes _res;

  call({
    String? id,
    String? firstname,
    String? lastname,
    String? avatar,
    String? $__typename,
  }) =>
      _res;
}

class Query_MGetListDetails_mGetListDetails_items {
  Query_MGetListDetails_mGetListDetails_items({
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
    this.$__typename = 'ListItem',
  });

  factory Query_MGetListDetails_mGetListDetails_items.fromJson(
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
    final l$$__typename = json['__typename'];
    return Query_MGetListDetails_mGetListDetails_items(
      id: (l$id as String),
      item: Query_MGetListDetails_mGetListDetails_items_item.fromJson(
          (l$item as Map<String, dynamic>)),
      purchase_unit_price: (l$purchase_unit_price as num?)?.toDouble(),
      purchased_at: l$purchased_at == null
          ? null
          : DateTime.parse((l$purchased_at as String)),
      quantity: (l$quantity as num?)?.toDouble(),
      quantityType: l$quantityType == null
          ? null
          : fromJson_Enum_QuantityType((l$quantityType as String)),
      unitPrice: (l$unitPrice as num?)?.toDouble(),
      purchased_by: l$purchased_by == null
          ? null
          : Query_MGetListDetails_mGetListDetails_items_purchased_by.fromJson(
              (l$purchased_by as Map<String, dynamic>)),
      is_purchased: (l$is_purchased as bool?),
      created_by: l$created_by == null
          ? null
          : Query_MGetListDetails_mGetListDetails_items_created_by.fromJson(
              (l$created_by as Map<String, dynamic>)),
      created_at: l$created_at == null
          ? null
          : DateTime.parse((l$created_at as String)),
      attachment: l$attachment == null
          ? null
          : Query_MGetListDetails_mGetListDetails_items_attachment.fromJson(
              (l$attachment as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Query_MGetListDetails_mGetListDetails_items_item item;

  final double? purchase_unit_price;

  final DateTime? purchased_at;

  final double? quantity;

  final Enum_QuantityType? quantityType;

  final double? unitPrice;

  final Query_MGetListDetails_mGetListDetails_items_purchased_by? purchased_by;

  final bool? is_purchased;

  final Query_MGetListDetails_mGetListDetails_items_created_by? created_by;

  final DateTime? created_at;

  final Query_MGetListDetails_mGetListDetails_items_attachment? attachment;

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
    _resultData['purchased_at'] = l$purchased_at?.toIso8601String();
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
    _resultData['created_at'] = l$created_at?.toIso8601String();
    final l$attachment = attachment;
    _resultData['attachment'] = l$attachment?.toJson();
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
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetListDetails_mGetListDetails_items ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Query_MGetListDetails_mGetListDetails_items
    on Query_MGetListDetails_mGetListDetails_items {
  CopyWith_Query_MGetListDetails_mGetListDetails_items<
          Query_MGetListDetails_mGetListDetails_items>
      get copyWith => CopyWith_Query_MGetListDetails_mGetListDetails_items(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetListDetails_mGetListDetails_items<TRes> {
  factory CopyWith_Query_MGetListDetails_mGetListDetails_items(
    Query_MGetListDetails_mGetListDetails_items instance,
    TRes Function(Query_MGetListDetails_mGetListDetails_items) then,
  ) = _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items;

  factory CopyWith_Query_MGetListDetails_mGetListDetails_items.stub(TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items;

  TRes call({
    String? id,
    Query_MGetListDetails_mGetListDetails_items_item? item,
    double? purchase_unit_price,
    DateTime? purchased_at,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    Query_MGetListDetails_mGetListDetails_items_purchased_by? purchased_by,
    bool? is_purchased,
    Query_MGetListDetails_mGetListDetails_items_created_by? created_by,
    DateTime? created_at,
    Query_MGetListDetails_mGetListDetails_items_attachment? attachment,
    String? $__typename,
  });
  CopyWith_Query_MGetListDetails_mGetListDetails_items_item<TRes> get item;
  CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by<TRes>
      get purchased_by;
  CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by<TRes>
      get created_by;
  CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment<TRes>
      get attachment;
}

class _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items<TRes>
    implements CopyWith_Query_MGetListDetails_mGetListDetails_items<TRes> {
  _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails_mGetListDetails_items _instance;

  final TRes Function(Query_MGetListDetails_mGetListDetails_items) _then;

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
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetListDetails_mGetListDetails_items(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        item: item == _undefined || item == null
            ? _instance.item
            : (item as Query_MGetListDetails_mGetListDetails_items_item),
        purchase_unit_price: purchase_unit_price == _undefined
            ? _instance.purchase_unit_price
            : (purchase_unit_price as double?),
        purchased_at: purchased_at == _undefined
            ? _instance.purchased_at
            : (purchased_at as DateTime?),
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
                as Query_MGetListDetails_mGetListDetails_items_purchased_by?),
        is_purchased: is_purchased == _undefined
            ? _instance.is_purchased
            : (is_purchased as bool?),
        created_by: created_by == _undefined
            ? _instance.created_by
            : (created_by
                as Query_MGetListDetails_mGetListDetails_items_created_by?),
        created_at: created_at == _undefined
            ? _instance.created_at
            : (created_at as DateTime?),
        attachment: attachment == _undefined
            ? _instance.attachment
            : (attachment
                as Query_MGetListDetails_mGetListDetails_items_attachment?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_MGetListDetails_mGetListDetails_items_item<TRes> get item {
    final local$item = _instance.item;
    return CopyWith_Query_MGetListDetails_mGetListDetails_items_item(
        local$item, (e) => call(item: e));
  }

  CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by<TRes>
      get purchased_by {
    final local$purchased_by = _instance.purchased_by;
    return local$purchased_by == null
        ? CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by
            .stub(_then(_instance))
        : CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by(
            local$purchased_by, (e) => call(purchased_by: e));
  }

  CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by<TRes>
      get created_by {
    final local$created_by = _instance.created_by;
    return local$created_by == null
        ? CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by.stub(
            _then(_instance))
        : CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by(
            local$created_by, (e) => call(created_by: e));
  }

  CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment<TRes>
      get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment.stub(
            _then(_instance))
        : CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment(
            local$attachment, (e) => call(attachment: e));
  }
}

class _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items<TRes>
    implements CopyWith_Query_MGetListDetails_mGetListDetails_items<TRes> {
  _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items(this._res);

  TRes _res;

  call({
    String? id,
    Query_MGetListDetails_mGetListDetails_items_item? item,
    double? purchase_unit_price,
    DateTime? purchased_at,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    Query_MGetListDetails_mGetListDetails_items_purchased_by? purchased_by,
    bool? is_purchased,
    Query_MGetListDetails_mGetListDetails_items_created_by? created_by,
    DateTime? created_at,
    Query_MGetListDetails_mGetListDetails_items_attachment? attachment,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_MGetListDetails_mGetListDetails_items_item<TRes> get item =>
      CopyWith_Query_MGetListDetails_mGetListDetails_items_item.stub(_res);

  CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by<TRes>
      get purchased_by =>
          CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by
              .stub(_res);

  CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by<TRes>
      get created_by =>
          CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by.stub(
              _res);

  CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment<TRes>
      get attachment =>
          CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment.stub(
              _res);
}

class Query_MGetListDetails_mGetListDetails_items_item {
  Query_MGetListDetails_mGetListDetails_items_item({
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

  factory Query_MGetListDetails_mGetListDetails_items_item.fromJson(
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
    return Query_MGetListDetails_mGetListDetails_items_item(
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
    if (other is! Query_MGetListDetails_mGetListDetails_items_item ||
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

extension UtilityExtension_Query_MGetListDetails_mGetListDetails_items_item
    on Query_MGetListDetails_mGetListDetails_items_item {
  CopyWith_Query_MGetListDetails_mGetListDetails_items_item<
          Query_MGetListDetails_mGetListDetails_items_item>
      get copyWith => CopyWith_Query_MGetListDetails_mGetListDetails_items_item(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetListDetails_mGetListDetails_items_item<TRes> {
  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_item(
    Query_MGetListDetails_mGetListDetails_items_item instance,
    TRes Function(Query_MGetListDetails_mGetListDetails_items_item) then,
  ) = _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_item;

  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_item.stub(
          TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_item;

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

class _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_item<TRes>
    implements CopyWith_Query_MGetListDetails_mGetListDetails_items_item<TRes> {
  _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_item(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails_mGetListDetails_items_item _instance;

  final TRes Function(Query_MGetListDetails_mGetListDetails_items_item) _then;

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
      _then(Query_MGetListDetails_mGetListDetails_items_item(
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

class _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_item<TRes>
    implements CopyWith_Query_MGetListDetails_mGetListDetails_items_item<TRes> {
  _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_item(this._res);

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

class Query_MGetListDetails_mGetListDetails_items_purchased_by {
  Query_MGetListDetails_mGetListDetails_items_purchased_by({
    this.avatar,
    this.firstname,
    this.id,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Query_MGetListDetails_mGetListDetails_items_purchased_by.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$firstname = json['firstname'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Query_MGetListDetails_mGetListDetails_items_purchased_by(
      avatar: (l$avatar as String?),
      firstname: (l$firstname as String?),
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatar;

  final String? firstname;

  final String? id;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$avatar = avatar;
    final l$firstname = firstname;
    final l$id = id;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatar,
      l$firstname,
      l$id,
      l$lastname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetListDetails_mGetListDetails_items_purchased_by ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Query_MGetListDetails_mGetListDetails_items_purchased_by
    on Query_MGetListDetails_mGetListDetails_items_purchased_by {
  CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by<
          Query_MGetListDetails_mGetListDetails_items_purchased_by>
      get copyWith =>
          CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by<
    TRes> {
  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by(
    Query_MGetListDetails_mGetListDetails_items_purchased_by instance,
    TRes Function(Query_MGetListDetails_mGetListDetails_items_purchased_by)
        then,
  ) = _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_purchased_by;

  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by.stub(
          TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_purchased_by;

  TRes call({
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_purchased_by<
        TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by<
            TRes> {
  _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_purchased_by(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails_mGetListDetails_items_purchased_by _instance;

  final TRes Function(Query_MGetListDetails_mGetListDetails_items_purchased_by)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetListDetails_mGetListDetails_items_purchased_by(
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_purchased_by<
        TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_items_purchased_by<
            TRes> {
  _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_purchased_by(
      this._res);

  TRes _res;

  call({
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}

class Query_MGetListDetails_mGetListDetails_items_created_by {
  Query_MGetListDetails_mGetListDetails_items_created_by({
    this.email,
    this.firstname,
    this.id,
    this.lastname,
    this.avatar,
    this.$__typename = 'Auth',
  });

  factory Query_MGetListDetails_mGetListDetails_items_created_by.fromJson(
      Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$firstname = json['firstname'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$avatar = json['avatar'];
    final l$$__typename = json['__typename'];
    return Query_MGetListDetails_mGetListDetails_items_created_by(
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
    if (other is! Query_MGetListDetails_mGetListDetails_items_created_by ||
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

extension UtilityExtension_Query_MGetListDetails_mGetListDetails_items_created_by
    on Query_MGetListDetails_mGetListDetails_items_created_by {
  CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by<
          Query_MGetListDetails_mGetListDetails_items_created_by>
      get copyWith =>
          CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by<
    TRes> {
  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by(
    Query_MGetListDetails_mGetListDetails_items_created_by instance,
    TRes Function(Query_MGetListDetails_mGetListDetails_items_created_by) then,
  ) = _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_created_by;

  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by.stub(
          TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_created_by;

  TRes call({
    String? email,
    String? firstname,
    String? id,
    String? lastname,
    String? avatar,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_created_by<TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by<TRes> {
  _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_created_by(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails_mGetListDetails_items_created_by _instance;

  final TRes Function(Query_MGetListDetails_mGetListDetails_items_created_by)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? avatar = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetListDetails_mGetListDetails_items_created_by(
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

class _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_created_by<
        TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_items_created_by<TRes> {
  _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_created_by(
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

class Query_MGetListDetails_mGetListDetails_items_attachment {
  Query_MGetListDetails_mGetListDetails_items_attachment({
    this.description,
    this.image,
    this.$__typename = 'ListItemAttachment',
  });

  factory Query_MGetListDetails_mGetListDetails_items_attachment.fromJson(
      Map<String, dynamic> json) {
    final l$description = json['description'];
    final l$image = json['image'];
    final l$$__typename = json['__typename'];
    return Query_MGetListDetails_mGetListDetails_items_attachment(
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
    if (other is! Query_MGetListDetails_mGetListDetails_items_attachment ||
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

extension UtilityExtension_Query_MGetListDetails_mGetListDetails_items_attachment
    on Query_MGetListDetails_mGetListDetails_items_attachment {
  CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment<
          Query_MGetListDetails_mGetListDetails_items_attachment>
      get copyWith =>
          CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment<
    TRes> {
  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment(
    Query_MGetListDetails_mGetListDetails_items_attachment instance,
    TRes Function(Query_MGetListDetails_mGetListDetails_items_attachment) then,
  ) = _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_attachment;

  factory CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment.stub(
          TRes res) =
      _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_attachment;

  TRes call({
    String? description,
    String? image,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_attachment<TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment<TRes> {
  _CopyWithImpl_Query_MGetListDetails_mGetListDetails_items_attachment(
    this._instance,
    this._then,
  );

  final Query_MGetListDetails_mGetListDetails_items_attachment _instance;

  final TRes Function(Query_MGetListDetails_mGetListDetails_items_attachment)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? description = _undefined,
    Object? image = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetListDetails_mGetListDetails_items_attachment(
        description: description == _undefined
            ? _instance.description
            : (description as String?),
        image: image == _undefined ? _instance.image : (image as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_attachment<
        TRes>
    implements
        CopyWith_Query_MGetListDetails_mGetListDetails_items_attachment<TRes> {
  _CopyWithStubImpl_Query_MGetListDetails_mGetListDetails_items_attachment(
      this._res);

  TRes _res;

  call({
    String? description,
    String? image,
    String? $__typename,
  }) =>
      _res;
}
