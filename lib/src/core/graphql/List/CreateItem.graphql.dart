// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_CreateItem {
  factory Variables_Mutation_CreateItem(
          {required Input_MobileCreateItemInput createItemInput}) =>
      Variables_Mutation_CreateItem._({
        r'createItemInput': createItemInput,
      });

  Variables_Mutation_CreateItem._(this._$data);

  factory Variables_Mutation_CreateItem.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$createItemInput = data['createItemInput'];
    result$data['createItemInput'] = Input_MobileCreateItemInput.fromJson(
        (l$createItemInput as Map<String, dynamic>));
    return Variables_Mutation_CreateItem._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_MobileCreateItemInput get createItemInput =>
      (_$data['createItemInput'] as Input_MobileCreateItemInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$createItemInput = createItemInput;
    result$data['createItemInput'] = l$createItemInput.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_CreateItem<Variables_Mutation_CreateItem>
      get copyWith => CopyWith_Variables_Mutation_CreateItem(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_CreateItem ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createItemInput = createItemInput;
    final lOther$createItemInput = other.createItemInput;
    if (l$createItemInput != lOther$createItemInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$createItemInput = createItemInput;
    return Object.hashAll([l$createItemInput]);
  }
}

abstract class CopyWith_Variables_Mutation_CreateItem<TRes> {
  factory CopyWith_Variables_Mutation_CreateItem(
    Variables_Mutation_CreateItem instance,
    TRes Function(Variables_Mutation_CreateItem) then,
  ) = _CopyWithImpl_Variables_Mutation_CreateItem;

  factory CopyWith_Variables_Mutation_CreateItem.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_CreateItem;

  TRes call({Input_MobileCreateItemInput? createItemInput});
}

class _CopyWithImpl_Variables_Mutation_CreateItem<TRes>
    implements CopyWith_Variables_Mutation_CreateItem<TRes> {
  _CopyWithImpl_Variables_Mutation_CreateItem(
    this._instance,
    this._then,
  );

  final Variables_Mutation_CreateItem _instance;

  final TRes Function(Variables_Mutation_CreateItem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? createItemInput = _undefined}) =>
      _then(Variables_Mutation_CreateItem._({
        ..._instance._$data,
        if (createItemInput != _undefined && createItemInput != null)
          'createItemInput': (createItemInput as Input_MobileCreateItemInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_CreateItem<TRes>
    implements CopyWith_Variables_Mutation_CreateItem<TRes> {
  _CopyWithStubImpl_Variables_Mutation_CreateItem(this._res);

  TRes _res;

  call({Input_MobileCreateItemInput? createItemInput}) => _res;
}

class Mutation_CreateItem {
  Mutation_CreateItem({
    required this.createItem,
    this.$__typename = 'Mutation',
  });

  factory Mutation_CreateItem.fromJson(Map<String, dynamic> json) {
    final l$createItem = json['createItem'];
    final l$$__typename = json['__typename'];
    return Mutation_CreateItem(
      createItem: Mutation_CreateItem_createItem.fromJson(
          (l$createItem as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_CreateItem_createItem createItem;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createItem = createItem;
    _resultData['createItem'] = l$createItem.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createItem = createItem;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createItem,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_CreateItem || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createItem = createItem;
    final lOther$createItem = other.createItem;
    if (l$createItem != lOther$createItem) {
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

extension UtilityExtension_Mutation_CreateItem on Mutation_CreateItem {
  CopyWith_Mutation_CreateItem<Mutation_CreateItem> get copyWith =>
      CopyWith_Mutation_CreateItem(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_CreateItem<TRes> {
  factory CopyWith_Mutation_CreateItem(
    Mutation_CreateItem instance,
    TRes Function(Mutation_CreateItem) then,
  ) = _CopyWithImpl_Mutation_CreateItem;

  factory CopyWith_Mutation_CreateItem.stub(TRes res) =
      _CopyWithStubImpl_Mutation_CreateItem;

  TRes call({
    Mutation_CreateItem_createItem? createItem,
    String? $__typename,
  });
  CopyWith_Mutation_CreateItem_createItem<TRes> get createItem;
}

class _CopyWithImpl_Mutation_CreateItem<TRes>
    implements CopyWith_Mutation_CreateItem<TRes> {
  _CopyWithImpl_Mutation_CreateItem(
    this._instance,
    this._then,
  );

  final Mutation_CreateItem _instance;

  final TRes Function(Mutation_CreateItem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createItem = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_CreateItem(
        createItem: createItem == _undefined || createItem == null
            ? _instance.createItem
            : (createItem as Mutation_CreateItem_createItem),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_CreateItem_createItem<TRes> get createItem {
    final local$createItem = _instance.createItem;
    return CopyWith_Mutation_CreateItem_createItem(
        local$createItem, (e) => call(createItem: e));
  }
}

class _CopyWithStubImpl_Mutation_CreateItem<TRes>
    implements CopyWith_Mutation_CreateItem<TRes> {
  _CopyWithStubImpl_Mutation_CreateItem(this._res);

  TRes _res;

  call({
    Mutation_CreateItem_createItem? createItem,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_CreateItem_createItem<TRes> get createItem =>
      CopyWith_Mutation_CreateItem_createItem.stub(_res);
}

const documentNodeMutationCreateItem = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'CreateItem'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'createItemInput')),
        type: NamedTypeNode(
          name: NameNode(value: 'MobileCreateItemInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'createItem'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'createItemInput'),
            value: VariableNode(name: NameNode(value: 'createItemInput')),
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
Mutation_CreateItem _parserFn_Mutation_CreateItem(Map<String, dynamic> data) =>
    Mutation_CreateItem.fromJson(data);
typedef OnMutationCompleted_Mutation_CreateItem = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_CreateItem?,
);

class Options_Mutation_CreateItem
    extends graphql.MutationOptions<Mutation_CreateItem> {
  Options_Mutation_CreateItem({
    String? operationName,
    required Variables_Mutation_CreateItem variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_CreateItem? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_CreateItem? onCompleted,
    graphql.OnMutationUpdate<Mutation_CreateItem>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null ? null : _parserFn_Mutation_CreateItem(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCreateItem,
          parserFn: _parserFn_Mutation_CreateItem,
        );

  final OnMutationCompleted_Mutation_CreateItem? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_CreateItem
    extends graphql.WatchQueryOptions<Mutation_CreateItem> {
  WatchOptions_Mutation_CreateItem({
    String? operationName,
    required Variables_Mutation_CreateItem variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_CreateItem? typedOptimisticResult,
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
          document: documentNodeMutationCreateItem,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_CreateItem,
        );
}

extension ClientExtension_Mutation_CreateItem on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_CreateItem>> mutate_CreateItem(
          Options_Mutation_CreateItem options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_CreateItem> watchMutation_CreateItem(
          WatchOptions_Mutation_CreateItem options) =>
      this.watchMutation(options);
}

class Mutation_CreateItem_HookResult {
  Mutation_CreateItem_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_CreateItem runMutation;

  final graphql.QueryResult<Mutation_CreateItem> result;
}

Mutation_CreateItem_HookResult useMutation_CreateItem(
    [WidgetOptions_Mutation_CreateItem? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_CreateItem());
  return Mutation_CreateItem_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_CreateItem> useWatchMutation_CreateItem(
        WatchOptions_Mutation_CreateItem options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_CreateItem
    extends graphql.MutationOptions<Mutation_CreateItem> {
  WidgetOptions_Mutation_CreateItem({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_CreateItem? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_CreateItem? onCompleted,
    graphql.OnMutationUpdate<Mutation_CreateItem>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null ? null : _parserFn_Mutation_CreateItem(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCreateItem,
          parserFn: _parserFn_Mutation_CreateItem,
        );

  final OnMutationCompleted_Mutation_CreateItem? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_CreateItem
    = graphql.MultiSourceResult<Mutation_CreateItem> Function(
  Variables_Mutation_CreateItem, {
  Object? optimisticResult,
  Mutation_CreateItem? typedOptimisticResult,
});
typedef Builder_Mutation_CreateItem = widgets.Widget Function(
  RunMutation_Mutation_CreateItem,
  graphql.QueryResult<Mutation_CreateItem>?,
);

class Mutation_CreateItem_Widget
    extends graphql_flutter.Mutation<Mutation_CreateItem> {
  Mutation_CreateItem_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_CreateItem? options,
    required Builder_Mutation_CreateItem builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_CreateItem(),
          builder: (
            run,
            result,
          ) =>
              builder(
            (
              variables, {
              optimisticResult,
              typedOptimisticResult,
            }) =>
                run(
              variables.toJson(),
              optimisticResult:
                  optimisticResult ?? typedOptimisticResult?.toJson(),
            ),
            result,
          ),
        );
}

class Mutation_CreateItem_createItem {
  Mutation_CreateItem_createItem({
    required this.id,
    this.$__typename = 'Item',
  });

  factory Mutation_CreateItem_createItem.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_CreateItem_createItem(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_CreateItem_createItem ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension_Mutation_CreateItem_createItem
    on Mutation_CreateItem_createItem {
  CopyWith_Mutation_CreateItem_createItem<Mutation_CreateItem_createItem>
      get copyWith => CopyWith_Mutation_CreateItem_createItem(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_CreateItem_createItem<TRes> {
  factory CopyWith_Mutation_CreateItem_createItem(
    Mutation_CreateItem_createItem instance,
    TRes Function(Mutation_CreateItem_createItem) then,
  ) = _CopyWithImpl_Mutation_CreateItem_createItem;

  factory CopyWith_Mutation_CreateItem_createItem.stub(TRes res) =
      _CopyWithStubImpl_Mutation_CreateItem_createItem;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_CreateItem_createItem<TRes>
    implements CopyWith_Mutation_CreateItem_createItem<TRes> {
  _CopyWithImpl_Mutation_CreateItem_createItem(
    this._instance,
    this._then,
  );

  final Mutation_CreateItem_createItem _instance;

  final TRes Function(Mutation_CreateItem_createItem) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_CreateItem_createItem(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_CreateItem_createItem<TRes>
    implements CopyWith_Mutation_CreateItem_createItem<TRes> {
  _CopyWithStubImpl_Mutation_CreateItem_createItem(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
