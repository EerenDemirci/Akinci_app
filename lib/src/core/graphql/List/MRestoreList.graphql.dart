// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MRestoreList {
  factory Variables_Mutation_MRestoreList(
          {required Input_RestoreListInput input}) =>
      Variables_Mutation_MRestoreList._({
        r'input': input,
      });

  Variables_Mutation_MRestoreList._(this._$data);

  factory Variables_Mutation_MRestoreList.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input_RestoreListInput.fromJson((l$input as Map<String, dynamic>));
    return Variables_Mutation_MRestoreList._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_RestoreListInput get input =>
      (_$data['input'] as Input_RestoreListInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MRestoreList<Variables_Mutation_MRestoreList>
      get copyWith => CopyWith_Variables_Mutation_MRestoreList(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MRestoreList ||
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

abstract class CopyWith_Variables_Mutation_MRestoreList<TRes> {
  factory CopyWith_Variables_Mutation_MRestoreList(
    Variables_Mutation_MRestoreList instance,
    TRes Function(Variables_Mutation_MRestoreList) then,
  ) = _CopyWithImpl_Variables_Mutation_MRestoreList;

  factory CopyWith_Variables_Mutation_MRestoreList.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MRestoreList;

  TRes call({Input_RestoreListInput? input});
}

class _CopyWithImpl_Variables_Mutation_MRestoreList<TRes>
    implements CopyWith_Variables_Mutation_MRestoreList<TRes> {
  _CopyWithImpl_Variables_Mutation_MRestoreList(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MRestoreList _instance;

  final TRes Function(Variables_Mutation_MRestoreList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables_Mutation_MRestoreList._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input_RestoreListInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MRestoreList<TRes>
    implements CopyWith_Variables_Mutation_MRestoreList<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MRestoreList(this._res);

  TRes _res;

  call({Input_RestoreListInput? input}) => _res;
}

class Mutation_MRestoreList {
  Mutation_MRestoreList({
    required this.mRestoreList,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MRestoreList.fromJson(Map<String, dynamic> json) {
    final l$mRestoreList = json['mRestoreList'];
    final l$$__typename = json['__typename'];
    return Mutation_MRestoreList(
      mRestoreList: Mutation_MRestoreList_mRestoreList.fromJson(
          (l$mRestoreList as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MRestoreList_mRestoreList mRestoreList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mRestoreList = mRestoreList;
    _resultData['mRestoreList'] = l$mRestoreList.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mRestoreList = mRestoreList;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mRestoreList,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MRestoreList || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mRestoreList = mRestoreList;
    final lOther$mRestoreList = other.mRestoreList;
    if (l$mRestoreList != lOther$mRestoreList) {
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

extension UtilityExtension_Mutation_MRestoreList on Mutation_MRestoreList {
  CopyWith_Mutation_MRestoreList<Mutation_MRestoreList> get copyWith =>
      CopyWith_Mutation_MRestoreList(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MRestoreList<TRes> {
  factory CopyWith_Mutation_MRestoreList(
    Mutation_MRestoreList instance,
    TRes Function(Mutation_MRestoreList) then,
  ) = _CopyWithImpl_Mutation_MRestoreList;

  factory CopyWith_Mutation_MRestoreList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MRestoreList;

  TRes call({
    Mutation_MRestoreList_mRestoreList? mRestoreList,
    String? $__typename,
  });
  CopyWith_Mutation_MRestoreList_mRestoreList<TRes> get mRestoreList;
}

class _CopyWithImpl_Mutation_MRestoreList<TRes>
    implements CopyWith_Mutation_MRestoreList<TRes> {
  _CopyWithImpl_Mutation_MRestoreList(
    this._instance,
    this._then,
  );

  final Mutation_MRestoreList _instance;

  final TRes Function(Mutation_MRestoreList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mRestoreList = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MRestoreList(
        mRestoreList: mRestoreList == _undefined || mRestoreList == null
            ? _instance.mRestoreList
            : (mRestoreList as Mutation_MRestoreList_mRestoreList),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MRestoreList_mRestoreList<TRes> get mRestoreList {
    final local$mRestoreList = _instance.mRestoreList;
    return CopyWith_Mutation_MRestoreList_mRestoreList(
        local$mRestoreList, (e) => call(mRestoreList: e));
  }
}

class _CopyWithStubImpl_Mutation_MRestoreList<TRes>
    implements CopyWith_Mutation_MRestoreList<TRes> {
  _CopyWithStubImpl_Mutation_MRestoreList(this._res);

  TRes _res;

  call({
    Mutation_MRestoreList_mRestoreList? mRestoreList,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MRestoreList_mRestoreList<TRes> get mRestoreList =>
      CopyWith_Mutation_MRestoreList_mRestoreList.stub(_res);
}

const documentNodeMutationMRestoreList = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MRestoreList'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'RestoreListInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mRestoreList'),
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
            name: NameNode(value: 'message'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'success'),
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
Mutation_MRestoreList _parserFn_Mutation_MRestoreList(
        Map<String, dynamic> data) =>
    Mutation_MRestoreList.fromJson(data);
typedef OnMutationCompleted_Mutation_MRestoreList = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MRestoreList?,
);

class Options_Mutation_MRestoreList
    extends graphql.MutationOptions<Mutation_MRestoreList> {
  Options_Mutation_MRestoreList({
    String? operationName,
    required Variables_Mutation_MRestoreList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRestoreList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRestoreList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRestoreList>? update,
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
                    data == null ? null : _parserFn_Mutation_MRestoreList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRestoreList,
          parserFn: _parserFn_Mutation_MRestoreList,
        );

  final OnMutationCompleted_Mutation_MRestoreList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MRestoreList
    extends graphql.WatchQueryOptions<Mutation_MRestoreList> {
  WatchOptions_Mutation_MRestoreList({
    String? operationName,
    required Variables_Mutation_MRestoreList variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRestoreList? typedOptimisticResult,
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
          document: documentNodeMutationMRestoreList,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MRestoreList,
        );
}

extension ClientExtension_Mutation_MRestoreList on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MRestoreList>> mutate_MRestoreList(
          Options_Mutation_MRestoreList options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MRestoreList> watchMutation_MRestoreList(
          WatchOptions_Mutation_MRestoreList options) =>
      this.watchMutation(options);
}

class Mutation_MRestoreList_HookResult {
  Mutation_MRestoreList_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MRestoreList runMutation;

  final graphql.QueryResult<Mutation_MRestoreList> result;
}

Mutation_MRestoreList_HookResult useMutation_MRestoreList(
    [WidgetOptions_Mutation_MRestoreList? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MRestoreList());
  return Mutation_MRestoreList_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MRestoreList> useWatchMutation_MRestoreList(
        WatchOptions_Mutation_MRestoreList options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MRestoreList
    extends graphql.MutationOptions<Mutation_MRestoreList> {
  WidgetOptions_Mutation_MRestoreList({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MRestoreList? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MRestoreList? onCompleted,
    graphql.OnMutationUpdate<Mutation_MRestoreList>? update,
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
                    data == null ? null : _parserFn_Mutation_MRestoreList(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMRestoreList,
          parserFn: _parserFn_Mutation_MRestoreList,
        );

  final OnMutationCompleted_Mutation_MRestoreList? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MRestoreList
    = graphql.MultiSourceResult<Mutation_MRestoreList> Function(
  Variables_Mutation_MRestoreList, {
  Object? optimisticResult,
  Mutation_MRestoreList? typedOptimisticResult,
});
typedef Builder_Mutation_MRestoreList = widgets.Widget Function(
  RunMutation_Mutation_MRestoreList,
  graphql.QueryResult<Mutation_MRestoreList>?,
);

class Mutation_MRestoreList_Widget
    extends graphql_flutter.Mutation<Mutation_MRestoreList> {
  Mutation_MRestoreList_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MRestoreList? options,
    required Builder_Mutation_MRestoreList builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MRestoreList(),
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

class Mutation_MRestoreList_mRestoreList {
  Mutation_MRestoreList_mRestoreList({
    required this.message,
    required this.success,
    this.$__typename = 'ReturnMessage',
  });

  factory Mutation_MRestoreList_mRestoreList.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation_MRestoreList_mRestoreList(
      message: (l$message as String),
      success: (l$success as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$success = success;
    _resultData['success'] = l$success;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$message,
      l$success,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MRestoreList_mRestoreList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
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

extension UtilityExtension_Mutation_MRestoreList_mRestoreList
    on Mutation_MRestoreList_mRestoreList {
  CopyWith_Mutation_MRestoreList_mRestoreList<
          Mutation_MRestoreList_mRestoreList>
      get copyWith => CopyWith_Mutation_MRestoreList_mRestoreList(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MRestoreList_mRestoreList<TRes> {
  factory CopyWith_Mutation_MRestoreList_mRestoreList(
    Mutation_MRestoreList_mRestoreList instance,
    TRes Function(Mutation_MRestoreList_mRestoreList) then,
  ) = _CopyWithImpl_Mutation_MRestoreList_mRestoreList;

  factory CopyWith_Mutation_MRestoreList_mRestoreList.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MRestoreList_mRestoreList;

  TRes call({
    String? message,
    bool? success,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MRestoreList_mRestoreList<TRes>
    implements CopyWith_Mutation_MRestoreList_mRestoreList<TRes> {
  _CopyWithImpl_Mutation_MRestoreList_mRestoreList(
    this._instance,
    this._then,
  );

  final Mutation_MRestoreList_mRestoreList _instance;

  final TRes Function(Mutation_MRestoreList_mRestoreList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MRestoreList_mRestoreList(
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        success: success == _undefined || success == null
            ? _instance.success
            : (success as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MRestoreList_mRestoreList<TRes>
    implements CopyWith_Mutation_MRestoreList_mRestoreList<TRes> {
  _CopyWithStubImpl_Mutation_MRestoreList_mRestoreList(this._res);

  TRes _res;

  call({
    String? message,
    bool? success,
    String? $__typename,
  }) =>
      _res;
}
