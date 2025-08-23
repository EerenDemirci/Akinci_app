// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MToggleItemPurchasedState {
  factory Variables_Mutation_MToggleItemPurchasedState({
    required Input_MarkItemAsPurchasedInput input,
    required bool isPurchased,
  }) =>
      Variables_Mutation_MToggleItemPurchasedState._({
        r'input': input,
        r'isPurchased': isPurchased,
      });

  Variables_Mutation_MToggleItemPurchasedState._(this._$data);

  factory Variables_Mutation_MToggleItemPurchasedState.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input_MarkItemAsPurchasedInput.fromJson(
        (l$input as Map<String, dynamic>));
    final l$isPurchased = data['isPurchased'];
    result$data['isPurchased'] = (l$isPurchased as bool);
    return Variables_Mutation_MToggleItemPurchasedState._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_MarkItemAsPurchasedInput get input =>
      (_$data['input'] as Input_MarkItemAsPurchasedInput);

  bool get isPurchased => (_$data['isPurchased'] as bool);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    final l$isPurchased = isPurchased;
    result$data['isPurchased'] = l$isPurchased;
    return result$data;
  }

  CopyWith_Variables_Mutation_MToggleItemPurchasedState<
          Variables_Mutation_MToggleItemPurchasedState>
      get copyWith => CopyWith_Variables_Mutation_MToggleItemPurchasedState(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MToggleItemPurchasedState ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    final l$isPurchased = isPurchased;
    final lOther$isPurchased = other.isPurchased;
    if (l$isPurchased != lOther$isPurchased) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    final l$isPurchased = isPurchased;
    return Object.hashAll([
      l$input,
      l$isPurchased,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_MToggleItemPurchasedState<TRes> {
  factory CopyWith_Variables_Mutation_MToggleItemPurchasedState(
    Variables_Mutation_MToggleItemPurchasedState instance,
    TRes Function(Variables_Mutation_MToggleItemPurchasedState) then,
  ) = _CopyWithImpl_Variables_Mutation_MToggleItemPurchasedState;

  factory CopyWith_Variables_Mutation_MToggleItemPurchasedState.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MToggleItemPurchasedState;

  TRes call({
    Input_MarkItemAsPurchasedInput? input,
    bool? isPurchased,
  });
}

class _CopyWithImpl_Variables_Mutation_MToggleItemPurchasedState<TRes>
    implements CopyWith_Variables_Mutation_MToggleItemPurchasedState<TRes> {
  _CopyWithImpl_Variables_Mutation_MToggleItemPurchasedState(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MToggleItemPurchasedState _instance;

  final TRes Function(Variables_Mutation_MToggleItemPurchasedState) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? input = _undefined,
    Object? isPurchased = _undefined,
  }) =>
      _then(Variables_Mutation_MToggleItemPurchasedState._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input_MarkItemAsPurchasedInput),
        if (isPurchased != _undefined && isPurchased != null)
          'isPurchased': (isPurchased as bool),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MToggleItemPurchasedState<TRes>
    implements CopyWith_Variables_Mutation_MToggleItemPurchasedState<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MToggleItemPurchasedState(this._res);

  TRes _res;

  call({
    Input_MarkItemAsPurchasedInput? input,
    bool? isPurchased,
  }) =>
      _res;
}

class Mutation_MToggleItemPurchasedState {
  Mutation_MToggleItemPurchasedState({
    required this.mToggleItemPurchasedState,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MToggleItemPurchasedState.fromJson(
      Map<String, dynamic> json) {
    final l$mToggleItemPurchasedState = json['mToggleItemPurchasedState'];
    final l$$__typename = json['__typename'];
    return Mutation_MToggleItemPurchasedState(
      mToggleItemPurchasedState:
          Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState.fromJson(
              (l$mToggleItemPurchasedState as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState
      mToggleItemPurchasedState;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mToggleItemPurchasedState = mToggleItemPurchasedState;
    _resultData['mToggleItemPurchasedState'] =
        l$mToggleItemPurchasedState.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mToggleItemPurchasedState = mToggleItemPurchasedState;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mToggleItemPurchasedState,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MToggleItemPurchasedState ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mToggleItemPurchasedState = mToggleItemPurchasedState;
    final lOther$mToggleItemPurchasedState = other.mToggleItemPurchasedState;
    if (l$mToggleItemPurchasedState != lOther$mToggleItemPurchasedState) {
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

extension UtilityExtension_Mutation_MToggleItemPurchasedState
    on Mutation_MToggleItemPurchasedState {
  CopyWith_Mutation_MToggleItemPurchasedState<
          Mutation_MToggleItemPurchasedState>
      get copyWith => CopyWith_Mutation_MToggleItemPurchasedState(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MToggleItemPurchasedState<TRes> {
  factory CopyWith_Mutation_MToggleItemPurchasedState(
    Mutation_MToggleItemPurchasedState instance,
    TRes Function(Mutation_MToggleItemPurchasedState) then,
  ) = _CopyWithImpl_Mutation_MToggleItemPurchasedState;

  factory CopyWith_Mutation_MToggleItemPurchasedState.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MToggleItemPurchasedState;

  TRes call({
    Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState?
        mToggleItemPurchasedState,
    String? $__typename,
  });
  CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<TRes>
      get mToggleItemPurchasedState;
}

class _CopyWithImpl_Mutation_MToggleItemPurchasedState<TRes>
    implements CopyWith_Mutation_MToggleItemPurchasedState<TRes> {
  _CopyWithImpl_Mutation_MToggleItemPurchasedState(
    this._instance,
    this._then,
  );

  final Mutation_MToggleItemPurchasedState _instance;

  final TRes Function(Mutation_MToggleItemPurchasedState) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mToggleItemPurchasedState = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MToggleItemPurchasedState(
        mToggleItemPurchasedState: mToggleItemPurchasedState == _undefined ||
                mToggleItemPurchasedState == null
            ? _instance.mToggleItemPurchasedState
            : (mToggleItemPurchasedState
                as Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<TRes>
      get mToggleItemPurchasedState {
    final local$mToggleItemPurchasedState = _instance.mToggleItemPurchasedState;
    return CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState(
        local$mToggleItemPurchasedState,
        (e) => call(mToggleItemPurchasedState: e));
  }
}

class _CopyWithStubImpl_Mutation_MToggleItemPurchasedState<TRes>
    implements CopyWith_Mutation_MToggleItemPurchasedState<TRes> {
  _CopyWithStubImpl_Mutation_MToggleItemPurchasedState(this._res);

  TRes _res;

  call({
    Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState?
        mToggleItemPurchasedState,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<TRes>
      get mToggleItemPurchasedState =>
          CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState
              .stub(_res);
}

const documentNodeMutationMToggleItemPurchasedState =
    DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MToggleItemPurchasedState'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'MarkItemAsPurchasedInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'isPurchased')),
        type: NamedTypeNode(
          name: NameNode(value: 'Boolean'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mToggleItemPurchasedState'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'input'),
            value: VariableNode(name: NameNode(value: 'input')),
          ),
          ArgumentNode(
            name: NameNode(value: 'isPurchased'),
            value: VariableNode(name: NameNode(value: 'isPurchased')),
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
Mutation_MToggleItemPurchasedState _parserFn_Mutation_MToggleItemPurchasedState(
        Map<String, dynamic> data) =>
    Mutation_MToggleItemPurchasedState.fromJson(data);
typedef OnMutationCompleted_Mutation_MToggleItemPurchasedState = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation_MToggleItemPurchasedState?,
);

class Options_Mutation_MToggleItemPurchasedState
    extends graphql.MutationOptions<Mutation_MToggleItemPurchasedState> {
  Options_Mutation_MToggleItemPurchasedState({
    String? operationName,
    required Variables_Mutation_MToggleItemPurchasedState variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MToggleItemPurchasedState? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MToggleItemPurchasedState? onCompleted,
    graphql.OnMutationUpdate<Mutation_MToggleItemPurchasedState>? update,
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
                        : _parserFn_Mutation_MToggleItemPurchasedState(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMToggleItemPurchasedState,
          parserFn: _parserFn_Mutation_MToggleItemPurchasedState,
        );

  final OnMutationCompleted_Mutation_MToggleItemPurchasedState?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MToggleItemPurchasedState
    extends graphql.WatchQueryOptions<Mutation_MToggleItemPurchasedState> {
  WatchOptions_Mutation_MToggleItemPurchasedState({
    String? operationName,
    required Variables_Mutation_MToggleItemPurchasedState variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MToggleItemPurchasedState? typedOptimisticResult,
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
          document: documentNodeMutationMToggleItemPurchasedState,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MToggleItemPurchasedState,
        );
}

extension ClientExtension_Mutation_MToggleItemPurchasedState
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MToggleItemPurchasedState>>
      mutate_MToggleItemPurchasedState(
              Options_Mutation_MToggleItemPurchasedState options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MToggleItemPurchasedState>
      watchMutation_MToggleItemPurchasedState(
              WatchOptions_Mutation_MToggleItemPurchasedState options) =>
          this.watchMutation(options);
}

class Mutation_MToggleItemPurchasedState_HookResult {
  Mutation_MToggleItemPurchasedState_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MToggleItemPurchasedState runMutation;

  final graphql.QueryResult<Mutation_MToggleItemPurchasedState> result;
}

Mutation_MToggleItemPurchasedState_HookResult
    useMutation_MToggleItemPurchasedState(
        [WidgetOptions_Mutation_MToggleItemPurchasedState? options]) {
  final result = graphql_flutter.useMutation(
      options ?? WidgetOptions_Mutation_MToggleItemPurchasedState());
  return Mutation_MToggleItemPurchasedState_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MToggleItemPurchasedState>
    useWatchMutation_MToggleItemPurchasedState(
            WatchOptions_Mutation_MToggleItemPurchasedState options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MToggleItemPurchasedState
    extends graphql.MutationOptions<Mutation_MToggleItemPurchasedState> {
  WidgetOptions_Mutation_MToggleItemPurchasedState({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MToggleItemPurchasedState? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MToggleItemPurchasedState? onCompleted,
    graphql.OnMutationUpdate<Mutation_MToggleItemPurchasedState>? update,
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
                        : _parserFn_Mutation_MToggleItemPurchasedState(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMToggleItemPurchasedState,
          parserFn: _parserFn_Mutation_MToggleItemPurchasedState,
        );

  final OnMutationCompleted_Mutation_MToggleItemPurchasedState?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MToggleItemPurchasedState
    = graphql.MultiSourceResult<Mutation_MToggleItemPurchasedState> Function(
  Variables_Mutation_MToggleItemPurchasedState, {
  Object? optimisticResult,
  Mutation_MToggleItemPurchasedState? typedOptimisticResult,
});
typedef Builder_Mutation_MToggleItemPurchasedState = widgets.Widget Function(
  RunMutation_Mutation_MToggleItemPurchasedState,
  graphql.QueryResult<Mutation_MToggleItemPurchasedState>?,
);

class Mutation_MToggleItemPurchasedState_Widget
    extends graphql_flutter.Mutation<Mutation_MToggleItemPurchasedState> {
  Mutation_MToggleItemPurchasedState_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MToggleItemPurchasedState? options,
    required Builder_Mutation_MToggleItemPurchasedState builder,
  }) : super(
          key: key,
          options:
              options ?? WidgetOptions_Mutation_MToggleItemPurchasedState(),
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

class Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState {
  Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState({
    required this.id,
    this.$__typename = 'ListEntity',
  });

  factory Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState(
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
    if (other
            is! Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState ||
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

extension UtilityExtension_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState
    on Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState {
  CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<
          Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState>
      get copyWith =>
          CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<
    TRes> {
  factory CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState(
    Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState instance,
    TRes Function(Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState)
        then,
  ) = _CopyWithImpl_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState;

  factory CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<
        TRes>
    implements
        CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<
            TRes> {
  _CopyWithImpl_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState(
    this._instance,
    this._then,
  );

  final Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState _instance;

  final TRes Function(
      Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<
        TRes>
    implements
        CopyWith_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState<
            TRes> {
  _CopyWithStubImpl_Mutation_MToggleItemPurchasedState_mToggleItemPurchasedState(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
