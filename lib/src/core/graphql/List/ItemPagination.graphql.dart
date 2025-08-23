// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Query_ItemPagination {
  factory Variables_Query_ItemPagination(
          {required Input_PaginateItemInput args}) =>
      Variables_Query_ItemPagination._({
        r'args': args,
      });

  Variables_Query_ItemPagination._(this._$data);

  factory Variables_Query_ItemPagination.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$args = data['args'];
    result$data['args'] =
        Input_PaginateItemInput.fromJson((l$args as Map<String, dynamic>));
    return Variables_Query_ItemPagination._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_PaginateItemInput get args =>
      (_$data['args'] as Input_PaginateItemInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$args = args;
    result$data['args'] = l$args.toJson();
    return result$data;
  }

  CopyWith_Variables_Query_ItemPagination<Variables_Query_ItemPagination>
      get copyWith => CopyWith_Variables_Query_ItemPagination(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Query_ItemPagination ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$args = args;
    final lOther$args = other.args;
    if (l$args != lOther$args) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$args = args;
    return Object.hashAll([l$args]);
  }
}

abstract class CopyWith_Variables_Query_ItemPagination<TRes> {
  factory CopyWith_Variables_Query_ItemPagination(
    Variables_Query_ItemPagination instance,
    TRes Function(Variables_Query_ItemPagination) then,
  ) = _CopyWithImpl_Variables_Query_ItemPagination;

  factory CopyWith_Variables_Query_ItemPagination.stub(TRes res) =
      _CopyWithStubImpl_Variables_Query_ItemPagination;

  TRes call({Input_PaginateItemInput? args});
}

class _CopyWithImpl_Variables_Query_ItemPagination<TRes>
    implements CopyWith_Variables_Query_ItemPagination<TRes> {
  _CopyWithImpl_Variables_Query_ItemPagination(
    this._instance,
    this._then,
  );

  final Variables_Query_ItemPagination _instance;

  final TRes Function(Variables_Query_ItemPagination) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? args = _undefined}) =>
      _then(Variables_Query_ItemPagination._({
        ..._instance._$data,
        if (args != _undefined && args != null)
          'args': (args as Input_PaginateItemInput),
      }));
}

class _CopyWithStubImpl_Variables_Query_ItemPagination<TRes>
    implements CopyWith_Variables_Query_ItemPagination<TRes> {
  _CopyWithStubImpl_Variables_Query_ItemPagination(this._res);

  TRes _res;

  call({Input_PaginateItemInput? args}) => _res;
}

class Query_ItemPagination {
  Query_ItemPagination({
    required this.ItemPagination,
    this.$__typename = 'Query',
  });

