// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MDeleteWorkspace {
  factory Variables_Mutation_MDeleteWorkspace({required String workspaceId}) =>
      Variables_Mutation_MDeleteWorkspace._({
        r'workspaceId': workspaceId,
      });

  Variables_Mutation_MDeleteWorkspace._(this._$data);

  factory Variables_Mutation_MDeleteWorkspace.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Mutation_MDeleteWorkspace._(result$data);
  }

  Map<String, dynamic> _$data;

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Mutation_MDeleteWorkspace<
          Variables_Mutation_MDeleteWorkspace>
      get copyWith => CopyWith_Variables_Mutation_MDeleteWorkspace(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MDeleteWorkspace ||
        runtimeType != other.runtimeType) {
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
    final l$workspaceId = workspaceId;
    return Object.hashAll([l$workspaceId]);
  }
}

abstract class CopyWith_Variables_Mutation_MDeleteWorkspace<TRes> {
  factory CopyWith_Variables_Mutation_MDeleteWorkspace(
    Variables_Mutation_MDeleteWorkspace instance,
    TRes Function(Variables_Mutation_MDeleteWorkspace) then,
  ) = _CopyWithImpl_Variables_Mutation_MDeleteWorkspace;

  factory CopyWith_Variables_Mutation_MDeleteWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MDeleteWorkspace;

  TRes call({String? workspaceId});
}

