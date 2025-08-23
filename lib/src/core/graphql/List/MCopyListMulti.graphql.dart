// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MCopyListMulti {
  factory Variables_Mutation_MCopyListMulti({
    required String destinationWorkspaceId,
    required String workspaceId,
    required List<String> listIds,
  }) =>
      Variables_Mutation_MCopyListMulti._({
        r'destinationWorkspaceId': destinationWorkspaceId,
        r'workspaceId': workspaceId,
        r'listIds': listIds,
      });

  Variables_Mutation_MCopyListMulti._(this._$data);

  factory Variables_Mutation_MCopyListMulti.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$destinationWorkspaceId = data['destinationWorkspaceId'];
    result$data['destinationWorkspaceId'] =
        (l$destinationWorkspaceId as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    final l$listIds = data['listIds'];
    result$data['listIds'] =
        (l$listIds as List<dynamic>).map((e) => (e as String)).toList();
    return Variables_Mutation_MCopyListMulti._(result$data);
  }

  Map<String, dynamic> _$data;

  String get destinationWorkspaceId =>
      (_$data['destinationWorkspaceId'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  List<String> get listIds => (_$data['listIds'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$destinationWorkspaceId = destinationWorkspaceId;
    result$data['destinationWorkspaceId'] = l$destinationWorkspaceId;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    final l$listIds = listIds;
    result$data['listIds'] = l$listIds.map((e) => e).toList();
    return result$data;
  }

  CopyWith_Variables_Mutation_MCopyListMulti<Variables_Mutation_MCopyListMulti>
      get copyWith => CopyWith_Variables_Mutation_MCopyListMulti(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MCopyListMulti ||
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
    final l$listIds = listIds;
    final lOther$listIds = other.listIds;
    if (l$listIds.length != lOther$listIds.length) {
      return false;
    }
    for (int i = 0; i < l$listIds.length; i++) {
      final l$listIds$entry = l$listIds[i];
      final lOther$listIds$entry = lOther$listIds[i];
      if (l$listIds$entry != lOther$listIds$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$destinationWorkspaceId = destinationWorkspaceId;
    final l$workspaceId = workspaceId;
    final l$listIds = listIds;
    return Object.hashAll([
      l$destinationWorkspaceId,
      l$workspaceId,
      Object.hashAll(l$listIds.map((v) => v)),
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MCopyListMulti<TRes> {
  factory CopyWith_Variables_Mutation_MCopyListMulti(
    Variables_Mutation_MCopyListMulti instance,
    TRes Function(Variables_Mutation_MCopyListMulti) then,
  ) = _CopyWithImpl_Variables_Mutation_MCopyListMulti;

  factory CopyWith_Variables_Mutation_MCopyListMulti.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MCopyListMulti;

  TRes call({
    String? destinationWorkspaceId,
    String? workspaceId,
    List<String>? listIds,
  });
}

class _CopyWithImpl_Variables_Mutation_MCopyListMulti<TRes>
    implements CopyWith_Variables_Mutation_MCopyListMulti<TRes> {
  _CopyWithImpl_Variables_Mutation_MCopyListMulti(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MCopyListMulti _instance;

  final TRes Function(Variables_Mutation_MCopyListMulti) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? destinationWorkspaceId = _undefined,
    Object? workspaceId = _undefined,
    Object? listIds = _undefined,
  }) =>
      _then(Variables_Mutation_MCopyListMulti._({
        ..._instance._$data,
        if (destinationWorkspaceId != _undefined &&
            destinationWorkspaceId != null)
          'destinationWorkspaceId': (destinationWorkspaceId as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
        if (listIds != _undefined && listIds != null)
          'listIds': (listIds as List<String>),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MCopyListMulti<TRes>
    implements CopyWith_Variables_Mutation_MCopyListMulti<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MCopyListMulti(this._res);

  TRes _res;

  call({
    String? destinationWorkspaceId,
    String? workspaceId,
    List<String>? listIds,
  }) =>
      _res;
}

class Mutation_MCopyListMulti {
  Mutation_MCopyListMulti({
    required this.mCopyListMulti,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MCopyListMulti.fromJson(Map<String, dynamic> json) {
    final l$mCopyListMulti = json['mCopyListMulti'];
    final l$$__typename = json['__typename'];
    return Mutation_MCopyListMulti(
      mCopyListMulti: (l$mCopyListMulti as List<dynamic>)
          .map((e) => Mutation_MCopyListMulti_mCopyListMulti.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Mutation_MCopyListMulti_mCopyListMulti> mCopyListMulti;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mCopyListMulti = mCopyListMulti;
    _resultData['mCopyListMulti'] =
        l$mCopyListMulti.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mCopyListMulti = mCopyListMulti;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$mCopyListMulti.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MCopyListMulti || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mCopyListMulti = mCopyListMulti;
    final lOther$mCopyListMulti = other.mCopyListMulti;
    if (l$mCopyListMulti.length != lOther$mCopyListMulti.length) {
      return false;
    }
    for (int i = 0; i < l$mCopyListMulti.length; i++) {
      final l$mCopyListMulti$entry = l$mCopyListMulti[i];
      final lOther$mCopyListMulti$entry = lOther$mCopyListMulti[i];
      if (l$mCopyListMulti$entry != lOther$mCopyListMulti$entry) {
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

extension UtilityExtension_Mutation_MCopyListMulti on Mutation_MCopyListMulti {
  CopyWith_Mutation_MCopyListMulti<Mutation_MCopyListMulti> get copyWith =>
      CopyWith_Mutation_MCopyListMulti(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MCopyListMulti<TRes> {
  factory CopyWith_Mutation_MCopyListMulti(
    Mutation_MCopyListMulti instance,
    TRes Function(Mutation_MCopyListMulti) then,
  ) = _CopyWithImpl_Mutation_MCopyListMulti;

  factory CopyWith_Mutation_MCopyListMulti.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MCopyListMulti;

  TRes call({
    List<Mutation_MCopyListMulti_mCopyListMulti>? mCopyListMulti,
    String? $__typename,
  });
  TRes mCopyListMulti(
      Iterable<Mutation_MCopyListMulti_mCopyListMulti> Function(
              Iterable<
                  CopyWith_Mutation_MCopyListMulti_mCopyListMulti<
                      Mutation_MCopyListMulti_mCopyListMulti>>)
          _fn);
}

class _CopyWithImpl_Mutation_MCopyListMulti<TRes>
    implements CopyWith_Mutation_MCopyListMulti<TRes> {
  _CopyWithImpl_Mutation_MCopyListMulti(
    this._instance,
    this._then,
  );

  final Mutation_MCopyListMulti _instance;

  final TRes Function(Mutation_MCopyListMulti) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mCopyListMulti = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MCopyListMulti(
        mCopyListMulti: mCopyListMulti == _undefined || mCopyListMulti == null
            ? _instance.mCopyListMulti
            : (mCopyListMulti as List<Mutation_MCopyListMulti_mCopyListMulti>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes mCopyListMulti(
          Iterable<Mutation_MCopyListMulti_mCopyListMulti> Function(
                  Iterable<
                      CopyWith_Mutation_MCopyListMulti_mCopyListMulti<
                          Mutation_MCopyListMulti_mCopyListMulti>>)
              _fn) =>
      call(
          mCopyListMulti: _fn(_instance.mCopyListMulti
              .map((e) => CopyWith_Mutation_MCopyListMulti_mCopyListMulti(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl_Mutation_MCopyListMulti<TRes>
    implements CopyWith_Mutation_MCopyListMulti<TRes> {
  _CopyWithStubImpl_Mutation_MCopyListMulti(this._res);

  TRes _res;

  call({
    List<Mutation_MCopyListMulti_mCopyListMulti>? mCopyListMulti,
    String? $__typename,
  }) =>
      _res;

  mCopyListMulti(_fn) => _res;
}

const documentNodeMutationMCopyListMulti = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MCopyListMulti'),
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
        variable: VariableNode(name: NameNode(value: 'listIds')),
        type: ListTypeNode(
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: true,
          ),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mCopyListMulti'),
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
            name: NameNode(value: 'listIds'),
            value: VariableNode(name: NameNode(value: 'listIds')),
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
Mutation_MCopyListMulti _parserFn_Mutation_MCopyListMulti(
        Map<String, dynamic> data) =>
    Mutation_MCopyListMulti.fromJson(data);
typedef OnMutationCompleted_Mutation_MCopyListMulti = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MCopyListMulti?,
);

class Options_Mutation_MCopyListMulti
    extends graphql.MutationOptions<Mutation_MCopyListMulti> {
  Options_Mutation_MCopyListMulti({
    String? operationName,
    required Variables_Mutation_MCopyListMulti variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCopyListMulti? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MCopyListMulti? onCompleted,
    graphql.OnMutationUpdate<Mutation_MCopyListMulti>? update,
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
                    data == null
                        ? null
                        : _parserFn_Mutation_MCopyListMulti(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMCopyListMulti,
          parserFn: _parserFn_Mutation_MCopyListMulti,
        );

  final OnMutationCompleted_Mutation_MCopyListMulti? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MCopyListMulti
    extends graphql.WatchQueryOptions<Mutation_MCopyListMulti> {
  WatchOptions_Mutation_MCopyListMulti({
    String? operationName,
    required Variables_Mutation_MCopyListMulti variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCopyListMulti? typedOptimisticResult,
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
          document: documentNodeMutationMCopyListMulti,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MCopyListMulti,
        );
}

extension ClientExtension_Mutation_MCopyListMulti on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MCopyListMulti>> mutate_MCopyListMulti(
          Options_Mutation_MCopyListMulti options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MCopyListMulti> watchMutation_MCopyListMulti(
          WatchOptions_Mutation_MCopyListMulti options) =>
      this.watchMutation(options);
}

class Mutation_MCopyListMulti_HookResult {
  Mutation_MCopyListMulti_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MCopyListMulti runMutation;

  final graphql.QueryResult<Mutation_MCopyListMulti> result;
}

Mutation_MCopyListMulti_HookResult useMutation_MCopyListMulti(
    [WidgetOptions_Mutation_MCopyListMulti? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MCopyListMulti());
  return Mutation_MCopyListMulti_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MCopyListMulti>
    useWatchMutation_MCopyListMulti(
            WatchOptions_Mutation_MCopyListMulti options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MCopyListMulti
    extends graphql.MutationOptions<Mutation_MCopyListMulti> {
  WidgetOptions_Mutation_MCopyListMulti({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCopyListMulti? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MCopyListMulti? onCompleted,
    graphql.OnMutationUpdate<Mutation_MCopyListMulti>? update,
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
                    data == null
                        ? null
                        : _parserFn_Mutation_MCopyListMulti(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMCopyListMulti,
          parserFn: _parserFn_Mutation_MCopyListMulti,
        );

  final OnMutationCompleted_Mutation_MCopyListMulti? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MCopyListMulti
    = graphql.MultiSourceResult<Mutation_MCopyListMulti> Function(
  Variables_Mutation_MCopyListMulti, {
  Object? optimisticResult,
  Mutation_MCopyListMulti? typedOptimisticResult,
});
typedef Builder_Mutation_MCopyListMulti = widgets.Widget Function(
  RunMutation_Mutation_MCopyListMulti,
  graphql.QueryResult<Mutation_MCopyListMulti>?,
);

class Mutation_MCopyListMulti_Widget
    extends graphql_flutter.Mutation<Mutation_MCopyListMulti> {
  Mutation_MCopyListMulti_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MCopyListMulti? options,
    required Builder_Mutation_MCopyListMulti builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MCopyListMulti(),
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

class Mutation_MCopyListMulti_mCopyListMulti {
  Mutation_MCopyListMulti_mCopyListMulti({
    required this.id,
    this.$__typename = 'ListEntity',
  });

  factory Mutation_MCopyListMulti_mCopyListMulti.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MCopyListMulti_mCopyListMulti(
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
    if (other is! Mutation_MCopyListMulti_mCopyListMulti ||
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

extension UtilityExtension_Mutation_MCopyListMulti_mCopyListMulti
    on Mutation_MCopyListMulti_mCopyListMulti {
  CopyWith_Mutation_MCopyListMulti_mCopyListMulti<
          Mutation_MCopyListMulti_mCopyListMulti>
      get copyWith => CopyWith_Mutation_MCopyListMulti_mCopyListMulti(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MCopyListMulti_mCopyListMulti<TRes> {
  factory CopyWith_Mutation_MCopyListMulti_mCopyListMulti(
    Mutation_MCopyListMulti_mCopyListMulti instance,
    TRes Function(Mutation_MCopyListMulti_mCopyListMulti) then,
  ) = _CopyWithImpl_Mutation_MCopyListMulti_mCopyListMulti;

  factory CopyWith_Mutation_MCopyListMulti_mCopyListMulti.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MCopyListMulti_mCopyListMulti;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MCopyListMulti_mCopyListMulti<TRes>
    implements CopyWith_Mutation_MCopyListMulti_mCopyListMulti<TRes> {
  _CopyWithImpl_Mutation_MCopyListMulti_mCopyListMulti(
    this._instance,
    this._then,
  );

  final Mutation_MCopyListMulti_mCopyListMulti _instance;

  final TRes Function(Mutation_MCopyListMulti_mCopyListMulti) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MCopyListMulti_mCopyListMulti(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MCopyListMulti_mCopyListMulti<TRes>
    implements CopyWith_Mutation_MCopyListMulti_mCopyListMulti<TRes> {
  _CopyWithStubImpl_Mutation_MCopyListMulti_mCopyListMulti(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
