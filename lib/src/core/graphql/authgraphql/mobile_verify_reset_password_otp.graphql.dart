// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MobileVerifyResetPasswordOtp {
  factory Variables_Mutation_MobileVerifyResetPasswordOtp(
          {required Input_VerifyOtpInput verifyOtpInput}) =>
      Variables_Mutation_MobileVerifyResetPasswordOtp._({
        r'verifyOtpInput': verifyOtpInput,
      });

  Variables_Mutation_MobileVerifyResetPasswordOtp._(this._$data);

  factory Variables_Mutation_MobileVerifyResetPasswordOtp.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$verifyOtpInput = data['verifyOtpInput'];
    result$data['verifyOtpInput'] = Input_VerifyOtpInput.fromJson(
        (l$verifyOtpInput as Map<String, dynamic>));
    return Variables_Mutation_MobileVerifyResetPasswordOtp._(result$data);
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

  CopyWith_Variables_Mutation_MobileVerifyResetPasswordOtp<
          Variables_Mutation_MobileVerifyResetPasswordOtp>
      get copyWith => CopyWith_Variables_Mutation_MobileVerifyResetPasswordOtp(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MobileVerifyResetPasswordOtp ||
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

abstract class CopyWith_Variables_Mutation_MobileVerifyResetPasswordOtp<TRes> {
  factory CopyWith_Variables_Mutation_MobileVerifyResetPasswordOtp(
    Variables_Mutation_MobileVerifyResetPasswordOtp instance,
    TRes Function(Variables_Mutation_MobileVerifyResetPasswordOtp) then,
  ) = _CopyWithImpl_Variables_Mutation_MobileVerifyResetPasswordOtp;

  factory CopyWith_Variables_Mutation_MobileVerifyResetPasswordOtp.stub(
          TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MobileVerifyResetPasswordOtp;

  TRes call({Input_VerifyOtpInput? verifyOtpInput});
}

class _CopyWithImpl_Variables_Mutation_MobileVerifyResetPasswordOtp<TRes>
    implements CopyWith_Variables_Mutation_MobileVerifyResetPasswordOtp<TRes> {
  _CopyWithImpl_Variables_Mutation_MobileVerifyResetPasswordOtp(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MobileVerifyResetPasswordOtp _instance;

  final TRes Function(Variables_Mutation_MobileVerifyResetPasswordOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? verifyOtpInput = _undefined}) =>
      _then(Variables_Mutation_MobileVerifyResetPasswordOtp._({
        ..._instance._$data,
        if (verifyOtpInput != _undefined && verifyOtpInput != null)
          'verifyOtpInput': (verifyOtpInput as Input_VerifyOtpInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MobileVerifyResetPasswordOtp<TRes>
    implements CopyWith_Variables_Mutation_MobileVerifyResetPasswordOtp<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MobileVerifyResetPasswordOtp(this._res);

  TRes _res;

  call({Input_VerifyOtpInput? verifyOtpInput}) => _res;
}

class Mutation_MobileVerifyResetPasswordOtp {
  Mutation_MobileVerifyResetPasswordOtp({
    required this.mobileVerifyResetPasswordOtp,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MobileVerifyResetPasswordOtp.fromJson(
      Map<String, dynamic> json) {
    final l$mobileVerifyResetPasswordOtp = json['mobileVerifyResetPasswordOtp'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileVerifyResetPasswordOtp(
      mobileVerifyResetPasswordOtp:
          Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp
              .fromJson(
                  (l$mobileVerifyResetPasswordOtp as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp
      mobileVerifyResetPasswordOtp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileVerifyResetPasswordOtp = mobileVerifyResetPasswordOtp;
    _resultData['mobileVerifyResetPasswordOtp'] =
        l$mobileVerifyResetPasswordOtp.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileVerifyResetPasswordOtp = mobileVerifyResetPasswordOtp;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileVerifyResetPasswordOtp,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileVerifyResetPasswordOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileVerifyResetPasswordOtp = mobileVerifyResetPasswordOtp;
    final lOther$mobileVerifyResetPasswordOtp =
        other.mobileVerifyResetPasswordOtp;
    if (l$mobileVerifyResetPasswordOtp != lOther$mobileVerifyResetPasswordOtp) {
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

extension UtilityExtension_Mutation_MobileVerifyResetPasswordOtp
    on Mutation_MobileVerifyResetPasswordOtp {
  CopyWith_Mutation_MobileVerifyResetPasswordOtp<
          Mutation_MobileVerifyResetPasswordOtp>
      get copyWith => CopyWith_Mutation_MobileVerifyResetPasswordOtp(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileVerifyResetPasswordOtp<TRes> {
  factory CopyWith_Mutation_MobileVerifyResetPasswordOtp(
    Mutation_MobileVerifyResetPasswordOtp instance,
    TRes Function(Mutation_MobileVerifyResetPasswordOtp) then,
  ) = _CopyWithImpl_Mutation_MobileVerifyResetPasswordOtp;

  factory CopyWith_Mutation_MobileVerifyResetPasswordOtp.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileVerifyResetPasswordOtp;

  TRes call({
    Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp?
        mobileVerifyResetPasswordOtp,
    String? $__typename,
  });
  CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
      TRes> get mobileVerifyResetPasswordOtp;
}

class _CopyWithImpl_Mutation_MobileVerifyResetPasswordOtp<TRes>
    implements CopyWith_Mutation_MobileVerifyResetPasswordOtp<TRes> {
  _CopyWithImpl_Mutation_MobileVerifyResetPasswordOtp(
    this._instance,
    this._then,
  );

  final Mutation_MobileVerifyResetPasswordOtp _instance;

  final TRes Function(Mutation_MobileVerifyResetPasswordOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileVerifyResetPasswordOtp = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileVerifyResetPasswordOtp(
        mobileVerifyResetPasswordOtp: mobileVerifyResetPasswordOtp ==
                    _undefined ||
                mobileVerifyResetPasswordOtp == null
            ? _instance.mobileVerifyResetPasswordOtp
            : (mobileVerifyResetPasswordOtp
                as Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
      TRes> get mobileVerifyResetPasswordOtp {
    final local$mobileVerifyResetPasswordOtp =
        _instance.mobileVerifyResetPasswordOtp;
    return CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp(
        local$mobileVerifyResetPasswordOtp,
        (e) => call(mobileVerifyResetPasswordOtp: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileVerifyResetPasswordOtp<TRes>
    implements CopyWith_Mutation_MobileVerifyResetPasswordOtp<TRes> {
  _CopyWithStubImpl_Mutation_MobileVerifyResetPasswordOtp(this._res);

  TRes _res;

  call({
    Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp?
        mobileVerifyResetPasswordOtp,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
          TRes>
      get mobileVerifyResetPasswordOtp =>
          CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp
              .stub(_res);
}

const documentNodeMutationMobileVerifyResetPasswordOtp =
    DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MobileVerifyResetPasswordOtp'),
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
        name: NameNode(value: 'mobileVerifyResetPasswordOtp'),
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
            name: NameNode(value: 'resetToken'),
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
Mutation_MobileVerifyResetPasswordOtp
    _parserFn_Mutation_MobileVerifyResetPasswordOtp(
            Map<String, dynamic> data) =>
        Mutation_MobileVerifyResetPasswordOtp.fromJson(data);
typedef OnMutationCompleted_Mutation_MobileVerifyResetPasswordOtp
    = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MobileVerifyResetPasswordOtp?,
);

class Options_Mutation_MobileVerifyResetPasswordOtp
    extends graphql.MutationOptions<Mutation_MobileVerifyResetPasswordOtp> {
  Options_Mutation_MobileVerifyResetPasswordOtp({
    String? operationName,
    required Variables_Mutation_MobileVerifyResetPasswordOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileVerifyResetPasswordOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileVerifyResetPasswordOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileVerifyResetPasswordOtp>? update,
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
                        : _parserFn_Mutation_MobileVerifyResetPasswordOtp(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileVerifyResetPasswordOtp,
          parserFn: _parserFn_Mutation_MobileVerifyResetPasswordOtp,
        );

  final OnMutationCompleted_Mutation_MobileVerifyResetPasswordOtp?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MobileVerifyResetPasswordOtp
    extends graphql.WatchQueryOptions<Mutation_MobileVerifyResetPasswordOtp> {
  WatchOptions_Mutation_MobileVerifyResetPasswordOtp({
    String? operationName,
    required Variables_Mutation_MobileVerifyResetPasswordOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileVerifyResetPasswordOtp? typedOptimisticResult,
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
          document: documentNodeMutationMobileVerifyResetPasswordOtp,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MobileVerifyResetPasswordOtp,
        );
}

extension ClientExtension_Mutation_MobileVerifyResetPasswordOtp
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MobileVerifyResetPasswordOtp>>
      mutate_MobileVerifyResetPasswordOtp(
              Options_Mutation_MobileVerifyResetPasswordOtp options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MobileVerifyResetPasswordOtp>
      watchMutation_MobileVerifyResetPasswordOtp(
              WatchOptions_Mutation_MobileVerifyResetPasswordOtp options) =>
          this.watchMutation(options);
}

class Mutation_MobileVerifyResetPasswordOtp_HookResult {
  Mutation_MobileVerifyResetPasswordOtp_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MobileVerifyResetPasswordOtp runMutation;

  final graphql.QueryResult<Mutation_MobileVerifyResetPasswordOtp> result;
}

Mutation_MobileVerifyResetPasswordOtp_HookResult
    useMutation_MobileVerifyResetPasswordOtp(
        [WidgetOptions_Mutation_MobileVerifyResetPasswordOtp? options]) {
  final result = graphql_flutter.useMutation(
      options ?? WidgetOptions_Mutation_MobileVerifyResetPasswordOtp());
  return Mutation_MobileVerifyResetPasswordOtp_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MobileVerifyResetPasswordOtp>
    useWatchMutation_MobileVerifyResetPasswordOtp(
            WatchOptions_Mutation_MobileVerifyResetPasswordOtp options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MobileVerifyResetPasswordOtp
    extends graphql.MutationOptions<Mutation_MobileVerifyResetPasswordOtp> {
  WidgetOptions_Mutation_MobileVerifyResetPasswordOtp({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileVerifyResetPasswordOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileVerifyResetPasswordOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileVerifyResetPasswordOtp>? update,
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
                        : _parserFn_Mutation_MobileVerifyResetPasswordOtp(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileVerifyResetPasswordOtp,
          parserFn: _parserFn_Mutation_MobileVerifyResetPasswordOtp,
        );

  final OnMutationCompleted_Mutation_MobileVerifyResetPasswordOtp?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MobileVerifyResetPasswordOtp
    = graphql.MultiSourceResult<Mutation_MobileVerifyResetPasswordOtp> Function(
  Variables_Mutation_MobileVerifyResetPasswordOtp, {
  Object? optimisticResult,
  Mutation_MobileVerifyResetPasswordOtp? typedOptimisticResult,
});
typedef Builder_Mutation_MobileVerifyResetPasswordOtp = widgets.Widget Function(
  RunMutation_Mutation_MobileVerifyResetPasswordOtp,
  graphql.QueryResult<Mutation_MobileVerifyResetPasswordOtp>?,
);

class Mutation_MobileVerifyResetPasswordOtp_Widget
    extends graphql_flutter.Mutation<Mutation_MobileVerifyResetPasswordOtp> {
  Mutation_MobileVerifyResetPasswordOtp_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MobileVerifyResetPasswordOtp? options,
    required Builder_Mutation_MobileVerifyResetPasswordOtp builder,
  }) : super(
          key: key,
          options:
              options ?? WidgetOptions_Mutation_MobileVerifyResetPasswordOtp(),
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

class Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp {
  Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp({
    required this.message,
    required this.resetToken,
    required this.success,
    this.$__typename = 'ResetPasswordReturn',
  });

  factory Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$resetToken = json['resetToken'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp(
      message: (l$message as String),
      resetToken: (l$resetToken as String),
      success: (l$success as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final String resetToken;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$resetToken = resetToken;
    _resultData['resetToken'] = l$resetToken;
    final l$success = success;
    _resultData['success'] = l$success;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$resetToken = resetToken;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$message,
      l$resetToken,
      l$success,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$resetToken = resetToken;
    final lOther$resetToken = other.resetToken;
    if (l$resetToken != lOther$resetToken) {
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

extension UtilityExtension_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp
    on Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp {
  CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
          Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp>
      get copyWith =>
          CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
    TRes> {
  factory CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp(
    Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp instance,
    TRes Function(
            Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp)
        then,
  ) = _CopyWithImpl_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp;

  factory CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp;

  TRes call({
    String? message,
    String? resetToken,
    bool? success,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
        TRes>
    implements
        CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
            TRes> {
  _CopyWithImpl_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp(
    this._instance,
    this._then,
  );

  final Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp
      _instance;

  final TRes Function(
      Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? resetToken = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp(
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        resetToken: resetToken == _undefined || resetToken == null
            ? _instance.resetToken
            : (resetToken as String),
        success: success == _undefined || success == null
            ? _instance.success
            : (success as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
        TRes>
    implements
        CopyWith_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp<
            TRes> {
  _CopyWithStubImpl_Mutation_MobileVerifyResetPasswordOtp_mobileVerifyResetPasswordOtp(
      this._res);

  TRes _res;

  call({
    String? message,
    String? resetToken,
    bool? success,
    String? $__typename,
  }) =>
      _res;
}
