// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MRemoveUserFromWorkspace {
  factory Variables_Mutation_MRemoveUserFromWorkspace({
    required String userId,
    required String workspaceId,
  }) =>
      Variables_Mutation_MRemoveUserFromWorkspace._({
        r'userId': userId,
        r'workspaceId': workspaceId,
      });

  Variables_Mutation_MRemoveUserFromWorkspace._(this._$data);

  factory Variables_Mutation_MRemoveUserFromWorkspace.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$userId = data['userId'];
    result$data['userId'] = (l$userId as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Mutation_MRemoveUserFromWorkspace._(result$data);
  }

  Map<String, dynamic> _$data;

  String get userId => (_$data['userId'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$userId = userId;
    result$data['userId'] = l$userId;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Mutation_MRemoveUserFromWorkspace<
          Variables_Mutation_MRemoveUserFromWorkspace>
      get copyWith => CopyWith_Variables_Mutation_MRemoveUserFromWorkspace(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MRemoveUserFromWorkspace ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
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
    final l$userId = userId;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      l$userId,
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MRemoveUserFromWorkspace<TRes> {
  factory CopyWith_Variables_Mutation_MRemoveUserFromWorkspace(
    Variables_Mutation_MRemoveUserFromWorkspace instance,
    TRes Function(Variables_Mutation_MRemoveUserFromWorkspace) then,
  ) = _CopyWithImpl_Variables_Mutation_MRemoveUserFromWorkspace;

  factory CopyWith_Variables_Mutation_MRemoveUserFromWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MRemoveUserFromWorkspace;

  TRes call({
    String? userId,
    String? workspaceId,
  });
}

class _CopyWithImpl_Variables_Mutation_MRemoveUserFromWorkspace<TRes>
    implements CopyWith_Variables_Mutation_MRemoveUserFromWorkspace<TRes> {
  _CopyWithImpl_Variables_Mutation_MRemoveUserFromWorkspace(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MRemoveUserFromWorkspace _instance;

  final TRes Function(Variables_Mutation_MRemoveUserFromWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userId = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Variables_Mutation_MRemoveUserFromWorkspace._({
        ..._instance._$data,
        if (userId != _undefined && userId != null)
          'userId': (userId as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MRemoveUserFromWorkspace<TRes>
    implements CopyWith_Variables_Mutation_MRemoveUserFromWorkspace<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MRemoveUserFromWorkspace(this._res);

  TRes _res;

  call({
    String? userId,
    String? workspaceId,
  }) =>
      _res;
}

class Mutation_MRemoveUserFromWorkspace {
  Mutation_MRemoveUserFromWorkspace({
    required this.mRemoveUserFromWorkspace,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MRemoveUserFromWorkspace.fromJson(
      Map<String, dynamic> json) {
    final l$mRemoveUserFromWorkspace = json['mRemoveUserFromWorkspace'];
    final l$$__typename = json['__typename'];
    return Mutation_MRemoveUserFromWorkspace(
      mRemoveUserFromWorkspace:
          Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace.fromJson(
              (l$mRemoveUserFromWorkspace as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace
      mRemoveUserFromWorkspace;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mRemoveUserFromWorkspace = mRemoveUserFromWorkspace;
    _resultData['mRemoveUserFromWorkspace'] =
        l$mRemoveUserFromWorkspace.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mRemoveUserFromWorkspace = mRemoveUserFromWorkspace;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mRemoveUserFromWorkspace,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MRemoveUserFromWorkspace ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mRemoveUserFromWorkspace = mRemoveUserFromWorkspace;
    final lOther$mRemoveUserFromWorkspace = other.mRemoveUserFromWorkspace;
    if (l$mRemoveUserFromWorkspace != lOther$mRemoveUserFromWorkspace) {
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

extension UtilityExtension_Mutation_MRemoveUserFromWorkspace
    on Mutation_MRemoveUserFromWorkspace {
  CopyWith_Mutation_MRemoveUserFromWorkspace<Mutation_MRemoveUserFromWorkspace>
      get copyWith => CopyWith_Mutation_MRemoveUserFromWorkspace(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MRemoveUserFromWorkspace<TRes> {
  factory CopyWith_Mutation_MRemoveUserFromWorkspace(
    Mutation_MRemoveUserFromWorkspace instance,
    TRes Function(Mutation_MRemoveUserFromWorkspace) then,
  ) = _CopyWithImpl_Mutation_MRemoveUserFromWorkspace;

  factory CopyWith_Mutation_MRemoveUserFromWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MRemoveUserFromWorkspace;

  TRes call({
    Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace?
        mRemoveUserFromWorkspace,
    String? $__typename,
  });
  CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<TRes>
      get mRemoveUserFromWorkspace;
}

class _CopyWithImpl_Mutation_MRemoveUserFromWorkspace<TRes>
    implements CopyWith_Mutation_MRemoveUserFromWorkspace<TRes> {
  _CopyWithImpl_Mutation_MRemoveUserFromWorkspace(
    this._instance,
    this._then,
  );

  final Mutation_MRemoveUserFromWorkspace _instance;

  final TRes Function(Mutation_MRemoveUserFromWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mRemoveUserFromWorkspace = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MRemoveUserFromWorkspace(
        mRemoveUserFromWorkspace: mRemoveUserFromWorkspace == _undefined ||
                mRemoveUserFromWorkspace == null
            ? _instance.mRemoveUserFromWorkspace
            : (mRemoveUserFromWorkspace
                as Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<TRes>
      get mRemoveUserFromWorkspace {
    final local$mRemoveUserFromWorkspace = _instance.mRemoveUserFromWorkspace;
    return CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace(
        local$mRemoveUserFromWorkspace,
        (e) => call(mRemoveUserFromWorkspace: e));
  }
}

class _CopyWithStubImpl_Mutation_MRemoveUserFromWorkspace<TRes>
    implements CopyWith_Mutation_MRemoveUserFromWorkspace<TRes> {
  _CopyWithStubImpl_Mutation_MRemoveUserFromWorkspace(this._res);

  TRes _res;

  call({
    Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace?
        mRemoveUserFromWorkspace,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<TRes>
      get mRemoveUserFromWorkspace =>
          CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace
              .stub(_res);
}

const documentNodeMutationMRemoveUserFromWorkspace = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MRemoveUserFromWorkspace'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'userId')),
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
        name: NameNode(value: 'mRemoveUserFromWorkspace'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'userId'),
            value: VariableNode(name: NameNode(value: 'userId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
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
Mutation_MRemoveUserFromWorkspace _parserFn_Mutation_MRemoveUserFromWorkspace(
        Map<String, dynamic> data) =>
    Mutation_MRemoveUserFromWorkspace.fromJson(data);
typedef OnMutationCompleted_Mutation_MRemoveUserFromWorkspace = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation_MRemoveUserFromWorkspace?,
);

class Options_Mutation_MRemoveUserFromWorkspace
    extends graphql.MutationOptions<Mutation_MRemoveUserFromWorkspace> {
  Options_Mutation_MRemoveUserFromWorkspace({
    String? operationName,
    required Variables_Mutation_MRemoveUserFromWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRemoveUserFromWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRemoveUserFromWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRemoveUserFromWorkspace>? update,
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
                        : _parserFn_Mutation_MRemoveUserFromWorkspace(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRemoveUserFromWorkspace,
          parserFn: _parserFn_Mutation_MRemoveUserFromWorkspace,
        );

  final OnMutationCompleted_Mutation_MRemoveUserFromWorkspace?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MRemoveUserFromWorkspace
    extends graphql.WatchQueryOptions<Mutation_MRemoveUserFromWorkspace> {
  WatchOptions_Mutation_MRemoveUserFromWorkspace({
    String? operationName,
    required Variables_Mutation_MRemoveUserFromWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRemoveUserFromWorkspace? typedOptimisticResult,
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
          document: documentNodeMutationMRemoveUserFromWorkspace,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MRemoveUserFromWorkspace,
        );
}

extension ClientExtension_Mutation_MRemoveUserFromWorkspace
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MRemoveUserFromWorkspace>>
      mutate_MRemoveUserFromWorkspace(
              Options_Mutation_MRemoveUserFromWorkspace options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MRemoveUserFromWorkspace>
      watchMutation_MRemoveUserFromWorkspace(
              WatchOptions_Mutation_MRemoveUserFromWorkspace options) =>
          this.watchMutation(options);
}

class Mutation_MRemoveUserFromWorkspace_HookResult {
  Mutation_MRemoveUserFromWorkspace_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MRemoveUserFromWorkspace runMutation;

  final graphql.QueryResult<Mutation_MRemoveUserFromWorkspace> result;
}

Mutation_MRemoveUserFromWorkspace_HookResult
    useMutation_MRemoveUserFromWorkspace(
        [WidgetOptions_Mutation_MRemoveUserFromWorkspace? options]) {
  final result = graphql_flutter.useMutation(
      options ?? WidgetOptions_Mutation_MRemoveUserFromWorkspace());
  return Mutation_MRemoveUserFromWorkspace_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MRemoveUserFromWorkspace>
    useWatchMutation_MRemoveUserFromWorkspace(
            WatchOptions_Mutation_MRemoveUserFromWorkspace options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MRemoveUserFromWorkspace
    extends graphql.MutationOptions<Mutation_MRemoveUserFromWorkspace> {
  WidgetOptions_Mutation_MRemoveUserFromWorkspace({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRemoveUserFromWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRemoveUserFromWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRemoveUserFromWorkspace>? update,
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
                        : _parserFn_Mutation_MRemoveUserFromWorkspace(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRemoveUserFromWorkspace,
          parserFn: _parserFn_Mutation_MRemoveUserFromWorkspace,
        );

  final OnMutationCompleted_Mutation_MRemoveUserFromWorkspace?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MRemoveUserFromWorkspace
    = graphql.MultiSourceResult<Mutation_MRemoveUserFromWorkspace> Function(
  Variables_Mutation_MRemoveUserFromWorkspace, {
  Object? optimisticResult,
  Mutation_MRemoveUserFromWorkspace? typedOptimisticResult,
});
typedef Builder_Mutation_MRemoveUserFromWorkspace = widgets.Widget Function(
  RunMutation_Mutation_MRemoveUserFromWorkspace,
  graphql.QueryResult<Mutation_MRemoveUserFromWorkspace>?,
);

class Mutation_MRemoveUserFromWorkspace_Widget
    extends graphql_flutter.Mutation<Mutation_MRemoveUserFromWorkspace> {
  Mutation_MRemoveUserFromWorkspace_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MRemoveUserFromWorkspace? options,
    required Builder_Mutation_MRemoveUserFromWorkspace builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MRemoveUserFromWorkspace(),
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

class Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace {
  Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace({
    required this.id,
    this.$__typename = 'Workspace',
  });

  factory Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace(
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
    if (other is! Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace ||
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

extension UtilityExtension_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace
    on Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace {
  CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<
          Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace>
      get copyWith =>
          CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<
    TRes> {
  factory CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace(
    Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace instance,
    TRes Function(Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace)
        then,
  ) = _CopyWithImpl_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace;

  factory CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<
        TRes>
    implements
        CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<
            TRes> {
  _CopyWithImpl_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace(
    this._instance,
    this._then,
  );

  final Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace _instance;

  final TRes Function(
      Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<
        TRes>
    implements
        CopyWith_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace<
            TRes> {
  _CopyWithStubImpl_Mutation_MRemoveUserFromWorkspace_mRemoveUserFromWorkspace(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
