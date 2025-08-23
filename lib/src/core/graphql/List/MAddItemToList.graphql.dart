// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MAddItemToList {
  factory Variables_Mutation_MAddItemToList(
          {required Input_AddItemToListInput input}) =>
      Variables_Mutation_MAddItemToList._({
        r'input': input,
      });

  Variables_Mutation_MAddItemToList._(this._$data);

  factory Variables_Mutation_MAddItemToList.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input_AddItemToListInput.fromJson((l$input as Map<String, dynamic>));
    return Variables_Mutation_MAddItemToList._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_AddItemToListInput get input =>
      (_$data['input'] as Input_AddItemToListInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MAddItemToList<Variables_Mutation_MAddItemToList>
      get copyWith => CopyWith_Variables_Mutation_MAddItemToList(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MAddItemToList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    return Object.hashAll([l$input]);
  }
}

abstract class CopyWith_Variables_Mutation_MAddItemToList<TRes> {
  factory CopyWith_Variables_Mutation_MAddItemToList(
    Variables_Mutation_MAddItemToList instance,
    TRes Function(Variables_Mutation_MAddItemToList) then,
  ) = _CopyWithImpl_Variables_Mutation_MAddItemToList;

  factory CopyWith_Variables_Mutation_MAddItemToList.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MAddItemToList;

  TRes call({Input_AddItemToListInput? input});
}

