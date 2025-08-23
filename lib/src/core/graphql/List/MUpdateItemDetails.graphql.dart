// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MUpdateItemDetails {
  factory Variables_Mutation_MUpdateItemDetails(
          {required Input_UpdateItemDetailsInput input}) =>
      Variables_Mutation_MUpdateItemDetails._({
        r'input': input,
      });

  Variables_Mutation_MUpdateItemDetails._(this._$data);

  factory Variables_Mutation_MUpdateItemDetails.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input_UpdateItemDetailsInput.fromJson(
        (l$input as Map<String, dynamic>));
    return Variables_Mutation_MUpdateItemDetails._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_UpdateItemDetailsInput get input =>
      (_$data['input'] as Input_UpdateItemDetailsInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MUpdateItemDetails<
          Variables_Mutation_MUpdateItemDetails>
      get copyWith => CopyWith_Variables_Mutation_MUpdateItemDetails(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MUpdateItemDetails ||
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

abstract class CopyWith_Variables_Mutation_MUpdateItemDetails<TRes> {
  factory CopyWith_Variables_Mutation_MUpdateItemDetails(
    Variables_Mutation_MUpdateItemDetails instance,
    TRes Function(Variables_Mutation_MUpdateItemDetails) then,
  ) = _CopyWithImpl_Variables_Mutation_MUpdateItemDetails;

  factory CopyWith_Variables_Mutation_MUpdateItemDetails.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MUpdateItemDetails;

  TRes call({Input_UpdateItemDetailsInput? input});
}

class _CopyWithImpl_Variables_Mutation_MUpdateItemDetails<TRes>
    implements CopyWith_Variables_Mutation_MUpdateItemDetails<TRes> {
  _CopyWithImpl_Variables_Mutation_MUpdateItemDetails(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MUpdateItemDetails _instance;

  final TRes Function(Variables_Mutation_MUpdateItemDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables_Mutation_MUpdateItemDetails._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input_UpdateItemDetailsInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MUpdateItemDetails<TRes>
    implements CopyWith_Variables_Mutation_MUpdateItemDetails<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MUpdateItemDetails(this._res);

  TRes _res;

  call({Input_UpdateItemDetailsInput? input}) => _res;
}

class Mutation_MUpdateItemDetails {
  Mutation_MUpdateItemDetails({
    required this.mUpdateItemDetails,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MUpdateItemDetails.fromJson(Map<String, dynamic> json) {
    final l$mUpdateItemDetails = json['mUpdateItemDetails'];
    final l$$__typename = json['__typename'];
    return Mutation_MUpdateItemDetails(
      mUpdateItemDetails:
          Mutation_MUpdateItemDetails_mUpdateItemDetails.fromJson(
              (l$mUpdateItemDetails as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MUpdateItemDetails_mUpdateItemDetails mUpdateItemDetails;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mUpdateItemDetails = mUpdateItemDetails;
    _resultData['mUpdateItemDetails'] = l$mUpdateItemDetails.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mUpdateItemDetails = mUpdateItemDetails;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mUpdateItemDetails,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MUpdateItemDetails ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mUpdateItemDetails = mUpdateItemDetails;
    final lOther$mUpdateItemDetails = other.mUpdateItemDetails;
    if (l$mUpdateItemDetails != lOther$mUpdateItemDetails) {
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

extension UtilityExtension_Mutation_MUpdateItemDetails
    on Mutation_MUpdateItemDetails {
  CopyWith_Mutation_MUpdateItemDetails<Mutation_MUpdateItemDetails>
      get copyWith => CopyWith_Mutation_MUpdateItemDetails(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MUpdateItemDetails<TRes> {
  factory CopyWith_Mutation_MUpdateItemDetails(
    Mutation_MUpdateItemDetails instance,
    TRes Function(Mutation_MUpdateItemDetails) then,
  ) = _CopyWithImpl_Mutation_MUpdateItemDetails;

  factory CopyWith_Mutation_MUpdateItemDetails.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MUpdateItemDetails;

  TRes call({
    Mutation_MUpdateItemDetails_mUpdateItemDetails? mUpdateItemDetails,
    String? $__typename,
  });
  CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes>
      get mUpdateItemDetails;
}

class _CopyWithImpl_Mutation_MUpdateItemDetails<TRes>
    implements CopyWith_Mutation_MUpdateItemDetails<TRes> {
  _CopyWithImpl_Mutation_MUpdateItemDetails(
    this._instance,
    this._then,
  );

  final Mutation_MUpdateItemDetails _instance;

  final TRes Function(Mutation_MUpdateItemDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mUpdateItemDetails = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MUpdateItemDetails(
        mUpdateItemDetails:
            mUpdateItemDetails == _undefined || mUpdateItemDetails == null
                ? _instance.mUpdateItemDetails
                : (mUpdateItemDetails
                    as Mutation_MUpdateItemDetails_mUpdateItemDetails),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes>
      get mUpdateItemDetails {
    final local$mUpdateItemDetails = _instance.mUpdateItemDetails;
    return CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails(
        local$mUpdateItemDetails, (e) => call(mUpdateItemDetails: e));
  }
}

class _CopyWithStubImpl_Mutation_MUpdateItemDetails<TRes>
    implements CopyWith_Mutation_MUpdateItemDetails<TRes> {
  _CopyWithStubImpl_Mutation_MUpdateItemDetails(this._res);

  TRes _res;

  call({
    Mutation_MUpdateItemDetails_mUpdateItemDetails? mUpdateItemDetails,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes>
      get mUpdateItemDetails =>
          CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails.stub(_res);
}

const documentNodeMutationMUpdateItemDetails = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MUpdateItemDetails'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'UpdateItemDetailsInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mUpdateItemDetails'),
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
Mutation_MUpdateItemDetails _parserFn_Mutation_MUpdateItemDetails(
        Map<String, dynamic> data) =>
    Mutation_MUpdateItemDetails.fromJson(data);
typedef OnMutationCompleted_Mutation_MUpdateItemDetails = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation_MUpdateItemDetails?,
);

class Options_Mutation_MUpdateItemDetails
    extends graphql.MutationOptions<Mutation_MUpdateItemDetails> {
  Options_Mutation_MUpdateItemDetails({
    String? operationName,
    required Variables_Mutation_MUpdateItemDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MUpdateItemDetails? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MUpdateItemDetails? onCompleted,
    graphql.OnMutationUpdate<Mutation_MUpdateItemDetails>? update,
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
                        : _parserFn_Mutation_MUpdateItemDetails(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMUpdateItemDetails,
          parserFn: _parserFn_Mutation_MUpdateItemDetails,
        );

  final OnMutationCompleted_Mutation_MUpdateItemDetails? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MUpdateItemDetails
    extends graphql.WatchQueryOptions<Mutation_MUpdateItemDetails> {
  WatchOptions_Mutation_MUpdateItemDetails({
    String? operationName,
    required Variables_Mutation_MUpdateItemDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MUpdateItemDetails? typedOptimisticResult,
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
          document: documentNodeMutationMUpdateItemDetails,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MUpdateItemDetails,
        );
}

extension ClientExtension_Mutation_MUpdateItemDetails on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MUpdateItemDetails>>
      mutate_MUpdateItemDetails(
              Options_Mutation_MUpdateItemDetails options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MUpdateItemDetails>
      watchMutation_MUpdateItemDetails(
              WatchOptions_Mutation_MUpdateItemDetails options) =>
          this.watchMutation(options);
}

class Mutation_MUpdateItemDetails_HookResult {
  Mutation_MUpdateItemDetails_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MUpdateItemDetails runMutation;

  final graphql.QueryResult<Mutation_MUpdateItemDetails> result;
}

Mutation_MUpdateItemDetails_HookResult useMutation_MUpdateItemDetails(
    [WidgetOptions_Mutation_MUpdateItemDetails? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MUpdateItemDetails());
  return Mutation_MUpdateItemDetails_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MUpdateItemDetails>
    useWatchMutation_MUpdateItemDetails(
            WatchOptions_Mutation_MUpdateItemDetails options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MUpdateItemDetails
    extends graphql.MutationOptions<Mutation_MUpdateItemDetails> {
  WidgetOptions_Mutation_MUpdateItemDetails({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MUpdateItemDetails? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MUpdateItemDetails? onCompleted,
    graphql.OnMutationUpdate<Mutation_MUpdateItemDetails>? update,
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
                        : _parserFn_Mutation_MUpdateItemDetails(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMUpdateItemDetails,
          parserFn: _parserFn_Mutation_MUpdateItemDetails,
        );

  final OnMutationCompleted_Mutation_MUpdateItemDetails? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MUpdateItemDetails
    = graphql.MultiSourceResult<Mutation_MUpdateItemDetails> Function(
  Variables_Mutation_MUpdateItemDetails, {
  Object? optimisticResult,
  Mutation_MUpdateItemDetails? typedOptimisticResult,
});
typedef Builder_Mutation_MUpdateItemDetails = widgets.Widget Function(
  RunMutation_Mutation_MUpdateItemDetails,
  graphql.QueryResult<Mutation_MUpdateItemDetails>?,
);

class Mutation_MUpdateItemDetails_Widget
    extends graphql_flutter.Mutation<Mutation_MUpdateItemDetails> {
  Mutation_MUpdateItemDetails_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MUpdateItemDetails? options,
    required Builder_Mutation_MUpdateItemDetails builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MUpdateItemDetails(),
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

class Mutation_MUpdateItemDetails_mUpdateItemDetails {
  Mutation_MUpdateItemDetails_mUpdateItemDetails({
    required this.message,
    required this.success,
    this.$__typename = 'ReturnMessage',
  });

  factory Mutation_MUpdateItemDetails_mUpdateItemDetails.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation_MUpdateItemDetails_mUpdateItemDetails(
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
    if (other is! Mutation_MUpdateItemDetails_mUpdateItemDetails ||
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

extension UtilityExtension_Mutation_MUpdateItemDetails_mUpdateItemDetails
    on Mutation_MUpdateItemDetails_mUpdateItemDetails {
  CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails<
          Mutation_MUpdateItemDetails_mUpdateItemDetails>
      get copyWith => CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes> {
  factory CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails(
    Mutation_MUpdateItemDetails_mUpdateItemDetails instance,
    TRes Function(Mutation_MUpdateItemDetails_mUpdateItemDetails) then,
  ) = _CopyWithImpl_Mutation_MUpdateItemDetails_mUpdateItemDetails;

  factory CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MUpdateItemDetails_mUpdateItemDetails;

  TRes call({
    String? message,
    bool? success,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes>
    implements CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes> {
  _CopyWithImpl_Mutation_MUpdateItemDetails_mUpdateItemDetails(
    this._instance,
    this._then,
  );

  final Mutation_MUpdateItemDetails_mUpdateItemDetails _instance;

  final TRes Function(Mutation_MUpdateItemDetails_mUpdateItemDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MUpdateItemDetails_mUpdateItemDetails(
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

class _CopyWithStubImpl_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes>
    implements CopyWith_Mutation_MUpdateItemDetails_mUpdateItemDetails<TRes> {
  _CopyWithStubImpl_Mutation_MUpdateItemDetails_mUpdateItemDetails(this._res);

  TRes _res;

  call({
    String? message,
    bool? success,
    String? $__typename,
  }) =>
      _res;
}
