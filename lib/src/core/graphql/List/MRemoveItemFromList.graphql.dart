// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MRemoveItemFromList {
  factory Variables_Mutation_MRemoveItemFromList({
    required String listId,
    required String workspaceId,
    required String listItemId,
  }) =>
      Variables_Mutation_MRemoveItemFromList._({
        r'listId': listId,
        r'workspaceId': workspaceId,
        r'listItemId': listItemId,
      });

  Variables_Mutation_MRemoveItemFromList._(this._$data);

  factory Variables_Mutation_MRemoveItemFromList.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    final l$listItemId = data['listItemId'];
    result$data['listItemId'] = (l$listItemId as String);
    return Variables_Mutation_MRemoveItemFromList._(result$data);
  }

  Map<String, dynamic> _$data;

  String get listId => (_$data['listId'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  String get listItemId => (_$data['listItemId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listId = listId;
    result$data['listId'] = l$listId;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    final l$listItemId = listItemId;
    result$data['listItemId'] = l$listItemId;
    return result$data;
  }

  CopyWith_Variables_Mutation_MRemoveItemFromList<
          Variables_Mutation_MRemoveItemFromList>
      get copyWith => CopyWith_Variables_Mutation_MRemoveItemFromList(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MRemoveItemFromList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    final l$listItemId = listItemId;
    final lOther$listItemId = other.listItemId;
    if (l$listItemId != lOther$listItemId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$listId = listId;
    final l$workspaceId = workspaceId;
    final l$listItemId = listItemId;
    return Object.hashAll([
      l$listId,
      l$workspaceId,
      l$listItemId,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MRemoveItemFromList<TRes> {
  factory CopyWith_Variables_Mutation_MRemoveItemFromList(
    Variables_Mutation_MRemoveItemFromList instance,
    TRes Function(Variables_Mutation_MRemoveItemFromList) then,
  ) = _CopyWithImpl_Variables_Mutation_MRemoveItemFromList;

  factory CopyWith_Variables_Mutation_MRemoveItemFromList.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MRemoveItemFromList;

  TRes call({
    String? listId,
    String? workspaceId,
    String? listItemId,
  });
}

class _CopyWithImpl_Variables_Mutation_MRemoveItemFromList<TRes>
    implements CopyWith_Variables_Mutation_MRemoveItemFromList<TRes> {
  _CopyWithImpl_Variables_Mutation_MRemoveItemFromList(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MRemoveItemFromList _instance;

  final TRes Function(Variables_Mutation_MRemoveItemFromList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listId = _undefined,
    Object? workspaceId = _undefined,
    Object? listItemId = _undefined,
  }) =>
      _then(Variables_Mutation_MRemoveItemFromList._({
        ..._instance._$data,
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
        if (listItemId != _undefined && listItemId != null)
          'listItemId': (listItemId as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MRemoveItemFromList<TRes>
    implements CopyWith_Variables_Mutation_MRemoveItemFromList<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MRemoveItemFromList(this._res);

  TRes _res;

  call({
    String? listId,
    String? workspaceId,
    String? listItemId,
  }) =>
      _res;
}

class Mutation_MRemoveItemFromList {
  Mutation_MRemoveItemFromList({
    required this.mRemoveItemFromList,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MRemoveItemFromList.fromJson(Map<String, dynamic> json) {
    final l$mRemoveItemFromList = json['mRemoveItemFromList'];
    final l$$__typename = json['__typename'];
    return Mutation_MRemoveItemFromList(
      mRemoveItemFromList:
          Mutation_MRemoveItemFromList_mRemoveItemFromList.fromJson(
              (l$mRemoveItemFromList as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MRemoveItemFromList_mRemoveItemFromList mRemoveItemFromList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mRemoveItemFromList = mRemoveItemFromList;
    _resultData['mRemoveItemFromList'] = l$mRemoveItemFromList.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mRemoveItemFromList = mRemoveItemFromList;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mRemoveItemFromList,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MRemoveItemFromList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mRemoveItemFromList = mRemoveItemFromList;
    final lOther$mRemoveItemFromList = other.mRemoveItemFromList;
    if (l$mRemoveItemFromList != lOther$mRemoveItemFromList) {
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

extension UtilityExtension_Mutation_MRemoveItemFromList
    on Mutation_MRemoveItemFromList {
  CopyWith_Mutation_MRemoveItemFromList<Mutation_MRemoveItemFromList>
      get copyWith => CopyWith_Mutation_MRemoveItemFromList(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MRemoveItemFromList<TRes> {
  factory CopyWith_Mutation_MRemoveItemFromList(
    Mutation_MRemoveItemFromList instance,
    TRes Function(Mutation_MRemoveItemFromList) then,
  ) = _CopyWithImpl_Mutation_MRemoveItemFromList;

  factory CopyWith_Mutation_MRemoveItemFromList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MRemoveItemFromList;

  TRes call({
    Mutation_MRemoveItemFromList_mRemoveItemFromList? mRemoveItemFromList,
    String? $__typename,
  });
  CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes>
      get mRemoveItemFromList;
}

class _CopyWithImpl_Mutation_MRemoveItemFromList<TRes>
    implements CopyWith_Mutation_MRemoveItemFromList<TRes> {
  _CopyWithImpl_Mutation_MRemoveItemFromList(
    this._instance,
    this._then,
  );

  final Mutation_MRemoveItemFromList _instance;

  final TRes Function(Mutation_MRemoveItemFromList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mRemoveItemFromList = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MRemoveItemFromList(
        mRemoveItemFromList:
            mRemoveItemFromList == _undefined || mRemoveItemFromList == null
                ? _instance.mRemoveItemFromList
                : (mRemoveItemFromList
                    as Mutation_MRemoveItemFromList_mRemoveItemFromList),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes>
      get mRemoveItemFromList {
    final local$mRemoveItemFromList = _instance.mRemoveItemFromList;
    return CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList(
        local$mRemoveItemFromList, (e) => call(mRemoveItemFromList: e));
  }
}

class _CopyWithStubImpl_Mutation_MRemoveItemFromList<TRes>
    implements CopyWith_Mutation_MRemoveItemFromList<TRes> {
  _CopyWithStubImpl_Mutation_MRemoveItemFromList(this._res);

  TRes _res;

  call({
    Mutation_MRemoveItemFromList_mRemoveItemFromList? mRemoveItemFromList,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes>
      get mRemoveItemFromList =>
          CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList.stub(_res);
}

const documentNodeMutationMRemoveItemFromList = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MRemoveItemFromList'),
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
        variable: VariableNode(name: NameNode(value: 'workspaceId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'listItemId')),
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
        name: NameNode(value: 'mRemoveItemFromList'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'listId'),
            value: VariableNode(name: NameNode(value: 'listId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'listItemId'),
            value: VariableNode(name: NameNode(value: 'listItemId')),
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
Mutation_MRemoveItemFromList _parserFn_Mutation_MRemoveItemFromList(
        Map<String, dynamic> data) =>
    Mutation_MRemoveItemFromList.fromJson(data);
typedef OnMutationCompleted_Mutation_MRemoveItemFromList = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation_MRemoveItemFromList?,
);

class Options_Mutation_MRemoveItemFromList
    extends graphql.MutationOptions<Mutation_MRemoveItemFromList> {
  Options_Mutation_MRemoveItemFromList({
    String? operationName,
    required Variables_Mutation_MRemoveItemFromList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRemoveItemFromList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRemoveItemFromList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRemoveItemFromList>? update,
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
                        : _parserFn_Mutation_MRemoveItemFromList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRemoveItemFromList,
          parserFn: _parserFn_Mutation_MRemoveItemFromList,
        );

  final OnMutationCompleted_Mutation_MRemoveItemFromList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MRemoveItemFromList
    extends graphql.WatchQueryOptions<Mutation_MRemoveItemFromList> {
  WatchOptions_Mutation_MRemoveItemFromList({
    String? operationName,
    required Variables_Mutation_MRemoveItemFromList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRemoveItemFromList? typedOptimisticResult,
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
          document: documentNodeMutationMRemoveItemFromList,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MRemoveItemFromList,
        );
}

extension ClientExtension_Mutation_MRemoveItemFromList
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MRemoveItemFromList>>
      mutate_MRemoveItemFromList(
              Options_Mutation_MRemoveItemFromList options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MRemoveItemFromList>
      watchMutation_MRemoveItemFromList(
              WatchOptions_Mutation_MRemoveItemFromList options) =>
          this.watchMutation(options);
}

class Mutation_MRemoveItemFromList_HookResult {
  Mutation_MRemoveItemFromList_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MRemoveItemFromList runMutation;

  final graphql.QueryResult<Mutation_MRemoveItemFromList> result;
}

Mutation_MRemoveItemFromList_HookResult useMutation_MRemoveItemFromList(
    [WidgetOptions_Mutation_MRemoveItemFromList? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MRemoveItemFromList());
  return Mutation_MRemoveItemFromList_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MRemoveItemFromList>
    useWatchMutation_MRemoveItemFromList(
            WatchOptions_Mutation_MRemoveItemFromList options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MRemoveItemFromList
    extends graphql.MutationOptions<Mutation_MRemoveItemFromList> {
  WidgetOptions_Mutation_MRemoveItemFromList({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRemoveItemFromList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRemoveItemFromList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRemoveItemFromList>? update,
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
                        : _parserFn_Mutation_MRemoveItemFromList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRemoveItemFromList,
          parserFn: _parserFn_Mutation_MRemoveItemFromList,
        );

  final OnMutationCompleted_Mutation_MRemoveItemFromList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MRemoveItemFromList
    = graphql.MultiSourceResult<Mutation_MRemoveItemFromList> Function(
  Variables_Mutation_MRemoveItemFromList, {
  Object? optimisticResult,
  Mutation_MRemoveItemFromList? typedOptimisticResult,
});
typedef Builder_Mutation_MRemoveItemFromList = widgets.Widget Function(
  RunMutation_Mutation_MRemoveItemFromList,
  graphql.QueryResult<Mutation_MRemoveItemFromList>?,
);

class Mutation_MRemoveItemFromList_Widget
    extends graphql_flutter.Mutation<Mutation_MRemoveItemFromList> {
  Mutation_MRemoveItemFromList_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MRemoveItemFromList? options,
    required Builder_Mutation_MRemoveItemFromList builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MRemoveItemFromList(),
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

class Mutation_MRemoveItemFromList_mRemoveItemFromList {
  Mutation_MRemoveItemFromList_mRemoveItemFromList({
    required this.id,
    this.$__typename = 'ListEntity',
  });

  factory Mutation_MRemoveItemFromList_mRemoveItemFromList.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MRemoveItemFromList_mRemoveItemFromList(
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
    if (other is! Mutation_MRemoveItemFromList_mRemoveItemFromList ||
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

extension UtilityExtension_Mutation_MRemoveItemFromList_mRemoveItemFromList
    on Mutation_MRemoveItemFromList_mRemoveItemFromList {
  CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList<
          Mutation_MRemoveItemFromList_mRemoveItemFromList>
      get copyWith => CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes> {
  factory CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList(
    Mutation_MRemoveItemFromList_mRemoveItemFromList instance,
    TRes Function(Mutation_MRemoveItemFromList_mRemoveItemFromList) then,
  ) = _CopyWithImpl_Mutation_MRemoveItemFromList_mRemoveItemFromList;

  factory CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MRemoveItemFromList_mRemoveItemFromList;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes>
    implements CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes> {
  _CopyWithImpl_Mutation_MRemoveItemFromList_mRemoveItemFromList(
    this._instance,
    this._then,
  );

  final Mutation_MRemoveItemFromList_mRemoveItemFromList _instance;

  final TRes Function(Mutation_MRemoveItemFromList_mRemoveItemFromList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MRemoveItemFromList_mRemoveItemFromList(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes>
    implements CopyWith_Mutation_MRemoveItemFromList_mRemoveItemFromList<TRes> {
  _CopyWithStubImpl_Mutation_MRemoveItemFromList_mRemoveItemFromList(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