class _CopyWithImpl_Variables_Mutation_MDeleteWorkspace<TRes>
    implements CopyWith_Variables_Mutation_MDeleteWorkspace<TRes> {
  _CopyWithImpl_Variables_Mutation_MDeleteWorkspace(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MDeleteWorkspace _instance;

  final TRes Function(Variables_Mutation_MDeleteWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? workspaceId = _undefined}) =>
      _then(Variables_Mutation_MDeleteWorkspace._({
        ..._instance._$data,
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MDeleteWorkspace<TRes>
    implements CopyWith_Variables_Mutation_MDeleteWorkspace<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MDeleteWorkspace(this._res);

  TRes _res;

  call({String? workspaceId}) => _res;
}

class Mutation_MDeleteWorkspace {
  Mutation_MDeleteWorkspace({
    required this.mDeleteWorkspace,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MDeleteWorkspace.fromJson(Map<String, dynamic> json) {
    final l$mDeleteWorkspace = json['mDeleteWorkspace'];
    final l$$__typename = json['__typename'];
    return Mutation_MDeleteWorkspace(
      mDeleteWorkspace: (l$mDeleteWorkspace as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool mDeleteWorkspace;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mDeleteWorkspace = mDeleteWorkspace;
    _resultData['mDeleteWorkspace'] = l$mDeleteWorkspace;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mDeleteWorkspace = mDeleteWorkspace;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mDeleteWorkspace,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MDeleteWorkspace ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mDeleteWorkspace = mDeleteWorkspace;
    final lOther$mDeleteWorkspace = other.mDeleteWorkspace;
    if (l$mDeleteWorkspace != lOther$mDeleteWorkspace) {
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

extension UtilityExtension_Mutation_MDeleteWorkspace
    on Mutation_MDeleteWorkspace {
  CopyWith_Mutation_MDeleteWorkspace<Mutation_MDeleteWorkspace> get copyWith =>
      CopyWith_Mutation_MDeleteWorkspace(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MDeleteWorkspace<TRes> {
  factory CopyWith_Mutation_MDeleteWorkspace(
    Mutation_MDeleteWorkspace instance,
    TRes Function(Mutation_MDeleteWorkspace) then,
  ) = _CopyWithImpl_Mutation_MDeleteWorkspace;

  factory CopyWith_Mutation_MDeleteWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MDeleteWorkspace;

  TRes call({
    bool? mDeleteWorkspace,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MDeleteWorkspace<TRes>
    implements CopyWith_Mutation_MDeleteWorkspace<TRes> {
  _CopyWithImpl_Mutation_MDeleteWorkspace(
    this._instance,
    this._then,
  );

  final Mutation_MDeleteWorkspace _instance;

  final TRes Function(Mutation_MDeleteWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mDeleteWorkspace = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MDeleteWorkspace(
        mDeleteWorkspace:
            mDeleteWorkspace == _undefined || mDeleteWorkspace == null
                ? _instance.mDeleteWorkspace
                : (mDeleteWorkspace as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MDeleteWorkspace<TRes>
    implements CopyWith_Mutation_MDeleteWorkspace<TRes> {
  _CopyWithStubImpl_Mutation_MDeleteWorkspace(this._res);

  TRes _res;

  call({
    bool? mDeleteWorkspace,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationMDeleteWorkspace = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MDeleteWorkspace'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'workspaceId')),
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
        name: NameNode(value: 'mDeleteWorkspace'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
          )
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
Mutation_MDeleteWorkspace _parserFn_Mutation_MDeleteWorkspace(
        Map<String, dynamic> data) =>
    Mutation_MDeleteWorkspace.fromJson(data);
typedef OnMutationCompleted_Mutation_MDeleteWorkspace = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MDeleteWorkspace?,
);

class Options_Mutation_MDeleteWorkspace
    extends graphql.MutationOptions<Mutation_MDeleteWorkspace> {
  Options_Mutation_MDeleteWorkspace({
    String? operationName,
    required Variables_Mutation_MDeleteWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MDeleteWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_MDeleteWorkspace>? update,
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
                        : _parserFn_Mutation_MDeleteWorkspace(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMDeleteWorkspace,
          parserFn: _parserFn_Mutation_MDeleteWorkspace,
        );

  final OnMutationCompleted_Mutation_MDeleteWorkspace? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MDeleteWorkspace
    extends graphql.WatchQueryOptions<Mutation_MDeleteWorkspace> {
  WatchOptions_Mutation_MDeleteWorkspace({
    String? operationName,
    required Variables_Mutation_MDeleteWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteWorkspace? typedOptimisticResult,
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
          document: documentNodeMutationMDeleteWorkspace,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MDeleteWorkspace,
        );
}

extension ClientExtension_Mutation_MDeleteWorkspace on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MDeleteWorkspace>>
      mutate_MDeleteWorkspace(
              Options_Mutation_MDeleteWorkspace options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MDeleteWorkspace>
      watchMutation_MDeleteWorkspace(
              WatchOptions_Mutation_MDeleteWorkspace options) =>
          this.watchMutation(options);
}

class Mutation_MDeleteWorkspace_HookResult {
  Mutation_MDeleteWorkspace_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MDeleteWorkspace runMutation;

  final graphql.QueryResult<Mutation_MDeleteWorkspace> result;
}

Mutation_MDeleteWorkspace_HookResult useMutation_MDeleteWorkspace(
    [WidgetOptions_Mutation_MDeleteWorkspace? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MDeleteWorkspace());
  return Mutation_MDeleteWorkspace_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MDeleteWorkspace>
    useWatchMutation_MDeleteWorkspace(
            WatchOptions_Mutation_MDeleteWorkspace options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MDeleteWorkspace
    extends graphql.MutationOptions<Mutation_MDeleteWorkspace> {
  WidgetOptions_Mutation_MDeleteWorkspace({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MDeleteWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MDeleteWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_MDeleteWorkspace>? update,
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
                        : _parserFn_Mutation_MDeleteWorkspace(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMDeleteWorkspace,
          parserFn: _parserFn_Mutation_MDeleteWorkspace,
        );

  final OnMutationCompleted_Mutation_MDeleteWorkspace? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MDeleteWorkspace
    = graphql.MultiSourceResult<Mutation_MDeleteWorkspace> Function(
  Variables_Mutation_MDeleteWorkspace, {
  Object? optimisticResult,
  Mutation_MDeleteWorkspace? typedOptimisticResult,
});
typedef Builder_Mutation_MDeleteWorkspace = widgets.Widget Function(
  RunMutation_Mutation_MDeleteWorkspace,
  graphql.QueryResult<Mutation_MDeleteWorkspace>?,
);

class Mutation_MDeleteWorkspace_Widget
    extends graphql_flutter.Mutation<Mutation_MDeleteWorkspace> {
  Mutation_MDeleteWorkspace_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MDeleteWorkspace? options,
    required Builder_Mutation_MDeleteWorkspace builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MDeleteWorkspace(),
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
