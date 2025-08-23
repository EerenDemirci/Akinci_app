// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MobileVerifySignupOtp {
  factory Variables_Mutation_MobileVerifySignupOtp(
          {required Input_VerifyOtpInput verifyOtpInput}) =>
      Variables_Mutation_MobileVerifySignupOtp._({
        r'verifyOtpInput': verifyOtpInput,
      });

  Variables_Mutation_MobileVerifySignupOtp._(this._$data);

  factory Variables_Mutation_MobileVerifySignupOtp.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$verifyOtpInput = data['verifyOtpInput'];
    result$data['verifyOtpInput'] = Input_VerifyOtpInput.fromJson(
        (l$verifyOtpInput as Map<String, dynamic>));
    return Variables_Mutation_MobileVerifySignupOtp._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_VerifyOtpInput get verifyOtpInput =>
      (_$data['verifyOtpInput'] as Input_VerifyOtpInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$verifyOtpInput = verifyOtpInput;
    result$data['verifyOtpInput'] = l$verifyOtpInput.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MobileVerifySignupOtp<
          Variables_Mutation_MobileVerifySignupOtp>
      get copyWith => CopyWith_Variables_Mutation_MobileVerifySignupOtp(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MobileVerifySignupOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$verifyOtpInput = verifyOtpInput;
    final lOther$verifyOtpInput = other.verifyOtpInput;
    if (l$verifyOtpInput != lOther$verifyOtpInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$verifyOtpInput = verifyOtpInput;
    return Object.hashAll([l$verifyOtpInput]);
  }
}

abstract class CopyWith_Variables_Mutation_MobileVerifySignupOtp<TRes> {
  factory CopyWith_Variables_Mutation_MobileVerifySignupOtp(
    Variables_Mutation_MobileVerifySignupOtp instance,
    TRes Function(Variables_Mutation_MobileVerifySignupOtp) then,
  ) = _CopyWithImpl_Variables_Mutation_MobileVerifySignupOtp;

  factory CopyWith_Variables_Mutation_MobileVerifySignupOtp.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MobileVerifySignupOtp;

  TRes call({Input_VerifyOtpInput? verifyOtpInput});
}

class _CopyWithImpl_Variables_Mutation_MobileVerifySignupOtp<TRes>
    implements CopyWith_Variables_Mutation_MobileVerifySignupOtp<TRes> {
  _CopyWithImpl_Variables_Mutation_MobileVerifySignupOtp(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MobileVerifySignupOtp _instance;

  final TRes Function(Variables_Mutation_MobileVerifySignupOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? verifyOtpInput = _undefined}) =>
      _then(Variables_Mutation_MobileVerifySignupOtp._({
        ..._instance._$data,
        if (verifyOtpInput != _undefined && verifyOtpInput != null)
          'verifyOtpInput': (verifyOtpInput as Input_VerifyOtpInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MobileVerifySignupOtp<TRes>
    implements CopyWith_Variables_Mutation_MobileVerifySignupOtp<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MobileVerifySignupOtp(this._res);

  TRes _res;

  call({Input_VerifyOtpInput? verifyOtpInput}) => _res;
}

class Mutation_MobileVerifySignupOtp {
  Mutation_MobileVerifySignupOtp({
    required this.mobileVerifySignupOtp,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MobileVerifySignupOtp.fromJson(Map<String, dynamic> json) {
    final l$mobileVerifySignupOtp = json['mobileVerifySignupOtp'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileVerifySignupOtp(
      mobileVerifySignupOtp:
          Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp.fromJson(
              (l$mobileVerifySignupOtp as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp
      mobileVerifySignupOtp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileVerifySignupOtp = mobileVerifySignupOtp;
    _resultData['mobileVerifySignupOtp'] = l$mobileVerifySignupOtp.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileVerifySignupOtp = mobileVerifySignupOtp;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileVerifySignupOtp,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileVerifySignupOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileVerifySignupOtp = mobileVerifySignupOtp;
    final lOther$mobileVerifySignupOtp = other.mobileVerifySignupOtp;
    if (l$mobileVerifySignupOtp != lOther$mobileVerifySignupOtp) {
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

extension UtilityExtension_Mutation_MobileVerifySignupOtp
    on Mutation_MobileVerifySignupOtp {
  CopyWith_Mutation_MobileVerifySignupOtp<Mutation_MobileVerifySignupOtp>
      get copyWith => CopyWith_Mutation_MobileVerifySignupOtp(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileVerifySignupOtp<TRes> {
  factory CopyWith_Mutation_MobileVerifySignupOtp(
    Mutation_MobileVerifySignupOtp instance,
    TRes Function(Mutation_MobileVerifySignupOtp) then,
  ) = _CopyWithImpl_Mutation_MobileVerifySignupOtp;

  factory CopyWith_Mutation_MobileVerifySignupOtp.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileVerifySignupOtp;

  TRes call({
    Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp? mobileVerifySignupOtp,
    String? $__typename,
  });
  CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<TRes>
      get mobileVerifySignupOtp;
}

class _CopyWithImpl_Mutation_MobileVerifySignupOtp<TRes>
    implements CopyWith_Mutation_MobileVerifySignupOtp<TRes> {
  _CopyWithImpl_Mutation_MobileVerifySignupOtp(
    this._instance,
    this._then,
  );

  final Mutation_MobileVerifySignupOtp _instance;

  final TRes Function(Mutation_MobileVerifySignupOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileVerifySignupOtp = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileVerifySignupOtp(
        mobileVerifySignupOtp:
            mobileVerifySignupOtp == _undefined || mobileVerifySignupOtp == null
                ? _instance.mobileVerifySignupOtp
                : (mobileVerifySignupOtp
                    as Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<TRes>
      get mobileVerifySignupOtp {
    final local$mobileVerifySignupOtp = _instance.mobileVerifySignupOtp;
    return CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp(
        local$mobileVerifySignupOtp, (e) => call(mobileVerifySignupOtp: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileVerifySignupOtp<TRes>
    implements CopyWith_Mutation_MobileVerifySignupOtp<TRes> {
  _CopyWithStubImpl_Mutation_MobileVerifySignupOtp(this._res);

  TRes _res;

  call({
    Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp? mobileVerifySignupOtp,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<TRes>
      get mobileVerifySignupOtp =>
          CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp.stub(
              _res);
}

const documentNodeMutationMobileVerifySignupOtp = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MobileVerifySignupOtp'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'verifyOtpInput')),
        type: NamedTypeNode(
          name: NameNode(value: 'VerifyOtpInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mobileVerifySignupOtp'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'verifyOtpInput'),
            value: VariableNode(name: NameNode(value: 'verifyOtpInput')),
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
Mutation_MobileVerifySignupOtp _parserFn_Mutation_MobileVerifySignupOtp(
        Map<String, dynamic> data) =>
    Mutation_MobileVerifySignupOtp.fromJson(data);
typedef OnMutationCompleted_Mutation_MobileVerifySignupOtp = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation_MobileVerifySignupOtp?,
);

class Options_Mutation_MobileVerifySignupOtp
    extends graphql.MutationOptions<Mutation_MobileVerifySignupOtp> {
  Options_Mutation_MobileVerifySignupOtp({
    String? operationName,
    required Variables_Mutation_MobileVerifySignupOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileVerifySignupOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileVerifySignupOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileVerifySignupOtp>? update,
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
                        : _parserFn_Mutation_MobileVerifySignupOtp(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileVerifySignupOtp,
          parserFn: _parserFn_Mutation_MobileVerifySignupOtp,
        );

  final OnMutationCompleted_Mutation_MobileVerifySignupOtp?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MobileVerifySignupOtp
    extends graphql.WatchQueryOptions<Mutation_MobileVerifySignupOtp> {
  WatchOptions_Mutation_MobileVerifySignupOtp({
    String? operationName,
    required Variables_Mutation_MobileVerifySignupOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileVerifySignupOtp? typedOptimisticResult,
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
          document: documentNodeMutationMobileVerifySignupOtp,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MobileVerifySignupOtp,
        );
}

extension ClientExtension_Mutation_MobileVerifySignupOtp
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MobileVerifySignupOtp>>
      mutate_MobileVerifySignupOtp(
              Options_Mutation_MobileVerifySignupOtp options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MobileVerifySignupOtp>
      watchMutation_MobileVerifySignupOtp(
              WatchOptions_Mutation_MobileVerifySignupOtp options) =>
          this.watchMutation(options);
}

class Mutation_MobileVerifySignupOtp_HookResult {
  Mutation_MobileVerifySignupOtp_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MobileVerifySignupOtp runMutation;

  final graphql.QueryResult<Mutation_MobileVerifySignupOtp> result;
}

Mutation_MobileVerifySignupOtp_HookResult useMutation_MobileVerifySignupOtp(
    [WidgetOptions_Mutation_MobileVerifySignupOtp? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MobileVerifySignupOtp());
  return Mutation_MobileVerifySignupOtp_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MobileVerifySignupOtp>
    useWatchMutation_MobileVerifySignupOtp(
            WatchOptions_Mutation_MobileVerifySignupOtp options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MobileVerifySignupOtp
    extends graphql.MutationOptions<Mutation_MobileVerifySignupOtp> {
  WidgetOptions_Mutation_MobileVerifySignupOtp({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileVerifySignupOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileVerifySignupOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileVerifySignupOtp>? update,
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
                        : _parserFn_Mutation_MobileVerifySignupOtp(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileVerifySignupOtp,
          parserFn: _parserFn_Mutation_MobileVerifySignupOtp,
        );

  final OnMutationCompleted_Mutation_MobileVerifySignupOtp?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MobileVerifySignupOtp
    = graphql.MultiSourceResult<Mutation_MobileVerifySignupOtp> Function(
  Variables_Mutation_MobileVerifySignupOtp, {
  Object? optimisticResult,
  Mutation_MobileVerifySignupOtp? typedOptimisticResult,
});
typedef Builder_Mutation_MobileVerifySignupOtp = widgets.Widget Function(
  RunMutation_Mutation_MobileVerifySignupOtp,
  graphql.QueryResult<Mutation_MobileVerifySignupOtp>?,
);

class Mutation_MobileVerifySignupOtp_Widget
    extends graphql_flutter.Mutation<Mutation_MobileVerifySignupOtp> {
  Mutation_MobileVerifySignupOtp_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MobileVerifySignupOtp? options,
    required Builder_Mutation_MobileVerifySignupOtp builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MobileVerifySignupOtp(),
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

class Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp {
  Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp({
    required this.message,
    required this.success,
    this.$__typename = 'ReturnMessage',
  });

  factory Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp(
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
    if (other is! Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp ||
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

extension UtilityExtension_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp
    on Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp {
  CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<
          Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp>
      get copyWith =>
          CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<
    TRes> {
  factory CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp(
    Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp instance,
    TRes Function(Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp) then,
  ) = _CopyWithImpl_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp;

  factory CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp;

  TRes call({
    String? message,
    bool? success,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<TRes>
    implements
        CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<TRes> {
  _CopyWithImpl_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp(
    this._instance,
    this._then,
  );

  final Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp _instance;

  final TRes Function(Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp(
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

class _CopyWithStubImpl_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<
        TRes>
    implements
        CopyWith_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp<TRes> {
  _CopyWithStubImpl_Mutation_MobileVerifySignupOtp_mobileVerifySignupOtp(
      this._res);

  TRes _res;

  call({
    String? message,
    bool? success,
    String? $__typename,
  }) =>
      _res;
}
