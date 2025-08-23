// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MDeleteListMulti {
  factory Variables_Mutation_MDeleteListMulti({
    required List<String> listIds,
    required String workspaceId,
  }) =>
      Variables_Mutation_MDeleteListMulti._({
        r'listIds': listIds,
        r'workspaceId': workspaceId,
      });

  Variables_Mutation_MDeleteListMulti._(this._$data);

  factory Variables_Mutation_MDeleteListMulti.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listIds = data['listIds'];
    result$data['listIds'] =
        (l$listIds as List<dynamic>).map((e) => (e as String)).toList();
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Mutation_MDeleteListMulti._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String> get listIds => (_$data['listIds'] as List<String>);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listIds = listIds;
    result$data['listIds'] = l$listIds.map((e) => e).toList();
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Mutation_MDeleteListMulti<
          Variables_Mutation_MDeleteListMulti>
      get copyWith => CopyWith_Variables_Mutation_MDeleteListMulti(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MDeleteListMulti ||
        runtimeType != other.runtimeType) {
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
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$listIds = listIds;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      Object.hashAll(l$listIds.map((v) => v)),
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MDeleteListMulti<TRes> {
  factory CopyWith_Variables_Mutation_MDeleteListMulti(
    Variables_Mutation_MDeleteListMulti instance,
    TRes Function(Variables_Mutation_MDeleteListMulti) then,
  ) = _CopyWithImpl_Variables_Mutation_MDeleteListMulti;

  factory CopyWith_Variables_Mutation_MDeleteListMulti.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MDeleteListMulti;

  TRes call({
    List<String>? listIds,
    String? workspaceId,
  });
}

class _CopyWithImpl_Variables_Mutation_MDeleteListMulti<TRes>
    implements CopyWith_Variables_Mutation_MDeleteListMulti<TRes> {
  _CopyWithImpl_Variables_Mutation_MDeleteListMulti(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MDeleteListMulti _instance;

  final TRes Function(Variables_Mutation_MDeleteListMulti) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listIds = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Variables_Mutation_MDeleteListMulti._({
        ..._instance._$data,
        if (listIds != _undefined && listIds != null)
          'listIds': (listIds as List<String>),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MDeleteListMulti<TRes>
    implements CopyWith_Variables_Mutation_MDeleteListMulti<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MDeleteListMulti(this._res);

  TRes _res;

  call({
    List<String>? listIds,
    String? workspaceId,
  }) =>
      _res;
}

class Mutation_MDeleteListMulti {
  Mutation_MDeleteListMulti({
    required this.mDeleteListMulti,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MDeleteListMulti.fromJson(Map<String, dynamic> json) {
    final l$mDeleteListMulti = json['mDeleteListMulti'];
    final l$$__typename = json['__typename'];
    return Mutation_MDeleteListMulti(
      mDeleteListMulti: (l$mDeleteListMulti as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool mDeleteListMulti;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mDeleteListMulti = mDeleteListMulti;
    _resultData['mDeleteListMulti'] = l$mDeleteListMulti;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mDeleteListMulti = mDeleteListMulti;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mDeleteListMulti,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MDeleteListMulti ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mDeleteListMulti = mDeleteListMulti;
    final lOther$mDeleteListMulti = other.mDeleteListMulti;
    if (l$mDeleteListMulti != lOther$mDeleteListMulti) {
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

extension UtilityExtension_Mutation_MDeleteListMulti
    on Mutation_MDeleteListMulti {
  CopyWith_Mutation_MDeleteListMulti<Mutation_MDeleteListMulti> get copyWith =>
      CopyWith_Mutation_MDeleteListMulti(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MDeleteListMulti<TRes> {
  factory CopyWith_Mutation_MDeleteListMulti(
    Mutation_MDeleteListMulti instance,
    TRes Function(Mutation_MDeleteListMulti) then,
  ) = _CopyWithImpl_Mutation_MDeleteListMulti;

  factory CopyWith_Mutation_MDeleteListMulti.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MDeleteListMulti;

  TRes call({
    bool? mDeleteListMulti,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MDeleteListMulti<TRes>
    implements CopyWith_Mutation_MDeleteListMulti<TRes> {
  _CopyWithImpl_Mutation_MDeleteListMulti(
    this._instance,
    this._then,
  );

  final Mutation_MDeleteListMulti _instance;

  final TRes Function(Mutation_MDeleteListMulti) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mDeleteListMulti = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MDeleteListMulti(
        mDeleteListMulti:
            mDeleteListMulti == _undefined || mDeleteListMulti == null
                ? _instance.mDeleteListMulti
                : (mDeleteListMulti as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MDeleteListMulti<TRes>
    implements CopyWith_Mutation_MDeleteListMulti<TRes> {
  _CopyWithStubImpl_Mutation_MDeleteListMulti(this._res);

  TRes _res;

  call({
    bool? mDeleteListMulti,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationMDeleteListMulti = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MDeleteListMulti'),
    variableDefinitions: [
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
        name: NameNode(value: 'mDeleteListMulti'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'listIds'),
            value: VariableNode(name: NameNode(value: 'listIds')),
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
Mutation_MDeleteListMulti _parserFn_Mutation_MDeleteListMulti(
        Map<String, dynamic> data) =>
    Mutation_MDeleteListMulti.fromJson(data);
typedef OnMutationCompleted_Mutation_MDeleteListMulti = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MDeleteListMulti?,
);

class Options_Mutation_MDeleteListMulti
    extends graphql.MutationOptions<Mutation_MDeleteListMulti> {
  Options_Mutation_MDeleteListMulti({
    String? operationName,
    required Variables_Mutation_MDeleteListMulti variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteListMulti? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MDeleteListMulti? onCompleted,
    graphql.OnMutationUpdate<Mutation_MDeleteListMulti>? update,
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
                        : _parserFn_Mutation_MDeleteListMulti(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMDeleteListMulti,
          parserFn: _parserFn_Mutation_MDeleteListMulti,
        );

  final OnMutationCompleted_Mutation_MDeleteListMulti? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MDeleteListMulti
    extends graphql.WatchQueryOptions<Mutation_MDeleteListMulti> {
  WatchOptions_Mutation_MDeleteListMulti({
    String? operationName,
    required Variables_Mutation_MDeleteListMulti variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteListMulti? typedOptimisticResult,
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
          document: documentNodeMutationMDeleteListMulti,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MDeleteListMulti,
        );
}

extension ClientExtension_Mutation_MDeleteListMulti on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MDeleteListMulti>>
      mutate_MDeleteListMulti(
              Options_Mutation_MDeleteListMulti options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MDeleteListMulti>
      watchMutation_MDeleteListMulti(
              WatchOptions_Mutation_MDeleteListMulti options) =>
          this.watchMutation(options);
}

class Mutation_MDeleteListMulti_HookResult {
  Mutation_MDeleteListMulti_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MDeleteListMulti runMutation;

  final graphql.QueryResult<Mutation_MDeleteListMulti> result;
}

Mutation_MDeleteListMulti_HookResult useMutation_MDeleteListMulti(
    [WidgetOptions_Mutation_MDeleteListMulti? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MDeleteListMulti());
  return Mutation_MDeleteListMulti_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MDeleteListMulti>
    useWatchMutation_MDeleteListMulti(
            WatchOptions_Mutation_MDeleteListMulti options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MDeleteListMulti
    extends graphql.MutationOptions<Mutation_MDeleteListMulti> {
  WidgetOptions_Mutation_MDeleteListMulti({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteListMulti? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MDeleteListMulti? onCompleted,
    graphql.OnMutationUpdate<Mutation_MDeleteListMulti>? update,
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
                        : _parserFn_Mutation_MDeleteListMulti(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMDeleteListMulti,
          parserFn: _parserFn_Mutation_MDeleteListMulti,
        );

  final OnMutationCompleted_Mutation_MDeleteListMulti? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MDeleteListMulti
    = graphql.MultiSourceResult<Mutation_MDeleteListMulti> Function(
  Variables_Mutation_MDeleteListMulti, {
  Object? optimisticResult,
  Mutation_MDeleteListMulti? typedOptimisticResult,
});
typedef Builder_Mutation_MDeleteListMulti = widgets.Widget Function(
  RunMutation_Mutation_MDeleteListMulti,
  graphql.QueryResult<Mutation_MDeleteListMulti>?,
);

class Mutation_MDeleteListMulti_Widget
    extends graphql_flutter.Mutation<Mutation_MDeleteListMulti> {
  Mutation_MDeleteListMulti_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MDeleteListMulti? options,
    required Builder_Mutation_MDeleteListMulti builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MDeleteListMulti(),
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
