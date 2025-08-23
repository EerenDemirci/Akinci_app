// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MDeleteList {
  factory Variables_Mutation_MDeleteList({
    required String workspaceId,
    required String listId,
  }) =>
      Variables_Mutation_MDeleteList._({
        r'workspaceId': workspaceId,
        r'listId': listId,
      });

  Variables_Mutation_MDeleteList._(this._$data);

  factory Variables_Mutation_MDeleteList.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    return Variables_Mutation_MDeleteList._(result$data);
  }

  Map<String, dynamic> _$data;

  String get workspaceId => (_$data['workspaceId'] as String);

  String get listId => (_$data['listId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    final l$listId = listId;
    result$data['listId'] = l$listId;
    return result$data;
  }

  CopyWith_Variables_Mutation_MDeleteList<Variables_Mutation_MDeleteList>
      get copyWith => CopyWith_Variables_Mutation_MDeleteList(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MDeleteList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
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
    final l$workspaceId = workspaceId;
    final l$listId = listId;
    return Object.hashAll([
      l$workspaceId,
      l$listId,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MDeleteList<TRes> {
  factory CopyWith_Variables_Mutation_MDeleteList(
    Variables_Mutation_MDeleteList instance,
    TRes Function(Variables_Mutation_MDeleteList) then,
  ) = _CopyWithImpl_Variables_Mutation_MDeleteList;

  factory CopyWith_Variables_Mutation_MDeleteList.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MDeleteList;

  TRes call({
    String? workspaceId,
    String? listId,
  });
}

class _CopyWithImpl_Variables_Mutation_MDeleteList<TRes>
    implements CopyWith_Variables_Mutation_MDeleteList<TRes> {
  _CopyWithImpl_Variables_Mutation_MDeleteList(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MDeleteList _instance;

  final TRes Function(Variables_Mutation_MDeleteList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? workspaceId = _undefined,
    Object? listId = _undefined,
  }) =>
      _then(Variables_Mutation_MDeleteList._({
        ..._instance._$data,
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MDeleteList<TRes>
    implements CopyWith_Variables_Mutation_MDeleteList<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MDeleteList(this._res);

  TRes _res;

  call({
    String? workspaceId,
    String? listId,
  }) =>
      _res;
}

class Mutation_MDeleteList {
  Mutation_MDeleteList({
    required this.mDeleteList,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MDeleteList.fromJson(Map<String, dynamic> json) {
    final l$mDeleteList = json['mDeleteList'];
    final l$$__typename = json['__typename'];
    return Mutation_MDeleteList(
      mDeleteList: (l$mDeleteList as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool mDeleteList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mDeleteList = mDeleteList;
    _resultData['mDeleteList'] = l$mDeleteList;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mDeleteList = mDeleteList;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mDeleteList,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MDeleteList || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mDeleteList = mDeleteList;
    final lOther$mDeleteList = other.mDeleteList;
    if (l$mDeleteList != lOther$mDeleteList) {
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

extension UtilityExtension_Mutation_MDeleteList on Mutation_MDeleteList {
  CopyWith_Mutation_MDeleteList<Mutation_MDeleteList> get copyWith =>
      CopyWith_Mutation_MDeleteList(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MDeleteList<TRes> {
  factory CopyWith_Mutation_MDeleteList(
    Mutation_MDeleteList instance,
    TRes Function(Mutation_MDeleteList) then,
  ) = _CopyWithImpl_Mutation_MDeleteList;

  factory CopyWith_Mutation_MDeleteList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MDeleteList;

  TRes call({
    bool? mDeleteList,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MDeleteList<TRes>
    implements CopyWith_Mutation_MDeleteList<TRes> {
  _CopyWithImpl_Mutation_MDeleteList(
    this._instance,
    this._then,
  );

  final Mutation_MDeleteList _instance;

  final TRes Function(Mutation_MDeleteList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mDeleteList = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MDeleteList(
        mDeleteList: mDeleteList == _undefined || mDeleteList == null
            ? _instance.mDeleteList
            : (mDeleteList as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MDeleteList<TRes>
    implements CopyWith_Mutation_MDeleteList<TRes> {
  _CopyWithStubImpl_Mutation_MDeleteList(this._res);

  TRes _res;

  call({
    bool? mDeleteList,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationMDeleteList = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MDeleteList'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'workspaceId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'listId')),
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
        name: NameNode(value: 'mDeleteList'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'listId'),
            value: VariableNode(name: NameNode(value: 'listId')),
          ),
        ],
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
]);
Mutation_MDeleteList _parserFn_Mutation_MDeleteList(
        Map<String, dynamic> data) =>
    Mutation_MDeleteList.fromJson(data);
typedef OnMutationCompleted_Mutation_MDeleteList = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MDeleteList?,
);

class Options_Mutation_MDeleteList
    extends graphql.MutationOptions<Mutation_MDeleteList> {
  Options_Mutation_MDeleteList({
    String? operationName,
    required Variables_Mutation_MDeleteList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MDeleteList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MDeleteList>? update,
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
                    data == null ? null : _parserFn_Mutation_MDeleteList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMDeleteList,
          parserFn: _parserFn_Mutation_MDeleteList,
        );

  final OnMutationCompleted_Mutation_MDeleteList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MDeleteList
    extends graphql.WatchQueryOptions<Mutation_MDeleteList> {
  WatchOptions_Mutation_MDeleteList({
    String? operationName,
    required Variables_Mutation_MDeleteList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteList? typedOptimisticResult,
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
          document: documentNodeMutationMDeleteList,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MDeleteList,
        );
}

extension ClientExtension_Mutation_MDeleteList on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MDeleteList>> mutate_MDeleteList(
          Options_Mutation_MDeleteList options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MDeleteList> watchMutation_MDeleteList(
          WatchOptions_Mutation_MDeleteList options) =>
      this.watchMutation(options);
}

class Mutation_MDeleteList_HookResult {
  Mutation_MDeleteList_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MDeleteList runMutation;

  final graphql.QueryResult<Mutation_MDeleteList> result;
}

Mutation_MDeleteList_HookResult useMutation_MDeleteList(
    [WidgetOptions_Mutation_MDeleteList? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MDeleteList());
  return Mutation_MDeleteList_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MDeleteList> useWatchMutation_MDeleteList(
        WatchOptions_Mutation_MDeleteList options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MDeleteList
    extends graphql.MutationOptions<Mutation_MDeleteList> {
  WidgetOptions_Mutation_MDeleteList({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MDeleteList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MDeleteList>? update,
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
                    data == null ? null : _parserFn_Mutation_MDeleteList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMDeleteList,
          parserFn: _parserFn_Mutation_MDeleteList,
        );

  final OnMutationCompleted_Mutation_MDeleteList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MDeleteList
    = graphql.MultiSourceResult<Mutation_MDeleteList> Function(
  Variables_Mutation_MDeleteList, {
  Object? optimisticResult,
  Mutation_MDeleteList? typedOptimisticResult,
});
typedef Builder_Mutation_MDeleteList = widgets.Widget Function(
  RunMutation_Mutation_MDeleteList,
  graphql.QueryResult<Mutation_MDeleteList>?,
);

class Mutation_MDeleteList_Widget
    extends graphql_flutter.Mutation<Mutation_MDeleteList> {
  Mutation_MDeleteList_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MDeleteList? options,
    required Builder_Mutation_MDeleteList builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MDeleteList(),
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
