// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_mCreateList {
  factory Variables_Mutation_mCreateList(
          {required Input_MobileCreateListInput input}) =>
      Variables_Mutation_mCreateList._({
        r'input': input,
      });

  Variables_Mutation_mCreateList._(this._$data);

  factory Variables_Mutation_mCreateList.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input_MobileCreateListInput.fromJson((l$input as Map<String, dynamic>));
    return Variables_Mutation_mCreateList._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_MobileCreateListInput get input =>
      (_$data['input'] as Input_MobileCreateListInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_mCreateList<Variables_Mutation_mCreateList>
      get copyWith => CopyWith_Variables_Mutation_mCreateList(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_mCreateList ||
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

abstract class CopyWith_Variables_Mutation_mCreateList<TRes> {
  factory CopyWith_Variables_Mutation_mCreateList(
    Variables_Mutation_mCreateList instance,
    TRes Function(Variables_Mutation_mCreateList) then,
  ) = _CopyWithImpl_Variables_Mutation_mCreateList;

  factory CopyWith_Variables_Mutation_mCreateList.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_mCreateList;

  TRes call({Input_MobileCreateListInput? input});
}

class _CopyWithImpl_Variables_Mutation_mCreateList<TRes>
    implements CopyWith_Variables_Mutation_mCreateList<TRes> {
  _CopyWithImpl_Variables_Mutation_mCreateList(
    this._instance,
    this._then,
  );

  final Variables_Mutation_mCreateList _instance;

  final TRes Function(Variables_Mutation_mCreateList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables_Mutation_mCreateList._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input_MobileCreateListInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_mCreateList<TRes>
    implements CopyWith_Variables_Mutation_mCreateList<TRes> {
  _CopyWithStubImpl_Variables_Mutation_mCreateList(this._res);

  TRes _res;

  call({Input_MobileCreateListInput? input}) => _res;
}

class Mutation_mCreateList {
  Mutation_mCreateList({
    required this.mCreateList,
    this.$__typename = 'Mutation',
  });

  factory Mutation_mCreateList.fromJson(Map<String, dynamic> json) {
    final l$mCreateList = json['mCreateList'];
    final l$$__typename = json['__typename'];
    return Mutation_mCreateList(
      mCreateList: Mutation_mCreateList_mCreateList.fromJson(
          (l$mCreateList as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_mCreateList_mCreateList mCreateList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mCreateList = mCreateList;
    _resultData['mCreateList'] = l$mCreateList.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mCreateList = mCreateList;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mCreateList,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_mCreateList || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mCreateList = mCreateList;
    final lOther$mCreateList = other.mCreateList;
    if (l$mCreateList != lOther$mCreateList) {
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

extension UtilityExtension_Mutation_mCreateList on Mutation_mCreateList {
  CopyWith_Mutation_mCreateList<Mutation_mCreateList> get copyWith =>
      CopyWith_Mutation_mCreateList(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_mCreateList<TRes> {
  factory CopyWith_Mutation_mCreateList(
    Mutation_mCreateList instance,
    TRes Function(Mutation_mCreateList) then,
  ) = _CopyWithImpl_Mutation_mCreateList;

  factory CopyWith_Mutation_mCreateList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_mCreateList;

  TRes call({
    Mutation_mCreateList_mCreateList? mCreateList,
    String? $__typename,
  });
  CopyWith_Mutation_mCreateList_mCreateList<TRes> get mCreateList;
}

class _CopyWithImpl_Mutation_mCreateList<TRes>
    implements CopyWith_Mutation_mCreateList<TRes> {
  _CopyWithImpl_Mutation_mCreateList(
    this._instance,
    this._then,
  );

  final Mutation_mCreateList _instance;

  final TRes Function(Mutation_mCreateList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mCreateList = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_mCreateList(
        mCreateList: mCreateList == _undefined || mCreateList == null
            ? _instance.mCreateList
            : (mCreateList as Mutation_mCreateList_mCreateList),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_mCreateList_mCreateList<TRes> get mCreateList {
    final local$mCreateList = _instance.mCreateList;
    return CopyWith_Mutation_mCreateList_mCreateList(
        local$mCreateList, (e) => call(mCreateList: e));
  }
}

class _CopyWithStubImpl_Mutation_mCreateList<TRes>
    implements CopyWith_Mutation_mCreateList<TRes> {
  _CopyWithStubImpl_Mutation_mCreateList(this._res);

  TRes _res;

  call({
    Mutation_mCreateList_mCreateList? mCreateList,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_mCreateList_mCreateList<TRes> get mCreateList =>
      CopyWith_Mutation_mCreateList_mCreateList.stub(_res);
}

const documentNodeMutationmCreateList = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'mCreateList'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'MobileCreateListInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mCreateList'),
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
Mutation_mCreateList _parserFn_Mutation_mCreateList(
        Map<String, dynamic> data) =>
    Mutation_mCreateList.fromJson(data);
typedef OnMutationCompleted_Mutation_mCreateList = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_mCreateList?,
);

class Options_Mutation_mCreateList
    extends graphql.MutationOptions<Mutation_mCreateList> {
  Options_Mutation_mCreateList({
    String? operationName,
    required Variables_Mutation_mCreateList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_mCreateList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_mCreateList? onCompleted,
    graphql.OnMutationUpdate<Mutation_mCreateList>? update,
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
                    data == null ? null : _parserFn_Mutation_mCreateList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationmCreateList,
          parserFn: _parserFn_Mutation_mCreateList,
        );

  final OnMutationCompleted_Mutation_mCreateList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_mCreateList
    extends graphql.WatchQueryOptions<Mutation_mCreateList> {
  WatchOptions_Mutation_mCreateList({
    String? operationName,
    required Variables_Mutation_mCreateList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_mCreateList? typedOptimisticResult,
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
          document: documentNodeMutationmCreateList,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_mCreateList,
        );
}

extension ClientExtension_Mutation_mCreateList on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_mCreateList>> mutate_mCreateList(
          Options_Mutation_mCreateList options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_mCreateList> watchMutation_mCreateList(
          WatchOptions_Mutation_mCreateList options) =>
      this.watchMutation(options);
}

class Mutation_mCreateList_HookResult {
  Mutation_mCreateList_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_mCreateList runMutation;

  final graphql.QueryResult<Mutation_mCreateList> result;
}

Mutation_mCreateList_HookResult useMutation_mCreateList(
    [WidgetOptions_Mutation_mCreateList? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_mCreateList());
  return Mutation_mCreateList_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_mCreateList> useWatchMutation_mCreateList(
        WatchOptions_Mutation_mCreateList options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_mCreateList
    extends graphql.MutationOptions<Mutation_mCreateList> {
  WidgetOptions_Mutation_mCreateList({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_mCreateList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_mCreateList? onCompleted,
    graphql.OnMutationUpdate<Mutation_mCreateList>? update,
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
                    data == null ? null : _parserFn_Mutation_mCreateList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationmCreateList,
          parserFn: _parserFn_Mutation_mCreateList,
        );

  final OnMutationCompleted_Mutation_mCreateList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_mCreateList
    = graphql.MultiSourceResult<Mutation_mCreateList> Function(
  Variables_Mutation_mCreateList, {
  Object? optimisticResult,
  Mutation_mCreateList? typedOptimisticResult,
});
typedef Builder_Mutation_mCreateList = widgets.Widget Function(
  RunMutation_Mutation_mCreateList,
  graphql.QueryResult<Mutation_mCreateList>?,
);

class Mutation_mCreateList_Widget
    extends graphql_flutter.Mutation<Mutation_mCreateList> {
  Mutation_mCreateList_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_mCreateList? options,
    required Builder_Mutation_mCreateList builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_mCreateList(),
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

class Mutation_mCreateList_mCreateList {
  Mutation_mCreateList_mCreateList({
    required this.id,
    this.$__typename = 'ListEntity',
  });

  factory Mutation_mCreateList_mCreateList.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_mCreateList_mCreateList(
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
    if (other is! Mutation_mCreateList_mCreateList ||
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

extension UtilityExtension_Mutation_mCreateList_mCreateList
    on Mutation_mCreateList_mCreateList {
  CopyWith_Mutation_mCreateList_mCreateList<Mutation_mCreateList_mCreateList>
      get copyWith => CopyWith_Mutation_mCreateList_mCreateList(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_mCreateList_mCreateList<TRes> {
  factory CopyWith_Mutation_mCreateList_mCreateList(
    Mutation_mCreateList_mCreateList instance,
    TRes Function(Mutation_mCreateList_mCreateList) then,
  ) = _CopyWithImpl_Mutation_mCreateList_mCreateList;

  factory CopyWith_Mutation_mCreateList_mCreateList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_mCreateList_mCreateList;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_mCreateList_mCreateList<TRes>
    implements CopyWith_Mutation_mCreateList_mCreateList<TRes> {
  _CopyWithImpl_Mutation_mCreateList_mCreateList(
    this._instance,
    this._then,
  );

  final Mutation_mCreateList_mCreateList _instance;

  final TRes Function(Mutation_mCreateList_mCreateList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_mCreateList_mCreateList(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_mCreateList_mCreateList<TRes>
    implements CopyWith_Mutation_mCreateList_mCreateList<TRes> {
  _CopyWithStubImpl_Mutation_mCreateList_mCreateList(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
