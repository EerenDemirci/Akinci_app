// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_CreateInvitationLinkForWorkspace {
  factory Variables_Mutation_CreateInvitationLinkForWorkspace(
          {required String workspaceId}) =>
      Variables_Mutation_CreateInvitationLinkForWorkspace._({
        r'workspaceId': workspaceId,
      });

  Variables_Mutation_CreateInvitationLinkForWorkspace._(this._$data);

  factory Variables_Mutation_CreateInvitationLinkForWorkspace.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Mutation_CreateInvitationLinkForWorkspace._(result$data);
  }

  Map<String, dynamic> _$data;

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Mutation_CreateInvitationLinkForWorkspace<
          Variables_Mutation_CreateInvitationLinkForWorkspace>
      get copyWith =>
          CopyWith_Variables_Mutation_CreateInvitationLinkForWorkspace(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_CreateInvitationLinkForWorkspace ||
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

abstract class CopyWith_Variables_Mutation_CreateInvitationLinkForWorkspace<
    TRes> {
  factory CopyWith_Variables_Mutation_CreateInvitationLinkForWorkspace(
    Variables_Mutation_CreateInvitationLinkForWorkspace instance,
    TRes Function(Variables_Mutation_CreateInvitationLinkForWorkspace) then,
  ) = _CopyWithImpl_Variables_Mutation_CreateInvitationLinkForWorkspace;

  factory CopyWith_Variables_Mutation_CreateInvitationLinkForWorkspace.stub(
          TRes res) =
      _CopyWithStubImpl_Variables_Mutation_CreateInvitationLinkForWorkspace;

  TRes call({String? workspaceId});
}

class _CopyWithImpl_Variables_Mutation_CreateInvitationLinkForWorkspace<TRes>
    implements
        CopyWith_Variables_Mutation_CreateInvitationLinkForWorkspace<TRes> {
  _CopyWithImpl_Variables_Mutation_CreateInvitationLinkForWorkspace(
    this._instance,
    this._then,
  );

  final Variables_Mutation_CreateInvitationLinkForWorkspace _instance;

  final TRes Function(Variables_Mutation_CreateInvitationLinkForWorkspace)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? workspaceId = _undefined}) =>
      _then(Variables_Mutation_CreateInvitationLinkForWorkspace._({
        ..._instance._$data,
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_CreateInvitationLinkForWorkspace<
        TRes>
    implements
        CopyWith_Variables_Mutation_CreateInvitationLinkForWorkspace<TRes> {
  _CopyWithStubImpl_Variables_Mutation_CreateInvitationLinkForWorkspace(
      this._res);

  TRes _res;

  call({String? workspaceId}) => _res;
}

class Mutation_CreateInvitationLinkForWorkspace {
  Mutation_CreateInvitationLinkForWorkspace({
    required this.createInvitationLinkForWorkspace,
    this.$__typename = 'Mutation',
  });

  factory Mutation_CreateInvitationLinkForWorkspace.fromJson(
      Map<String, dynamic> json) {
    final l$createInvitationLinkForWorkspace =
        json['createInvitationLinkForWorkspace'];
    final l$$__typename = json['__typename'];
    return Mutation_CreateInvitationLinkForWorkspace(
      createInvitationLinkForWorkspace:
          (l$createInvitationLinkForWorkspace as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String createInvitationLinkForWorkspace;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createInvitationLinkForWorkspace = createInvitationLinkForWorkspace;
    _resultData['createInvitationLinkForWorkspace'] =
        l$createInvitationLinkForWorkspace;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createInvitationLinkForWorkspace = createInvitationLinkForWorkspace;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createInvitationLinkForWorkspace,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_CreateInvitationLinkForWorkspace ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createInvitationLinkForWorkspace = createInvitationLinkForWorkspace;
    final lOther$createInvitationLinkForWorkspace =
        other.createInvitationLinkForWorkspace;
    if (l$createInvitationLinkForWorkspace !=
        lOther$createInvitationLinkForWorkspace) {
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

extension UtilityExtension_Mutation_CreateInvitationLinkForWorkspace
    on Mutation_CreateInvitationLinkForWorkspace {
  CopyWith_Mutation_CreateInvitationLinkForWorkspace<
          Mutation_CreateInvitationLinkForWorkspace>
      get copyWith => CopyWith_Mutation_CreateInvitationLinkForWorkspace(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_CreateInvitationLinkForWorkspace<TRes> {
  factory CopyWith_Mutation_CreateInvitationLinkForWorkspace(
    Mutation_CreateInvitationLinkForWorkspace instance,
    TRes Function(Mutation_CreateInvitationLinkForWorkspace) then,
  ) = _CopyWithImpl_Mutation_CreateInvitationLinkForWorkspace;

  factory CopyWith_Mutation_CreateInvitationLinkForWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Mutation_CreateInvitationLinkForWorkspace;

  TRes call({
    String? createInvitationLinkForWorkspace,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_CreateInvitationLinkForWorkspace<TRes>
    implements CopyWith_Mutation_CreateInvitationLinkForWorkspace<TRes> {
  _CopyWithImpl_Mutation_CreateInvitationLinkForWorkspace(
    this._instance,
    this._then,
  );

  final Mutation_CreateInvitationLinkForWorkspace _instance;

  final TRes Function(Mutation_CreateInvitationLinkForWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createInvitationLinkForWorkspace = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_CreateInvitationLinkForWorkspace(
        createInvitationLinkForWorkspace:
            createInvitationLinkForWorkspace == _undefined ||
                    createInvitationLinkForWorkspace == null
                ? _instance.createInvitationLinkForWorkspace
                : (createInvitationLinkForWorkspace as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_CreateInvitationLinkForWorkspace<TRes>
    implements CopyWith_Mutation_CreateInvitationLinkForWorkspace<TRes> {
  _CopyWithStubImpl_Mutation_CreateInvitationLinkForWorkspace(this._res);

  TRes _res;

  call({
    String? createInvitationLinkForWorkspace,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationCreateInvitationLinkForWorkspace =
    DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'CreateInvitationLinkForWorkspace'),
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
        name: NameNode(value: 'createInvitationLinkForWorkspace'),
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
Mutation_CreateInvitationLinkForWorkspace
    _parserFn_Mutation_CreateInvitationLinkForWorkspace(
            Map<String, dynamic> data) =>
        Mutation_CreateInvitationLinkForWorkspace.fromJson(data);
typedef OnMutationCompleted_Mutation_CreateInvitationLinkForWorkspace
    = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_CreateInvitationLinkForWorkspace?,
);

class Options_Mutation_CreateInvitationLinkForWorkspace
    extends graphql.MutationOptions<Mutation_CreateInvitationLinkForWorkspace> {
  Options_Mutation_CreateInvitationLinkForWorkspace({
    String? operationName,
    required Variables_Mutation_CreateInvitationLinkForWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_CreateInvitationLinkForWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_CreateInvitationLinkForWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_CreateInvitationLinkForWorkspace>? update,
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
                        : _parserFn_Mutation_CreateInvitationLinkForWorkspace(
                            data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCreateInvitationLinkForWorkspace,
          parserFn: _parserFn_Mutation_CreateInvitationLinkForWorkspace,
        );

  final OnMutationCompleted_Mutation_CreateInvitationLinkForWorkspace?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_CreateInvitationLinkForWorkspace extends graphql
    .WatchQueryOptions<Mutation_CreateInvitationLinkForWorkspace> {
  WatchOptions_Mutation_CreateInvitationLinkForWorkspace({
    String? operationName,
    required Variables_Mutation_CreateInvitationLinkForWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_CreateInvitationLinkForWorkspace? typedOptimisticResult,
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
          document: documentNodeMutationCreateInvitationLinkForWorkspace,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_CreateInvitationLinkForWorkspace,
        );
}

extension ClientExtension_Mutation_CreateInvitationLinkForWorkspace
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_CreateInvitationLinkForWorkspace>>
      mutate_CreateInvitationLinkForWorkspace(
              Options_Mutation_CreateInvitationLinkForWorkspace
                  options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_CreateInvitationLinkForWorkspace>
      watchMutation_CreateInvitationLinkForWorkspace(
              WatchOptions_Mutation_CreateInvitationLinkForWorkspace options) =>
          this.watchMutation(options);
}

class Mutation_CreateInvitationLinkForWorkspace_HookResult {
  Mutation_CreateInvitationLinkForWorkspace_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_CreateInvitationLinkForWorkspace runMutation;

  final graphql.QueryResult<Mutation_CreateInvitationLinkForWorkspace> result;
}

Mutation_CreateInvitationLinkForWorkspace_HookResult
    useMutation_CreateInvitationLinkForWorkspace(
        [WidgetOptions_Mutation_CreateInvitationLinkForWorkspace? options]) {
  final result = graphql_flutter.useMutation(
      options ?? WidgetOptions_Mutation_CreateInvitationLinkForWorkspace());
  return Mutation_CreateInvitationLinkForWorkspace_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_CreateInvitationLinkForWorkspace>
    useWatchMutation_CreateInvitationLinkForWorkspace(
            WatchOptions_Mutation_CreateInvitationLinkForWorkspace options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_CreateInvitationLinkForWorkspace
    extends graphql.MutationOptions<Mutation_CreateInvitationLinkForWorkspace> {
  WidgetOptions_Mutation_CreateInvitationLinkForWorkspace({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_CreateInvitationLinkForWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_CreateInvitationLinkForWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_CreateInvitationLinkForWorkspace>? update,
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
                        : _parserFn_Mutation_CreateInvitationLinkForWorkspace(
                            data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCreateInvitationLinkForWorkspace,
          parserFn: _parserFn_Mutation_CreateInvitationLinkForWorkspace,
        );

  final OnMutationCompleted_Mutation_CreateInvitationLinkForWorkspace?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_CreateInvitationLinkForWorkspace
    = graphql.MultiSourceResult<Mutation_CreateInvitationLinkForWorkspace>
        Function(
  Variables_Mutation_CreateInvitationLinkForWorkspace, {
  Object? optimisticResult,
  Mutation_CreateInvitationLinkForWorkspace? typedOptimisticResult,
});
typedef Builder_Mutation_CreateInvitationLinkForWorkspace = widgets.Widget
    Function(
  RunMutation_Mutation_CreateInvitationLinkForWorkspace,
  graphql.QueryResult<Mutation_CreateInvitationLinkForWorkspace>?,
);

class Mutation_CreateInvitationLinkForWorkspace_Widget extends graphql_flutter
    .Mutation<Mutation_CreateInvitationLinkForWorkspace> {
  Mutation_CreateInvitationLinkForWorkspace_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_CreateInvitationLinkForWorkspace? options,
    required Builder_Mutation_CreateInvitationLinkForWorkspace builder,
  }) : super(
          key: key,
          options: options ??
              WidgetOptions_Mutation_CreateInvitationLinkForWorkspace(),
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
