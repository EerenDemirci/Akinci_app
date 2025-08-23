// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MobileSendOtpForResetPassword {
  factory Variables_Mutation_MobileSendOtpForResetPassword(
          {required Input_OtpSendInput otpSendInput}) =>
      Variables_Mutation_MobileSendOtpForResetPassword._({
        r'otpSendInput': otpSendInput,
      });

  Variables_Mutation_MobileSendOtpForResetPassword._(this._$data);

  factory Variables_Mutation_MobileSendOtpForResetPassword.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$otpSendInput = data['otpSendInput'];
    result$data['otpSendInput'] =
        Input_OtpSendInput.fromJson((l$otpSendInput as Map<String, dynamic>));
    return Variables_Mutation_MobileSendOtpForResetPassword._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_OtpSendInput get otpSendInput =>
      (_$data['otpSendInput'] as Input_OtpSendInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$otpSendInput = otpSendInput;
    result$data['otpSendInput'] = l$otpSendInput.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MobileSendOtpForResetPassword<
          Variables_Mutation_MobileSendOtpForResetPassword>
      get copyWith => CopyWith_Variables_Mutation_MobileSendOtpForResetPassword(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MobileSendOtpForResetPassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$otpSendInput = otpSendInput;
    final lOther$otpSendInput = other.otpSendInput;
    if (l$otpSendInput != lOther$otpSendInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$otpSendInput = otpSendInput;
    return Object.hashAll([l$otpSendInput]);
  }
}

abstract class CopyWith_Variables_Mutation_MobileSendOtpForResetPassword<TRes> {
  factory CopyWith_Variables_Mutation_MobileSendOtpForResetPassword(
    Variables_Mutation_MobileSendOtpForResetPassword instance,
    TRes Function(Variables_Mutation_MobileSendOtpForResetPassword) then,
  ) = _CopyWithImpl_Variables_Mutation_MobileSendOtpForResetPassword;

  factory CopyWith_Variables_Mutation_MobileSendOtpForResetPassword.stub(
          TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MobileSendOtpForResetPassword;

  TRes call({Input_OtpSendInput? otpSendInput});
}

class _CopyWithImpl_Variables_Mutation_MobileSendOtpForResetPassword<TRes>
    implements CopyWith_Variables_Mutation_MobileSendOtpForResetPassword<TRes> {
  _CopyWithImpl_Variables_Mutation_MobileSendOtpForResetPassword(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MobileSendOtpForResetPassword _instance;

  final TRes Function(Variables_Mutation_MobileSendOtpForResetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? otpSendInput = _undefined}) =>
      _then(Variables_Mutation_MobileSendOtpForResetPassword._({
        ..._instance._$data,
        if (otpSendInput != _undefined && otpSendInput != null)
          'otpSendInput': (otpSendInput as Input_OtpSendInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MobileSendOtpForResetPassword<TRes>
    implements CopyWith_Variables_Mutation_MobileSendOtpForResetPassword<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MobileSendOtpForResetPassword(this._res);

  TRes _res;

  call({Input_OtpSendInput? otpSendInput}) => _res;
}

class Mutation_MobileSendOtpForResetPassword {
  Mutation_MobileSendOtpForResetPassword({
    required this.mobileSendOtpForResetPassword,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MobileSendOtpForResetPassword.fromJson(
      Map<String, dynamic> json) {
    final l$mobileSendOtpForResetPassword =
        json['mobileSendOtpForResetPassword'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileSendOtpForResetPassword(
      mobileSendOtpForResetPassword:
          Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword
              .fromJson(
                  (l$mobileSendOtpForResetPassword as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword
      mobileSendOtpForResetPassword;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileSendOtpForResetPassword = mobileSendOtpForResetPassword;
    _resultData['mobileSendOtpForResetPassword'] =
        l$mobileSendOtpForResetPassword.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileSendOtpForResetPassword = mobileSendOtpForResetPassword;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileSendOtpForResetPassword,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileSendOtpForResetPassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileSendOtpForResetPassword = mobileSendOtpForResetPassword;
    final lOther$mobileSendOtpForResetPassword =
        other.mobileSendOtpForResetPassword;
    if (l$mobileSendOtpForResetPassword !=
        lOther$mobileSendOtpForResetPassword) {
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

extension UtilityExtension_Mutation_MobileSendOtpForResetPassword
    on Mutation_MobileSendOtpForResetPassword {
  CopyWith_Mutation_MobileSendOtpForResetPassword<
          Mutation_MobileSendOtpForResetPassword>
      get copyWith => CopyWith_Mutation_MobileSendOtpForResetPassword(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileSendOtpForResetPassword<TRes> {
  factory CopyWith_Mutation_MobileSendOtpForResetPassword(
    Mutation_MobileSendOtpForResetPassword instance,
    TRes Function(Mutation_MobileSendOtpForResetPassword) then,
  ) = _CopyWithImpl_Mutation_MobileSendOtpForResetPassword;

  factory CopyWith_Mutation_MobileSendOtpForResetPassword.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileSendOtpForResetPassword;

  TRes call({
    Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword?
        mobileSendOtpForResetPassword,
    String? $__typename,
  });
  CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
      TRes> get mobileSendOtpForResetPassword;
}

class _CopyWithImpl_Mutation_MobileSendOtpForResetPassword<TRes>
    implements CopyWith_Mutation_MobileSendOtpForResetPassword<TRes> {
  _CopyWithImpl_Mutation_MobileSendOtpForResetPassword(
    this._instance,
    this._then,
  );

  final Mutation_MobileSendOtpForResetPassword _instance;

  final TRes Function(Mutation_MobileSendOtpForResetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileSendOtpForResetPassword = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileSendOtpForResetPassword(
        mobileSendOtpForResetPassword: mobileSendOtpForResetPassword ==
                    _undefined ||
                mobileSendOtpForResetPassword == null
            ? _instance.mobileSendOtpForResetPassword
            : (mobileSendOtpForResetPassword
                as Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
      TRes> get mobileSendOtpForResetPassword {
    final local$mobileSendOtpForResetPassword =
        _instance.mobileSendOtpForResetPassword;
    return CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword(
        local$mobileSendOtpForResetPassword,
        (e) => call(mobileSendOtpForResetPassword: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileSendOtpForResetPassword<TRes>
    implements CopyWith_Mutation_MobileSendOtpForResetPassword<TRes> {
  _CopyWithStubImpl_Mutation_MobileSendOtpForResetPassword(this._res);

  TRes _res;

  call({
    Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword?
        mobileSendOtpForResetPassword,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
          TRes>
      get mobileSendOtpForResetPassword =>
          CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword
              .stub(_res);
}

const documentNodeMutationMobileSendOtpForResetPassword =
    DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MobileSendOtpForResetPassword'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'otpSendInput')),
        type: NamedTypeNode(
          name: NameNode(value: 'OtpSendInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mobileSendOtpForResetPassword'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'otpSendInput'),
            value: VariableNode(name: NameNode(value: 'otpSendInput')),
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
Mutation_MobileSendOtpForResetPassword
    _parserFn_Mutation_MobileSendOtpForResetPassword(
            Map<String, dynamic> data) =>
        Mutation_MobileSendOtpForResetPassword.fromJson(data);
typedef OnMutationCompleted_Mutation_MobileSendOtpForResetPassword
    = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MobileSendOtpForResetPassword?,
);

class Options_Mutation_MobileSendOtpForResetPassword
    extends graphql.MutationOptions<Mutation_MobileSendOtpForResetPassword> {
  Options_Mutation_MobileSendOtpForResetPassword({
    String? operationName,
    required Variables_Mutation_MobileSendOtpForResetPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileSendOtpForResetPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileSendOtpForResetPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileSendOtpForResetPassword>? update,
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
                        : _parserFn_Mutation_MobileSendOtpForResetPassword(
                            data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileSendOtpForResetPassword,
          parserFn: _parserFn_Mutation_MobileSendOtpForResetPassword,
        );

  final OnMutationCompleted_Mutation_MobileSendOtpForResetPassword?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MobileSendOtpForResetPassword
    extends graphql.WatchQueryOptions<Mutation_MobileSendOtpForResetPassword> {
  WatchOptions_Mutation_MobileSendOtpForResetPassword({
    String? operationName,
    required Variables_Mutation_MobileSendOtpForResetPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileSendOtpForResetPassword? typedOptimisticResult,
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
          document: documentNodeMutationMobileSendOtpForResetPassword,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MobileSendOtpForResetPassword,
        );
}

extension ClientExtension_Mutation_MobileSendOtpForResetPassword
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MobileSendOtpForResetPassword>>
      mutate_MobileSendOtpForResetPassword(
              Options_Mutation_MobileSendOtpForResetPassword options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MobileSendOtpForResetPassword>
      watchMutation_MobileSendOtpForResetPassword(
              WatchOptions_Mutation_MobileSendOtpForResetPassword options) =>
          this.watchMutation(options);
}

class Mutation_MobileSendOtpForResetPassword_HookResult {
  Mutation_MobileSendOtpForResetPassword_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MobileSendOtpForResetPassword runMutation;

  final graphql.QueryResult<Mutation_MobileSendOtpForResetPassword> result;
}

Mutation_MobileSendOtpForResetPassword_HookResult
    useMutation_MobileSendOtpForResetPassword(
        [WidgetOptions_Mutation_MobileSendOtpForResetPassword? options]) {
  final result = graphql_flutter.useMutation(
      options ?? WidgetOptions_Mutation_MobileSendOtpForResetPassword());
  return Mutation_MobileSendOtpForResetPassword_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MobileSendOtpForResetPassword>
    useWatchMutation_MobileSendOtpForResetPassword(
            WatchOptions_Mutation_MobileSendOtpForResetPassword options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MobileSendOtpForResetPassword
    extends graphql.MutationOptions<Mutation_MobileSendOtpForResetPassword> {
  WidgetOptions_Mutation_MobileSendOtpForResetPassword({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileSendOtpForResetPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileSendOtpForResetPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileSendOtpForResetPassword>? update,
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
                        : _parserFn_Mutation_MobileSendOtpForResetPassword(
                            data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileSendOtpForResetPassword,
          parserFn: _parserFn_Mutation_MobileSendOtpForResetPassword,
        );

  final OnMutationCompleted_Mutation_MobileSendOtpForResetPassword?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MobileSendOtpForResetPassword
    = graphql.MultiSourceResult<Mutation_MobileSendOtpForResetPassword>
        Function(
  Variables_Mutation_MobileSendOtpForResetPassword, {
  Object? optimisticResult,
  Mutation_MobileSendOtpForResetPassword? typedOptimisticResult,
});
typedef Builder_Mutation_MobileSendOtpForResetPassword = widgets.Widget
    Function(
  RunMutation_Mutation_MobileSendOtpForResetPassword,
  graphql.QueryResult<Mutation_MobileSendOtpForResetPassword>?,
);

class Mutation_MobileSendOtpForResetPassword_Widget
    extends graphql_flutter.Mutation<Mutation_MobileSendOtpForResetPassword> {
  Mutation_MobileSendOtpForResetPassword_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MobileSendOtpForResetPassword? options,
    required Builder_Mutation_MobileSendOtpForResetPassword builder,
  }) : super(
          key: key,
          options:
              options ?? WidgetOptions_Mutation_MobileSendOtpForResetPassword(),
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

class Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword {
  Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword({
    required this.message,
    required this.success,
    this.$__typename = 'ReturnMessage',
  });

  factory Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword(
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
    if (other
            is! Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword ||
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

extension UtilityExtension_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword
    on Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword {
  CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
          Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword>
      get copyWith =>
          CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
    TRes> {
  factory CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword(
    Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword
        instance,
    TRes Function(
            Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword)
        then,
  ) = _CopyWithImpl_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword;

  factory CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword;

  TRes call({
    String? message,
    bool? success,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
        TRes>
    implements
        CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
            TRes> {
  _CopyWithImpl_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword(
    this._instance,
    this._then,
  );

  final Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword
      _instance;

  final TRes Function(
          Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword(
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

class _CopyWithStubImpl_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
        TRes>
    implements
        CopyWith_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword<
            TRes> {
  _CopyWithStubImpl_Mutation_MobileSendOtpForResetPassword_mobileSendOtpForResetPassword(
      this._res);

  TRes _res;

  call({
    String? message,
    bool? success,
    String? $__typename,
  }) =>
      _res;
}
