// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MCreateWorkspace {
  factory Variables_Mutation_MCreateWorkspace(
          {required Input_MobileCreateWorkspaceInput createWorkspaceInput}) =>
      Variables_Mutation_MCreateWorkspace._({
        r'createWorkspaceInput': createWorkspaceInput,
      });

  Variables_Mutation_MCreateWorkspace._(this._$data);

  factory Variables_Mutation_MCreateWorkspace.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$createWorkspaceInput = data['createWorkspaceInput'];
    result$data['createWorkspaceInput'] =
        Input_MobileCreateWorkspaceInput.fromJson(
            (l$createWorkspaceInput as Map<String, dynamic>));
    return Variables_Mutation_MCreateWorkspace._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_MobileCreateWorkspaceInput get createWorkspaceInput =>
      (_$data['createWorkspaceInput'] as Input_MobileCreateWorkspaceInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$createWorkspaceInput = createWorkspaceInput;
    result$data['createWorkspaceInput'] = l$createWorkspaceInput.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MCreateWorkspace<
          Variables_Mutation_MCreateWorkspace>
      get copyWith => CopyWith_Variables_Mutation_MCreateWorkspace(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MCreateWorkspace ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createWorkspaceInput = createWorkspaceInput;
    final lOther$createWorkspaceInput = other.createWorkspaceInput;
    if (l$createWorkspaceInput != lOther$createWorkspaceInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$createWorkspaceInput = createWorkspaceInput;
    return Object.hashAll([l$createWorkspaceInput]);
  }
}

abstract class CopyWith_Variables_Mutation_MCreateWorkspace<TRes> {
  factory CopyWith_Variables_Mutation_MCreateWorkspace(
    Variables_Mutation_MCreateWorkspace instance,
    TRes Function(Variables_Mutation_MCreateWorkspace) then,
  ) = _CopyWithImpl_Variables_Mutation_MCreateWorkspace;

  factory CopyWith_Variables_Mutation_MCreateWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MCreateWorkspace;

  TRes call({Input_MobileCreateWorkspaceInput? createWorkspaceInput});
}

class _CopyWithImpl_Variables_Mutation_MCreateWorkspace<TRes>
    implements CopyWith_Variables_Mutation_MCreateWorkspace<TRes> {
  _CopyWithImpl_Variables_Mutation_MCreateWorkspace(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MCreateWorkspace _instance;

  final TRes Function(Variables_Mutation_MCreateWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? createWorkspaceInput = _undefined}) =>
      _then(Variables_Mutation_MCreateWorkspace._({
        ..._instance._$data,
        if (createWorkspaceInput != _undefined && createWorkspaceInput != null)
          'createWorkspaceInput':
              (createWorkspaceInput as Input_MobileCreateWorkspaceInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MCreateWorkspace<TRes>
    implements CopyWith_Variables_Mutation_MCreateWorkspace<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MCreateWorkspace(this._res);

  TRes _res;

  call({Input_MobileCreateWorkspaceInput? createWorkspaceInput}) => _res;
}

class Mutation_MCreateWorkspace {
  Mutation_MCreateWorkspace({
    required this.mCreateWorkspace,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MCreateWorkspace.fromJson(Map<String, dynamic> json) {
    final l$mCreateWorkspace = json['mCreateWorkspace'];
    final l$$__typename = json['__typename'];
    return Mutation_MCreateWorkspace(
      mCreateWorkspace: Mutation_MCreateWorkspace_mCreateWorkspace.fromJson(
          (l$mCreateWorkspace as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MCreateWorkspace_mCreateWorkspace mCreateWorkspace;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mCreateWorkspace = mCreateWorkspace;
    _resultData['mCreateWorkspace'] = l$mCreateWorkspace.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mCreateWorkspace = mCreateWorkspace;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mCreateWorkspace,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MCreateWorkspace ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mCreateWorkspace = mCreateWorkspace;
    final lOther$mCreateWorkspace = other.mCreateWorkspace;
    if (l$mCreateWorkspace != lOther$mCreateWorkspace) {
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

extension UtilityExtension_Mutation_MCreateWorkspace
    on Mutation_MCreateWorkspace {
  CopyWith_Mutation_MCreateWorkspace<Mutation_MCreateWorkspace> get copyWith =>
      CopyWith_Mutation_MCreateWorkspace(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MCreateWorkspace<TRes> {
  factory CopyWith_Mutation_MCreateWorkspace(
    Mutation_MCreateWorkspace instance,
    TRes Function(Mutation_MCreateWorkspace) then,
  ) = _CopyWithImpl_Mutation_MCreateWorkspace;

  factory CopyWith_Mutation_MCreateWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MCreateWorkspace;

  TRes call({
    Mutation_MCreateWorkspace_mCreateWorkspace? mCreateWorkspace,
    String? $__typename,
  });
  CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace<TRes>
      get mCreateWorkspace;
}

class _CopyWithImpl_Mutation_MCreateWorkspace<TRes>
    implements CopyWith_Mutation_MCreateWorkspace<TRes> {
  _CopyWithImpl_Mutation_MCreateWorkspace(
    this._instance,
    this._then,
  );

  final Mutation_MCreateWorkspace _instance;

  final TRes Function(Mutation_MCreateWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mCreateWorkspace = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MCreateWorkspace(
        mCreateWorkspace: mCreateWorkspace == _undefined ||
                mCreateWorkspace == null
            ? _instance.mCreateWorkspace
            : (mCreateWorkspace as Mutation_MCreateWorkspace_mCreateWorkspace),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace<TRes>
      get mCreateWorkspace {
    final local$mCreateWorkspace = _instance.mCreateWorkspace;
    return CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace(
        local$mCreateWorkspace, (e) => call(mCreateWorkspace: e));
  }
}

class _CopyWithStubImpl_Mutation_MCreateWorkspace<TRes>
    implements CopyWith_Mutation_MCreateWorkspace<TRes> {
  _CopyWithStubImpl_Mutation_MCreateWorkspace(this._res);

  TRes _res;

  call({
    Mutation_MCreateWorkspace_mCreateWorkspace? mCreateWorkspace,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace<TRes>
      get mCreateWorkspace =>
          CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace.stub(_res);
}

const documentNodeMutationMCreateWorkspace = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MCreateWorkspace'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'createWorkspaceInput')),
        type: NamedTypeNode(
          name: NameNode(value: 'MobileCreateWorkspaceInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mCreateWorkspace'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'createWorkspaceInput'),
            value: VariableNode(name: NameNode(value: 'createWorkspaceInput')),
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
Mutation_MCreateWorkspace _parserFn_Mutation_MCreateWorkspace(
        Map<String, dynamic> data) =>
    Mutation_MCreateWorkspace.fromJson(data);
typedef OnMutationCompleted_Mutation_MCreateWorkspace = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MCreateWorkspace?,
);

class Options_Mutation_MCreateWorkspace
    extends graphql.MutationOptions<Mutation_MCreateWorkspace> {
  Options_Mutation_MCreateWorkspace({
    String? operationName,
    required Variables_Mutation_MCreateWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCreateWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MCreateWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_MCreateWorkspace>? update,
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
                        : _parserFn_Mutation_MCreateWorkspace(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMCreateWorkspace,
          parserFn: _parserFn_Mutation_MCreateWorkspace,
        );

  final OnMutationCompleted_Mutation_MCreateWorkspace? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MCreateWorkspace
    extends graphql.WatchQueryOptions<Mutation_MCreateWorkspace> {
  WatchOptions_Mutation_MCreateWorkspace({
    String? operationName,
    required Variables_Mutation_MCreateWorkspace variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCreateWorkspace? typedOptimisticResult,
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
          document: documentNodeMutationMCreateWorkspace,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MCreateWorkspace,
        );
}

extension ClientExtension_Mutation_MCreateWorkspace on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MCreateWorkspace>>
      mutate_MCreateWorkspace(
              Options_Mutation_MCreateWorkspace options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MCreateWorkspace>
      watchMutation_MCreateWorkspace(
              WatchOptions_Mutation_MCreateWorkspace options) =>
          this.watchMutation(options);
}

class Mutation_MCreateWorkspace_HookResult {
  Mutation_MCreateWorkspace_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MCreateWorkspace runMutation;

  final graphql.QueryResult<Mutation_MCreateWorkspace> result;
}

Mutation_MCreateWorkspace_HookResult useMutation_MCreateWorkspace(
    [WidgetOptions_Mutation_MCreateWorkspace? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MCreateWorkspace());
  return Mutation_MCreateWorkspace_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MCreateWorkspace>
    useWatchMutation_MCreateWorkspace(
            WatchOptions_Mutation_MCreateWorkspace options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MCreateWorkspace
    extends graphql.MutationOptions<Mutation_MCreateWorkspace> {
  WidgetOptions_Mutation_MCreateWorkspace({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MCreateWorkspace? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MCreateWorkspace? onCompleted,
    graphql.OnMutationUpdate<Mutation_MCreateWorkspace>? update,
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
                        : _parserFn_Mutation_MCreateWorkspace(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMCreateWorkspace,
          parserFn: _parserFn_Mutation_MCreateWorkspace,
        );

  final OnMutationCompleted_Mutation_MCreateWorkspace? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MCreateWorkspace
    = graphql.MultiSourceResult<Mutation_MCreateWorkspace> Function(
  Variables_Mutation_MCreateWorkspace, {
  Object? optimisticResult,
  Mutation_MCreateWorkspace? typedOptimisticResult,
});
typedef Builder_Mutation_MCreateWorkspace = widgets.Widget Function(
  RunMutation_Mutation_MCreateWorkspace,
  graphql.QueryResult<Mutation_MCreateWorkspace>?,
);

class Mutation_MCreateWorkspace_Widget
    extends graphql_flutter.Mutation<Mutation_MCreateWorkspace> {
  Mutation_MCreateWorkspace_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MCreateWorkspace? options,
    required Builder_Mutation_MCreateWorkspace builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MCreateWorkspace(),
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

class Mutation_MCreateWorkspace_mCreateWorkspace {
  Mutation_MCreateWorkspace_mCreateWorkspace({
    required this.id,
    this.$__typename = 'Workspace',
  });

  factory Mutation_MCreateWorkspace_mCreateWorkspace.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MCreateWorkspace_mCreateWorkspace(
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
    if (other is! Mutation_MCreateWorkspace_mCreateWorkspace ||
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

extension UtilityExtension_Mutation_MCreateWorkspace_mCreateWorkspace
    on Mutation_MCreateWorkspace_mCreateWorkspace {
  CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace<
          Mutation_MCreateWorkspace_mCreateWorkspace>
      get copyWith => CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace<TRes> {
  factory CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace(
    Mutation_MCreateWorkspace_mCreateWorkspace instance,
    TRes Function(Mutation_MCreateWorkspace_mCreateWorkspace) then,
  ) = _CopyWithImpl_Mutation_MCreateWorkspace_mCreateWorkspace;

  factory CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MCreateWorkspace_mCreateWorkspace;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MCreateWorkspace_mCreateWorkspace<TRes>
    implements CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace<TRes> {
  _CopyWithImpl_Mutation_MCreateWorkspace_mCreateWorkspace(
    this._instance,
    this._then,
  );

  final Mutation_MCreateWorkspace_mCreateWorkspace _instance;

  final TRes Function(Mutation_MCreateWorkspace_mCreateWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MCreateWorkspace_mCreateWorkspace(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MCreateWorkspace_mCreateWorkspace<TRes>
    implements CopyWith_Mutation_MCreateWorkspace_mCreateWorkspace<TRes> {
  _CopyWithStubImpl_Mutation_MCreateWorkspace_mCreateWorkspace(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