class _CopyWithImpl_Variables_Mutation_MAddItemToList<TRes>
    implements CopyWith_Variables_Mutation_MAddItemToList<TRes> {
  _CopyWithImpl_Variables_Mutation_MAddItemToList(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MAddItemToList _instance;

  final TRes Function(Variables_Mutation_MAddItemToList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables_Mutation_MAddItemToList._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input_AddItemToListInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MAddItemToList<TRes>
    implements CopyWith_Variables_Mutation_MAddItemToList<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MAddItemToList(this._res);

  TRes _res;

  call({Input_AddItemToListInput? input}) => _res;
}

class Mutation_MAddItemToList {
  Mutation_MAddItemToList({
    required this.mAddItemToList,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MAddItemToList.fromJson(Map<String, dynamic> json) {
    final l$mAddItemToList = json['mAddItemToList'];
    final l$$__typename = json['__typename'];
    return Mutation_MAddItemToList(
      mAddItemToList: Mutation_MAddItemToList_mAddItemToList.fromJson(
          (l$mAddItemToList as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MAddItemToList_mAddItemToList mAddItemToList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mAddItemToList = mAddItemToList;
    _resultData['mAddItemToList'] = l$mAddItemToList.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mAddItemToList = mAddItemToList;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mAddItemToList,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MAddItemToList || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mAddItemToList = mAddItemToList;
    final lOther$mAddItemToList = other.mAddItemToList;
    if (l$mAddItemToList != lOther$mAddItemToList) {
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

extension UtilityExtension_Mutation_MAddItemToList on Mutation_MAddItemToList {
  CopyWith_Mutation_MAddItemToList<Mutation_MAddItemToList> get copyWith =>
      CopyWith_Mutation_MAddItemToList(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MAddItemToList<TRes> {
  factory CopyWith_Mutation_MAddItemToList(
    Mutation_MAddItemToList instance,
    TRes Function(Mutation_MAddItemToList) then,
  ) = _CopyWithImpl_Mutation_MAddItemToList;

  factory CopyWith_Mutation_MAddItemToList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MAddItemToList;

  TRes call({
    Mutation_MAddItemToList_mAddItemToList? mAddItemToList,
    String? $__typename,
  });
  CopyWith_Mutation_MAddItemToList_mAddItemToList<TRes> get mAddItemToList;
}

class _CopyWithImpl_Mutation_MAddItemToList<TRes>
    implements CopyWith_Mutation_MAddItemToList<TRes> {
  _CopyWithImpl_Mutation_MAddItemToList(
    this._instance,
    this._then,
  );

  final Mutation_MAddItemToList _instance;

  final TRes Function(Mutation_MAddItemToList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mAddItemToList = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MAddItemToList(
        mAddItemToList: mAddItemToList == _undefined || mAddItemToList == null
            ? _instance.mAddItemToList
            : (mAddItemToList as Mutation_MAddItemToList_mAddItemToList),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MAddItemToList_mAddItemToList<TRes> get mAddItemToList {
    final local$mAddItemToList = _instance.mAddItemToList;
    return CopyWith_Mutation_MAddItemToList_mAddItemToList(
        local$mAddItemToList, (e) => call(mAddItemToList: e));
  }
}

class _CopyWithStubImpl_Mutation_MAddItemToList<TRes>
    implements CopyWith_Mutation_MAddItemToList<TRes> {
  _CopyWithStubImpl_Mutation_MAddItemToList(this._res);

  TRes _res;

  call({
    Mutation_MAddItemToList_mAddItemToList? mAddItemToList,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MAddItemToList_mAddItemToList<TRes> get mAddItemToList =>
      CopyWith_Mutation_MAddItemToList_mAddItemToList.stub(_res);
}

const documentNodeMutationMAddItemToList = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MAddItemToList'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'AddItemToListInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mAddItemToList'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'input'),
            value: VariableNode(name: NameNode(value: 'input')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'createdAt'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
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
Mutation_MAddItemToList _parserFn_Mutation_MAddItemToList(
        Map<String, dynamic> data) =>
    Mutation_MAddItemToList.fromJson(data);
typedef OnMutationCompleted_Mutation_MAddItemToList = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MAddItemToList?,
);

class Options_Mutation_MAddItemToList
    extends graphql.MutationOptions<Mutation_MAddItemToList> {
  Options_Mutation_MAddItemToList({
    String? operationName,
    required Variables_Mutation_MAddItemToList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MAddItemToList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MAddItemToList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MAddItemToList>? update,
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
                        : _parserFn_Mutation_MAddItemToList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMAddItemToList,
          parserFn: _parserFn_Mutation_MAddItemToList,
        );

  final OnMutationCompleted_Mutation_MAddItemToList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MAddItemToList
    extends graphql.WatchQueryOptions<Mutation_MAddItemToList> {
  WatchOptions_Mutation_MAddItemToList({
    String? operationName,
    required Variables_Mutation_MAddItemToList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MAddItemToList? typedOptimisticResult,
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
          document: documentNodeMutationMAddItemToList,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MAddItemToList,
        );
}

extension ClientExtension_Mutation_MAddItemToList on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MAddItemToList>> mutate_MAddItemToList(
          Options_Mutation_MAddItemToList options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MAddItemToList> watchMutation_MAddItemToList(
          WatchOptions_Mutation_MAddItemToList options) =>
      this.watchMutation(options);
}

class Mutation_MAddItemToList_HookResult {
  Mutation_MAddItemToList_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MAddItemToList runMutation;

  final graphql.QueryResult<Mutation_MAddItemToList> result;
}

Mutation_MAddItemToList_HookResult useMutation_MAddItemToList(
    [WidgetOptions_Mutation_MAddItemToList? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MAddItemToList());
  return Mutation_MAddItemToList_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MAddItemToList>
    useWatchMutation_MAddItemToList(
            WatchOptions_Mutation_MAddItemToList options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MAddItemToList
    extends graphql.MutationOptions<Mutation_MAddItemToList> {
  WidgetOptions_Mutation_MAddItemToList({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MAddItemToList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MAddItemToList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MAddItemToList>? update,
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
                        : _parserFn_Mutation_MAddItemToList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMAddItemToList,
          parserFn: _parserFn_Mutation_MAddItemToList,
        );

  final OnMutationCompleted_Mutation_MAddItemToList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MAddItemToList
    = graphql.MultiSourceResult<Mutation_MAddItemToList> Function(
  Variables_Mutation_MAddItemToList, {
  Object? optimisticResult,
  Mutation_MAddItemToList? typedOptimisticResult,
});
typedef Builder_Mutation_MAddItemToList = widgets.Widget Function(
  RunMutation_Mutation_MAddItemToList,
  graphql.QueryResult<Mutation_MAddItemToList>?,
);

class Mutation_MAddItemToList_Widget
    extends graphql_flutter.Mutation<Mutation_MAddItemToList> {
  Mutation_MAddItemToList_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MAddItemToList? options,
    required Builder_Mutation_MAddItemToList builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MAddItemToList(),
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

class Mutation_MAddItemToList_mAddItemToList {
  Mutation_MAddItemToList_mAddItemToList({
    this.createdAt,
    required this.id,
    this.$__typename = 'ListEntity',
  });

  factory Mutation_MAddItemToList_mAddItemToList.fromJson(
      Map<String, dynamic> json) {
    final l$createdAt = json['createdAt'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MAddItemToList_mAddItemToList(
      createdAt:
          l$createdAt == null ? null : DateTime.parse((l$createdAt as String)),
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final DateTime? createdAt;

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt?.toIso8601String();
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createdAt = createdAt;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createdAt,
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MAddItemToList_mAddItemToList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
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

extension UtilityExtension_Mutation_MAddItemToList_mAddItemToList
    on Mutation_MAddItemToList_mAddItemToList {
  CopyWith_Mutation_MAddItemToList_mAddItemToList<
          Mutation_MAddItemToList_mAddItemToList>
      get copyWith => CopyWith_Mutation_MAddItemToList_mAddItemToList(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MAddItemToList_mAddItemToList<TRes> {
  factory CopyWith_Mutation_MAddItemToList_mAddItemToList(
    Mutation_MAddItemToList_mAddItemToList instance,
    TRes Function(Mutation_MAddItemToList_mAddItemToList) then,
  ) = _CopyWithImpl_Mutation_MAddItemToList_mAddItemToList;

  factory CopyWith_Mutation_MAddItemToList_mAddItemToList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MAddItemToList_mAddItemToList;

  TRes call({
    DateTime? createdAt,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MAddItemToList_mAddItemToList<TRes>
    implements CopyWith_Mutation_MAddItemToList_mAddItemToList<TRes> {
  _CopyWithImpl_Mutation_MAddItemToList_mAddItemToList(
    this._instance,
    this._then,
  );

  final Mutation_MAddItemToList_mAddItemToList _instance;

  final TRes Function(Mutation_MAddItemToList_mAddItemToList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createdAt = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MAddItemToList_mAddItemToList(
        createdAt: createdAt == _undefined
            ? _instance.createdAt
            : (createdAt as DateTime?),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MAddItemToList_mAddItemToList<TRes>
    implements CopyWith_Mutation_MAddItemToList_mAddItemToList<TRes> {
  _CopyWithStubImpl_Mutation_MAddItemToList_mAddItemToList(this._res);

  TRes _res;

  call({
    DateTime? createdAt,
    String? id,
    String? $__typename,
  }) =>
      _res;
}
