// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MRenameList {
  factory Variables_Mutation_MRenameList({
    required String listId,
    required String newName,
    required String workspaceId,
  }) =>
      Variables_Mutation_MRenameList._({
        r'listId': listId,
        r'newName': newName,
        r'workspaceId': workspaceId,
      });

  Variables_Mutation_MRenameList._(this._$data);

  factory Variables_Mutation_MRenameList.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    final l$newName = data['newName'];
    result$data['newName'] = (l$newName as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Mutation_MRenameList._(result$data);
  }

  Map<String, dynamic> _$data;

  String get listId => (_$data['listId'] as String);

  String get newName => (_$data['newName'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listId = listId;
    result$data['listId'] = l$listId;
    final l$newName = newName;
    result$data['newName'] = l$newName;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Mutation_MRenameList<Variables_Mutation_MRenameList>
      get copyWith => CopyWith_Variables_Mutation_MRenameList(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MRenameList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    final l$newName = newName;
    final lOther$newName = other.newName;
    if (l$newName != lOther$newName) {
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
    final l$newName = newName;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      l$listId,
      l$newName,
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MRenameList<TRes> {
  factory CopyWith_Variables_Mutation_MRenameList(
    Variables_Mutation_MRenameList instance,
    TRes Function(Variables_Mutation_MRenameList) then,
  ) = _CopyWithImpl_Variables_Mutation_MRenameList;

  factory CopyWith_Variables_Mutation_MRenameList.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MRenameList;

  TRes call({
    String? listId,
    String? newName,
    String? workspaceId,
  });
}

class _CopyWithImpl_Variables_Mutation_MRenameList<TRes>
    implements CopyWith_Variables_Mutation_MRenameList<TRes> {
  _CopyWithImpl_Variables_Mutation_MRenameList(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MRenameList _instance;

  final TRes Function(Variables_Mutation_MRenameList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listId = _undefined,
    Object? newName = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Variables_Mutation_MRenameList._({
        ..._instance._$data,
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (newName != _undefined && newName != null)
          'newName': (newName as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MRenameList<TRes>
    implements CopyWith_Variables_Mutation_MRenameList<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MRenameList(this._res);

  TRes _res;

  call({
    String? listId,
    String? newName,
    String? workspaceId,
  }) =>
      _res;
}

class Mutation_MRenameList {
  Mutation_MRenameList({
    required this.mRenameList,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MRenameList.fromJson(Map<String, dynamic> json) {
    final l$mRenameList = json['mRenameList'];
    final l$$__typename = json['__typename'];
    return Mutation_MRenameList(
      mRenameList: (l$mRenameList as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool mRenameList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mRenameList = mRenameList;
    _resultData['mRenameList'] = l$mRenameList;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mRenameList = mRenameList;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mRenameList,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MRenameList || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mRenameList = mRenameList;
    final lOther$mRenameList = other.mRenameList;
    if (l$mRenameList != lOther$mRenameList) {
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

extension UtilityExtension_Mutation_MRenameList on Mutation_MRenameList {
  CopyWith_Mutation_MRenameList<Mutation_MRenameList> get copyWith =>
      CopyWith_Mutation_MRenameList(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MRenameList<TRes> {
  factory CopyWith_Mutation_MRenameList(
    Mutation_MRenameList instance,
    TRes Function(Mutation_MRenameList) then,
  ) = _CopyWithImpl_Mutation_MRenameList;

  factory CopyWith_Mutation_MRenameList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MRenameList;

  TRes call({
    bool? mRenameList,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MRenameList<TRes>
    implements CopyWith_Mutation_MRenameList<TRes> {
  _CopyWithImpl_Mutation_MRenameList(
    this._instance,
    this._then,
  );

  final Mutation_MRenameList _instance;

  final TRes Function(Mutation_MRenameList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mRenameList = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MRenameList(
        mRenameList: mRenameList == _undefined || mRenameList == null
            ? _instance.mRenameList
            : (mRenameList as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MRenameList<TRes>
    implements CopyWith_Mutation_MRenameList<TRes> {
  _CopyWithStubImpl_Mutation_MRenameList(this._res);

  TRes _res;

  call({
    bool? mRenameList,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationMRenameList = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MRenameList'),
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
        variable: VariableNode(name: NameNode(value: 'newName')),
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
        name: NameNode(value: 'mRenameList'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'listId'),
            value: VariableNode(name: NameNode(value: 'listId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'newName'),
            value: VariableNode(name: NameNode(value: 'newName')),
          ),
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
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
Mutation_MRenameList _parserFn_Mutation_MRenameList(
        Map<String, dynamic> data) =>
    Mutation_MRenameList.fromJson(data);
typedef OnMutationCompleted_Mutation_MRenameList = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MRenameList?,
);

class Options_Mutation_MRenameList
    extends graphql.MutationOptions<Mutation_MRenameList> {
  Options_Mutation_MRenameList({
    String? operationName,
    required Variables_Mutation_MRenameList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRenameList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRenameList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRenameList>? update,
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
                    data == null ? null : _parserFn_Mutation_MRenameList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRenameList,
          parserFn: _parserFn_Mutation_MRenameList,
        );

  final OnMutationCompleted_Mutation_MRenameList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MRenameList
    extends graphql.WatchQueryOptions<Mutation_MRenameList> {
  WatchOptions_Mutation_MRenameList({
    String? operationName,
    required Variables_Mutation_MRenameList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRenameList? typedOptimisticResult,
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
          document: documentNodeMutationMRenameList,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MRenameList,
        );
}

extension ClientExtension_Mutation_MRenameList on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MRenameList>> mutate_MRenameList(
          Options_Mutation_MRenameList options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MRenameList> watchMutation_MRenameList(
          WatchOptions_Mutation_MRenameList options) =>
      this.watchMutation(options);
}

class Mutation_MRenameList_HookResult {
  Mutation_MRenameList_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MRenameList runMutation;

  final graphql.QueryResult<Mutation_MRenameList> result;
}

Mutation_MRenameList_HookResult useMutation_MRenameList(
    [WidgetOptions_Mutation_MRenameList? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MRenameList());
  return Mutation_MRenameList_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MRenameList> useWatchMutation_MRenameList(
        WatchOptions_Mutation_MRenameList options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MRenameList
    extends graphql.MutationOptions<Mutation_MRenameList> {
  WidgetOptions_Mutation_MRenameList({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRenameList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRenameList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRenameList>? update,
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
                    data == null ? null : _parserFn_Mutation_MRenameList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRenameList,
          parserFn: _parserFn_Mutation_MRenameList,
        );

  final OnMutationCompleted_Mutation_MRenameList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MRenameList
    = graphql.MultiSourceResult<Mutation_MRenameList> Function(
  Variables_Mutation_MRenameList, {
  Object? optimisticResult,
  Mutation_MRenameList? typedOptimisticResult,
});
typedef Builder_Mutation_MRenameList = widgets.Widget Function(
  RunMutation_Mutation_MRenameList,
  graphql.QueryResult<Mutation_MRenameList>?,
);

class Mutation_MRenameList_Widget
    extends graphql_flutter.Mutation<Mutation_MRenameList> {
  Mutation_MRenameList_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MRenameList? options,
    required Builder_Mutation_MRenameList builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MRenameList(),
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