  factory Query_ItemPagination.fromJson(Map<String, dynamic> json) {
    final l$ItemPagination = json['ItemPagination'];
    final l$$__typename = json['__typename'];
    return Query_ItemPagination(
      ItemPagination: Query_ItemPagination_ItemPagination.fromJson(
          (l$ItemPagination as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query_ItemPagination_ItemPagination ItemPagination;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$ItemPagination = ItemPagination;
    _resultData['ItemPagination'] = l$ItemPagination.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$ItemPagination = ItemPagination;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$ItemPagination,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_ItemPagination || runtimeType != other.runtimeType) {
      return false;
    }
    final l$ItemPagination = ItemPagination;
    final lOther$ItemPagination = other.ItemPagination;
    if (l$ItemPagination != lOther$ItemPagination) {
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

extension UtilityExtension_Query_ItemPagination on Query_ItemPagination {
  CopyWith_Query_ItemPagination<Query_ItemPagination> get copyWith =>
      CopyWith_Query_ItemPagination(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Query_ItemPagination<TRes> {
  factory CopyWith_Query_ItemPagination(
    Query_ItemPagination instance,
    TRes Function(Query_ItemPagination) then,
  ) = _CopyWithImpl_Query_ItemPagination;

  factory CopyWith_Query_ItemPagination.stub(TRes res) =
      _CopyWithStubImpl_Query_ItemPagination;

  TRes call({
    Query_ItemPagination_ItemPagination? ItemPagination,
    String? $__typename,
  });
  CopyWith_Query_ItemPagination_ItemPagination<TRes> get ItemPagination;
}

class _CopyWithImpl_Query_ItemPagination<TRes>
    implements CopyWith_Query_ItemPagination<TRes> {
  _CopyWithImpl_Query_ItemPagination(
    this._instance,
    this._then,
  );

  final Query_ItemPagination _instance;

  final TRes Function(Query_ItemPagination) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? ItemPagination = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_ItemPagination(
        ItemPagination: ItemPagination == _undefined || ItemPagination == null
            ? _instance.ItemPagination
            : (ItemPagination as Query_ItemPagination_ItemPagination),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_ItemPagination_ItemPagination<TRes> get ItemPagination {
    final local$ItemPagination = _instance.ItemPagination;
    return CopyWith_Query_ItemPagination_ItemPagination(
        local$ItemPagination, (e) => call(ItemPagination: e));
  }
}

class _CopyWithStubImpl_Query_ItemPagination<TRes>
    implements CopyWith_Query_ItemPagination<TRes> {
  _CopyWithStubImpl_Query_ItemPagination(this._res);

  TRes _res;

  call({
    Query_ItemPagination_ItemPagination? ItemPagination,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_ItemPagination_ItemPagination<TRes> get ItemPagination =>
      CopyWith_Query_ItemPagination_ItemPagination.stub(_res);
}

const documentNodeQueryItemPagination = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'ItemPagination'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'args')),
        type: NamedTypeNode(
          name: NameNode(value: 'PaginateItemInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'ItemPagination'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'args'),
            value: VariableNode(name: NameNode(value: 'args')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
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
            name: NameNode(value: 'pagination'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'endIndex'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'lastPage'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'length'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'page'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'size'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'startIndex'),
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
]);
Query_ItemPagination _parserFn_Query_ItemPagination(
        Map<String, dynamic> data) =>
    Query_ItemPagination.fromJson(data);
typedef OnQueryComplete_Query_ItemPagination = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query_ItemPagination?,
);

class Options_Query_ItemPagination
    extends graphql.QueryOptions<Query_ItemPagination> {
  Options_Query_ItemPagination({
    String? operationName,
    required Variables_Query_ItemPagination variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_ItemPagination? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete_Query_ItemPagination? onComplete,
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
                    data == null ? null : _parserFn_Query_ItemPagination(data),
                  ),
          onError: onError,
          document: documentNodeQueryItemPagination,
          parserFn: _parserFn_Query_ItemPagination,
        );

  final OnQueryComplete_Query_ItemPagination? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions_Query_ItemPagination
    extends graphql.WatchQueryOptions<Query_ItemPagination> {
  WatchOptions_Query_ItemPagination({
    String? operationName,
    required Variables_Query_ItemPagination variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_ItemPagination? typedOptimisticResult,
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
          document: documentNodeQueryItemPagination,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Query_ItemPagination,
        );
}

class FetchMoreOptions_Query_ItemPagination extends graphql.FetchMoreOptions {
  FetchMoreOptions_Query_ItemPagination({
    required graphql.UpdateQuery updateQuery,
    required Variables_Query_ItemPagination variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryItemPagination,
        );
}

extension ClientExtension_Query_ItemPagination on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query_ItemPagination>> query_ItemPagination(
          Options_Query_ItemPagination options) async =>
      await this.query(options);
  graphql.ObservableQuery<Query_ItemPagination> watchQuery_ItemPagination(
          WatchOptions_Query_ItemPagination options) =>
      this.watchQuery(options);
  void writeQuery_ItemPagination({
    required Query_ItemPagination data,
    required Variables_Query_ItemPagination variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryItemPagination),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query_ItemPagination? readQuery_ItemPagination({
    required Variables_Query_ItemPagination variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryItemPagination),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query_ItemPagination.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query_ItemPagination> useQuery_ItemPagination(
        Options_Query_ItemPagination options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query_ItemPagination> useWatchQuery_ItemPagination(
        WatchOptions_Query_ItemPagination options) =>
    graphql_flutter.useWatchQuery(options);

class Query_ItemPagination_Widget
    extends graphql_flutter.Query<Query_ItemPagination> {
  Query_ItemPagination_Widget({
    widgets.Key? key,
    required Options_Query_ItemPagination options,
    required graphql_flutter.QueryBuilder<Query_ItemPagination> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query_ItemPagination_ItemPagination {
  Query_ItemPagination_ItemPagination({
    required this.items,
    required this.pagination,
    this.$__typename = 'ItemPagination',
  });

  factory Query_ItemPagination_ItemPagination.fromJson(
      Map<String, dynamic> json) {
    final l$items = json['items'];
    final l$pagination = json['pagination'];
    final l$$__typename = json['__typename'];
    return Query_ItemPagination_ItemPagination(
      items: (l$items as List<dynamic>)
          .map((e) => Query_ItemPagination_ItemPagination_items.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      pagination: Query_ItemPagination_ItemPagination_pagination.fromJson(
          (l$pagination as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query_ItemPagination_ItemPagination_items> items;

  final Query_ItemPagination_ItemPagination_pagination pagination;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$items = items;
    _resultData['items'] = l$items.map((e) => e.toJson()).toList();
    final l$pagination = pagination;
    _resultData['pagination'] = l$pagination.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$items = items;
    final l$pagination = pagination;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$items.map((v) => v)),
      l$pagination,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_ItemPagination_ItemPagination ||
        runtimeType != other.runtimeType) {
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
    final l$pagination = pagination;
    final lOther$pagination = other.pagination;
    if (l$pagination != lOther$pagination) {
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

extension UtilityExtension_Query_ItemPagination_ItemPagination
    on Query_ItemPagination_ItemPagination {
  CopyWith_Query_ItemPagination_ItemPagination<
          Query_ItemPagination_ItemPagination>
      get copyWith => CopyWith_Query_ItemPagination_ItemPagination(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_ItemPagination_ItemPagination<TRes> {
  factory CopyWith_Query_ItemPagination_ItemPagination(
    Query_ItemPagination_ItemPagination instance,
    TRes Function(Query_ItemPagination_ItemPagination) then,
  ) = _CopyWithImpl_Query_ItemPagination_ItemPagination;

  factory CopyWith_Query_ItemPagination_ItemPagination.stub(TRes res) =
      _CopyWithStubImpl_Query_ItemPagination_ItemPagination;

  TRes call({
    List<Query_ItemPagination_ItemPagination_items>? items,
    Query_ItemPagination_ItemPagination_pagination? pagination,
    String? $__typename,
  });
  TRes items(
      Iterable<Query_ItemPagination_ItemPagination_items> Function(
              Iterable<
                  CopyWith_Query_ItemPagination_ItemPagination_items<
                      Query_ItemPagination_ItemPagination_items>>)
          _fn);
  CopyWith_Query_ItemPagination_ItemPagination_pagination<TRes> get pagination;
}

class _CopyWithImpl_Query_ItemPagination_ItemPagination<TRes>
    implements CopyWith_Query_ItemPagination_ItemPagination<TRes> {
  _CopyWithImpl_Query_ItemPagination_ItemPagination(
    this._instance,
    this._then,
  );

  final Query_ItemPagination_ItemPagination _instance;

  final TRes Function(Query_ItemPagination_ItemPagination) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? items = _undefined,
    Object? pagination = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_ItemPagination_ItemPagination(
        items: items == _undefined || items == null
            ? _instance.items
            : (items as List<Query_ItemPagination_ItemPagination_items>),
        pagination: pagination == _undefined || pagination == null
            ? _instance.pagination
            : (pagination as Query_ItemPagination_ItemPagination_pagination),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes items(
          Iterable<Query_ItemPagination_ItemPagination_items> Function(
                  Iterable<
                      CopyWith_Query_ItemPagination_ItemPagination_items<
                          Query_ItemPagination_ItemPagination_items>>)
              _fn) =>
      call(
          items: _fn(_instance.items
              .map((e) => CopyWith_Query_ItemPagination_ItemPagination_items(
                    e,
                    (i) => i,
                  ))).toList());

  CopyWith_Query_ItemPagination_ItemPagination_pagination<TRes> get pagination {
    final local$pagination = _instance.pagination;
    return CopyWith_Query_ItemPagination_ItemPagination_pagination(
        local$pagination, (e) => call(pagination: e));
  }
}

class _CopyWithStubImpl_Query_ItemPagination_ItemPagination<TRes>
    implements CopyWith_Query_ItemPagination_ItemPagination<TRes> {
  _CopyWithStubImpl_Query_ItemPagination_ItemPagination(this._res);

  TRes _res;

  call({
    List<Query_ItemPagination_ItemPagination_items>? items,
    Query_ItemPagination_ItemPagination_pagination? pagination,
    String? $__typename,
  }) =>
      _res;

  items(_fn) => _res;

  CopyWith_Query_ItemPagination_ItemPagination_pagination<TRes>
      get pagination =>
          CopyWith_Query_ItemPagination_ItemPagination_pagination.stub(_res);
}

class Query_ItemPagination_ItemPagination_items {
  Query_ItemPagination_ItemPagination_items({
    required this.id,
    this.isDefault,
    this.name,
    this.icon,
    this.$__typename = 'Item',
  });

  factory Query_ItemPagination_ItemPagination_items.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$isDefault = json['isDefault'];
    final l$name = json['name'];
    final l$icon = json['icon'];
    final l$$__typename = json['__typename'];
    return Query_ItemPagination_ItemPagination_items(
      id: (l$id as String),
      isDefault: (l$isDefault as bool?),
      name: (l$name as String?),
      icon: (l$icon as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final bool? isDefault;

  final String? name;

  final String? icon;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isDefault = isDefault;
    _resultData['isDefault'] = l$isDefault;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$icon = icon;
    _resultData['icon'] = l$icon;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$isDefault = isDefault;
    final l$name = name;
    final l$icon = icon;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$isDefault,
      l$name,
      l$icon,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_ItemPagination_ItemPagination_items ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension_Query_ItemPagination_ItemPagination_items
    on Query_ItemPagination_ItemPagination_items {
  CopyWith_Query_ItemPagination_ItemPagination_items<
          Query_ItemPagination_ItemPagination_items>
      get copyWith => CopyWith_Query_ItemPagination_ItemPagination_items(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_ItemPagination_ItemPagination_items<TRes> {
  factory CopyWith_Query_ItemPagination_ItemPagination_items(
    Query_ItemPagination_ItemPagination_items instance,
    TRes Function(Query_ItemPagination_ItemPagination_items) then,
  ) = _CopyWithImpl_Query_ItemPagination_ItemPagination_items;

  factory CopyWith_Query_ItemPagination_ItemPagination_items.stub(TRes res) =
      _CopyWithStubImpl_Query_ItemPagination_ItemPagination_items;

  TRes call({
    String? id,
    bool? isDefault,
    String? name,
    String? icon,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_ItemPagination_ItemPagination_items<TRes>
    implements CopyWith_Query_ItemPagination_ItemPagination_items<TRes> {
  _CopyWithImpl_Query_ItemPagination_ItemPagination_items(
    this._instance,
    this._then,
  );

  final Query_ItemPagination_ItemPagination_items _instance;

  final TRes Function(Query_ItemPagination_ItemPagination_items) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? isDefault = _undefined,
    Object? name = _undefined,
    Object? icon = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_ItemPagination_ItemPagination_items(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        isDefault: isDefault == _undefined
            ? _instance.isDefault
            : (isDefault as bool?),
        name: name == _undefined ? _instance.name : (name as String?),
        icon: icon == _undefined ? _instance.icon : (icon as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_ItemPagination_ItemPagination_items<TRes>
    implements CopyWith_Query_ItemPagination_ItemPagination_items<TRes> {
  _CopyWithStubImpl_Query_ItemPagination_ItemPagination_items(this._res);

  TRes _res;

  call({
    String? id,
    bool? isDefault,
    String? name,
    String? icon,
    String? $__typename,
  }) =>
      _res;
}

class Query_ItemPagination_ItemPagination_pagination {
  Query_ItemPagination_ItemPagination_pagination({
    this.endIndex,
    this.lastPage,
    this.length,
    this.page,
    this.size,
    this.startIndex,
    this.$__typename = 'ReturnPaginationData',
  });

  factory Query_ItemPagination_ItemPagination_pagination.fromJson(
      Map<String, dynamic> json) {
    final l$endIndex = json['endIndex'];
    final l$lastPage = json['lastPage'];
    final l$length = json['length'];
    final l$page = json['page'];
    final l$size = json['size'];
    final l$startIndex = json['startIndex'];
    final l$$__typename = json['__typename'];
    return Query_ItemPagination_ItemPagination_pagination(
      endIndex: (l$endIndex as num?)?.toDouble(),
      lastPage: (l$lastPage as num?)?.toDouble(),
      length: (l$length as num?)?.toDouble(),
      page: (l$page as num?)?.toDouble(),
      size: (l$size as num?)?.toDouble(),
      startIndex: (l$startIndex as num?)?.toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final double? endIndex;

  final double? lastPage;

  final double? length;

  final double? page;

  final double? size;

  final double? startIndex;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$endIndex = endIndex;
    _resultData['endIndex'] = l$endIndex;
    final l$lastPage = lastPage;
    _resultData['lastPage'] = l$lastPage;
    final l$length = length;
    _resultData['length'] = l$length;
    final l$page = page;
    _resultData['page'] = l$page;
    final l$size = size;
    _resultData['size'] = l$size;
    final l$startIndex = startIndex;
    _resultData['startIndex'] = l$startIndex;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$endIndex = endIndex;
    final l$lastPage = lastPage;
    final l$length = length;
    final l$page = page;
    final l$size = size;
    final l$startIndex = startIndex;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$endIndex,
      l$lastPage,
      l$length,
      l$page,
      l$size,
      l$startIndex,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_ItemPagination_ItemPagination_pagination ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$endIndex = endIndex;
    final lOther$endIndex = other.endIndex;
    if (l$endIndex != lOther$endIndex) {
      return false;
    }
    final l$lastPage = lastPage;
    final lOther$lastPage = other.lastPage;
    if (l$lastPage != lOther$lastPage) {
      return false;
    }
    final l$length = length;
    final lOther$length = other.length;
    if (l$length != lOther$length) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (l$page != lOther$page) {
      return false;
    }
    final l$size = size;
    final lOther$size = other.size;
    if (l$size != lOther$size) {
      return false;
    }
    final l$startIndex = startIndex;
    final lOther$startIndex = other.startIndex;
    if (l$startIndex != lOther$startIndex) {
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

extension UtilityExtension_Query_ItemPagination_ItemPagination_pagination
    on Query_ItemPagination_ItemPagination_pagination {
  CopyWith_Query_ItemPagination_ItemPagination_pagination<
          Query_ItemPagination_ItemPagination_pagination>
      get copyWith => CopyWith_Query_ItemPagination_ItemPagination_pagination(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_ItemPagination_ItemPagination_pagination<TRes> {
  factory CopyWith_Query_ItemPagination_ItemPagination_pagination(
    Query_ItemPagination_ItemPagination_pagination instance,
    TRes Function(Query_ItemPagination_ItemPagination_pagination) then,
  ) = _CopyWithImpl_Query_ItemPagination_ItemPagination_pagination;

  factory CopyWith_Query_ItemPagination_ItemPagination_pagination.stub(
          TRes res) =
      _CopyWithStubImpl_Query_ItemPagination_ItemPagination_pagination;

  TRes call({
    double? endIndex,
    double? lastPage,
    double? length,
    double? page,
    double? size,
    double? startIndex,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_ItemPagination_ItemPagination_pagination<TRes>
    implements CopyWith_Query_ItemPagination_ItemPagination_pagination<TRes> {
  _CopyWithImpl_Query_ItemPagination_ItemPagination_pagination(
    this._instance,
    this._then,
  );

  final Query_ItemPagination_ItemPagination_pagination _instance;

  final TRes Function(Query_ItemPagination_ItemPagination_pagination) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? endIndex = _undefined,
    Object? lastPage = _undefined,
    Object? length = _undefined,
    Object? page = _undefined,
    Object? size = _undefined,
    Object? startIndex = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_ItemPagination_ItemPagination_pagination(
        endIndex:
            endIndex == _undefined ? _instance.endIndex : (endIndex as double?),
        lastPage:
            lastPage == _undefined ? _instance.lastPage : (lastPage as double?),
        length: length == _undefined ? _instance.length : (length as double?),
        page: page == _undefined ? _instance.page : (page as double?),
        size: size == _undefined ? _instance.size : (size as double?),
        startIndex: startIndex == _undefined
            ? _instance.startIndex
            : (startIndex as double?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_ItemPagination_ItemPagination_pagination<TRes>
    implements CopyWith_Query_ItemPagination_ItemPagination_pagination<TRes> {
  _CopyWithStubImpl_Query_ItemPagination_ItemPagination_pagination(this._res);

  TRes _res;

  call({
    double? endIndex,
    double? lastPage,
    double? length,
    double? page,
    double? size,
    double? startIndex,
    String? $__typename,
  }) =>
      _res;
}
