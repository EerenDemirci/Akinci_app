// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MCopyList {
  factory Variables_Mutation_MCopyList({
    required String destinationWorkspaceId,
    required String workspaceId,
    required String listId,
  }) =>
      Variables_Mutation_MCopyList._({
        r'destinationWorkspaceId': destinationWorkspaceId,
        r'workspaceId': workspaceId,
        r'listId': listId,
      });

  Variables_Mutation_MCopyList._(this._$data);

  factory Variables_Mutation_MCopyList.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$destinationWorkspaceId = data['destinationWorkspaceId'];
    result$data['destinationWorkspaceId'] =
        (l$destinationWorkspaceId as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    return Variables_Mutation_MCopyList._(result$data);
  }

  Map<String, dynamic> _$data;

  String get destinationWorkspaceId =>
      (_$data['destinationWorkspaceId'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  String get listId => (_$data['listId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$destinationWorkspaceId = destinationWorkspaceId;
    result$data['destinationWorkspaceId'] = l$destinationWorkspaceId;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    final l$listId = listId;
    result$data['listId'] = l$listId;
    return result$data;
  }

  CopyWith_Variables_Mutation_MCopyList<Variables_Mutation_MCopyList>
      get copyWith => CopyWith_Variables_Mutation_MCopyList(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MCopyList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$destinationWorkspaceId = destinationWorkspaceId;
    final lOther$destinationWorkspaceId = other.destinationWorkspaceId;
    if (l$destinationWorkspaceId != lOther$destinationWorkspaceId) {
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
    final l$destinationWorkspaceId = destinationWorkspaceId;
    final l$workspaceId = workspaceId;
    final l$listId = listId;
    return Object.hashAll([
      l$destinationWorkspaceId,
      l$workspaceId,
      l$listId,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MCopyList<TRes> {
  factory CopyWith_Variables_Mutation_MCopyList(
    Variables_Mutation_MCopyList instance,
    TRes Function(Variables_Mutation_MCopyList) then,
  ) = _CopyWithImpl_Variables_Mutation_MCopyList;

  factory CopyWith_Variables_Mutation_MCopyList.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MCopyList;

  TRes call({
    String? destinationWorkspaceId,
    String? workspaceId,
    String? listId,
  });
}

class _CopyWithImpl_Variables_Mutation_MCopyList<TRes>
    implements CopyWith_Variables_Mutation_MCopyList<TRes> {
  _CopyWithImpl_Variables_Mutation_MCopyList(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MCopyList _instance;

  final TRes Function(Variables_Mutation_MCopyList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? destinationWorkspaceId = _undefined,
    Object? workspaceId = _undefined,
    Object? listId = _undefined,
  }) =>
      _then(Variables_Mutation_MCopyList._({
        ..._instance._$data,
        if (destinationWorkspaceId != _undefined &&
            destinationWorkspaceId != null)
          'destinationWorkspaceId': (destinationWorkspaceId as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MCopyList<TRes>
    implements CopyWith_Variables_Mutation_MCopyList<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MCopyList(this._res);

  TRes _res;

  call({
    String? destinationWorkspaceId,
    String? workspaceId,
    String? listId,
  }) =>
      _res;
}

class Mutation_MCopyList {
  Mutation_MCopyList({
    required this.mCopyList,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MCopyList.fromJson(Map<String, dynamic> json) {
    final l$mCopyList = json['mCopyList'];
    final l$$__typename = json['__typename'];
    return Mutation_MCopyList(
      mCopyList: Mutation_MCopyList_mCopyList.fromJson(
          (l$mCopyList as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MCopyList_mCopyList mCopyList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mCopyList = mCopyList;
    _resultData['mCopyList'] = l$mCopyList.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mCopyList = mCopyList;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mCopyList,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MCopyList || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mCopyList = mCopyList;
    final lOther$mCopyList = other.mCopyList;
    if (l$mCopyList != lOther$mCopyList) {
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

extension UtilityExtension_Mutation_MCopyList on Mutation_MCopyList {
  CopyWith_Mutation_MCopyList<Mutation_MCopyList> get copyWith =>
      CopyWith_Mutation_MCopyList(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MCopyList<TRes> {
  factory CopyWith_Mutation_MCopyList(
    Mutation_MCopyList instance,
    TRes Function(Mutation_MCopyList) then,
  ) = _CopyWithImpl_Mutation_MCopyList;

  factory CopyWith_Mutation_MCopyList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MCopyList;

  TRes call({
    Mutation_MCopyList_mCopyList? mCopyList,
    String? $__typename,
  });
  CopyWith_Mutation_MCopyList_mCopyList<TRes> get mCopyList;
}

class _CopyWithImpl_Mutation_MCopyList<TRes>
    implements CopyWith_Mutation_MCopyList<TRes> {
  _CopyWithImpl_Mutation_MCopyList(
    this._instance,
    this._then,
  );

  final Mutation_MCopyList _instance;

  final TRes Function(Mutation_MCopyList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mCopyList = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MCopyList(
        mCopyList: mCopyList == _undefined || mCopyList == null
            ? _instance.mCopyList
            : (mCopyList as Mutation_MCopyList_mCopyList),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MCopyList_mCopyList<TRes> get mCopyList {
    final local$mCopyList = _instance.mCopyList;
    return CopyWith_Mutation_MCopyList_mCopyList(
        local$mCopyList, (e) => call(mCopyList: e));
  }
}

class _CopyWithStubImpl_Mutation_MCopyList<TRes>
    implements CopyWith_Mutation_MCopyList<TRes> {
  _CopyWithStubImpl_Mutation_MCopyList(this._res);

  TRes _res;

  call({
    Mutation_MCopyList_mCopyList? mCopyList,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MCopyList_mCopyList<TRes> get mCopyList =>
      CopyWith_Mutation_MCopyList_mCopyList.stub(_res);
}

const documentNodeMutationMCopyList = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MCopyList'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'destinationWorkspaceId')),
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
        name: NameNode(value: 'mCopyList'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'destinationWorkspaceId'),
            value:
                VariableNode(name: NameNode(value: 'destinationWorkspaceId')),
          ),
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
Mutation_MCopyList _parserFn_Mutation_MCopyList(Map<String, dynamic> data) =>
    Mutation_MCopyList.fromJson(data);
typedef OnMutationCompleted_Mutation_MCopyList = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MCopyList?,
);

class Options_Mutation_MCopyList
    extends graphql.MutationOptions<Mutation_MCopyList> {
  Options_Mutation_MCopyList({
    String? operationName,
    required Variables_Mutation_MCopyList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCopyList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MCopyList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MCopyList>? update,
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
                    data == null ? null : _parserFn_Mutation_MCopyList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMCopyList,
          parserFn: _parserFn_Mutation_MCopyList,
        );

  final OnMutationCompleted_Mutation_MCopyList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MCopyList
    extends graphql.WatchQueryOptions<Mutation_MCopyList> {
  WatchOptions_Mutation_MCopyList({
    String? operationName,
    required Variables_Mutation_MCopyList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCopyList? typedOptimisticResult,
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
          document: documentNodeMutationMCopyList,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MCopyList,
        );
}

extension ClientExtension_Mutation_MCopyList on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MCopyList>> mutate_MCopyList(
          Options_Mutation_MCopyList options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MCopyList> watchMutation_MCopyList(
          WatchOptions_Mutation_MCopyList options) =>
      this.watchMutation(options);
}

class Mutation_MCopyList_HookResult {
  Mutation_MCopyList_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MCopyList runMutation;

  final graphql.QueryResult<Mutation_MCopyList> result;
}

Mutation_MCopyList_HookResult useMutation_MCopyList(
    [WidgetOptions_Mutation_MCopyList? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MCopyList());
  return Mutation_MCopyList_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MCopyList> useWatchMutation_MCopyList(
        WatchOptions_Mutation_MCopyList options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MCopyList
    extends graphql.MutationOptions<Mutation_MCopyList> {
  WidgetOptions_Mutation_MCopyList({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCopyList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MCopyList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MCopyList>? update,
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
                    data == null ? null : _parserFn_Mutation_MCopyList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMCopyList,
          parserFn: _parserFn_Mutation_MCopyList,
        );

  final OnMutationCompleted_Mutation_MCopyList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MCopyList
    = graphql.MultiSourceResult<Mutation_MCopyList> Function(
  Variables_Mutation_MCopyList, {
  Object? optimisticResult,
  Mutation_MCopyList? typedOptimisticResult,
});
typedef Builder_Mutation_MCopyList = widgets.Widget Function(
  RunMutation_Mutation_MCopyList,
  graphql.QueryResult<Mutation_MCopyList>?,
);

class Mutation_MCopyList_Widget
    extends graphql_flutter.Mutation<Mutation_MCopyList> {
  Mutation_MCopyList_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MCopyList? options,
    required Builder_Mutation_MCopyList builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MCopyList(),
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

class Mutation_MCopyList_mCopyList {
  Mutation_MCopyList_mCopyList({
    required this.id,
    this.$__typename = 'ListEntity',
  });

  factory Mutation_MCopyList_mCopyList.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MCopyList_mCopyList(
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
    if (other is! Mutation_MCopyList_mCopyList ||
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

extension UtilityExtension_Mutation_MCopyList_mCopyList
    on Mutation_MCopyList_mCopyList {
  CopyWith_Mutation_MCopyList_mCopyList<Mutation_MCopyList_mCopyList>
      get copyWith => CopyWith_Mutation_MCopyList_mCopyList(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MCopyList_mCopyList<TRes> {
  factory CopyWith_Mutation_MCopyList_mCopyList(
    Mutation_MCopyList_mCopyList instance,
    TRes Function(Mutation_MCopyList_mCopyList) then,
  ) = _CopyWithImpl_Mutation_MCopyList_mCopyList;

  factory CopyWith_Mutation_MCopyList_mCopyList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MCopyList_mCopyList;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MCopyList_mCopyList<TRes>
    implements CopyWith_Mutation_MCopyList_mCopyList<TRes> {
  _CopyWithImpl_Mutation_MCopyList_mCopyList(
    this._instance,
    this._then,
  );

  final Mutation_MCopyList_mCopyList _instance;

  final TRes Function(Mutation_MCopyList_mCopyList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MCopyList_mCopyList(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MCopyList_mCopyList<TRes>
    implements CopyWith_Mutation_MCopyList_mCopyList<TRes> {
  _CopyWithStubImpl_Mutation_MCopyList_mCopyList(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
