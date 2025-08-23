// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MobileResetPassword {
  factory Variables_Mutation_MobileResetPassword(
          {required Input_PasswordResetInput passwordResetInput}) =>
      Variables_Mutation_MobileResetPassword._({
        r'passwordResetInput': passwordResetInput,
      });

  Variables_Mutation_MobileResetPassword._(this._$data);

  factory Variables_Mutation_MobileResetPassword.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$passwordResetInput = data['passwordResetInput'];
    result$data['passwordResetInput'] = Input_PasswordResetInput.fromJson(
        (l$passwordResetInput as Map<String, dynamic>));
    return Variables_Mutation_MobileResetPassword._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_PasswordResetInput get passwordResetInput =>
      (_$data['passwordResetInput'] as Input_PasswordResetInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$passwordResetInput = passwordResetInput;
    result$data['passwordResetInput'] = l$passwordResetInput.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MobileResetPassword<
          Variables_Mutation_MobileResetPassword>
      get copyWith => CopyWith_Variables_Mutation_MobileResetPassword(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MobileResetPassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$passwordResetInput = passwordResetInput;
    final lOther$passwordResetInput = other.passwordResetInput;
    if (l$passwordResetInput != lOther$passwordResetInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$passwordResetInput = passwordResetInput;
    return Object.hashAll([l$passwordResetInput]);
  }
}

abstract class CopyWith_Variables_Mutation_MobileResetPassword<TRes> {
  factory CopyWith_Variables_Mutation_MobileResetPassword(
    Variables_Mutation_MobileResetPassword instance,
    TRes Function(Variables_Mutation_MobileResetPassword) then,
  ) = _CopyWithImpl_Variables_Mutation_MobileResetPassword;

  factory CopyWith_Variables_Mutation_MobileResetPassword.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MobileResetPassword;

  TRes call({Input_PasswordResetInput? passwordResetInput});
}

class _CopyWithImpl_Variables_Mutation_MobileResetPassword<TRes>
    implements CopyWith_Variables_Mutation_MobileResetPassword<TRes> {
  _CopyWithImpl_Variables_Mutation_MobileResetPassword(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MobileResetPassword _instance;

  final TRes Function(Variables_Mutation_MobileResetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? passwordResetInput = _undefined}) =>
      _then(Variables_Mutation_MobileResetPassword._({
        ..._instance._$data,
        if (passwordResetInput != _undefined && passwordResetInput != null)
          'passwordResetInput':
              (passwordResetInput as Input_PasswordResetInput),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MobileResetPassword<TRes>
    implements CopyWith_Variables_Mutation_MobileResetPassword<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MobileResetPassword(this._res);

  TRes _res;

  call({Input_PasswordResetInput? passwordResetInput}) => _res;
}

class Mutation_MobileResetPassword {
  Mutation_MobileResetPassword({
    required this.mobileResetPassword,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MobileResetPassword.fromJson(Map<String, dynamic> json) {
    final l$mobileResetPassword = json['mobileResetPassword'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileResetPassword(
      mobileResetPassword:
          Mutation_MobileResetPassword_mobileResetPassword.fromJson(
              (l$mobileResetPassword as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MobileResetPassword_mobileResetPassword mobileResetPassword;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileResetPassword = mobileResetPassword;
    _resultData['mobileResetPassword'] = l$mobileResetPassword.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileResetPassword = mobileResetPassword;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileResetPassword,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileResetPassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileResetPassword = mobileResetPassword;
    final lOther$mobileResetPassword = other.mobileResetPassword;
    if (l$mobileResetPassword != lOther$mobileResetPassword) {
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

extension UtilityExtension_Mutation_MobileResetPassword
    on Mutation_MobileResetPassword {
  CopyWith_Mutation_MobileResetPassword<Mutation_MobileResetPassword>
      get copyWith => CopyWith_Mutation_MobileResetPassword(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileResetPassword<TRes> {
  factory CopyWith_Mutation_MobileResetPassword(
    Mutation_MobileResetPassword instance,
    TRes Function(Mutation_MobileResetPassword) then,
  ) = _CopyWithImpl_Mutation_MobileResetPassword;

  factory CopyWith_Mutation_MobileResetPassword.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileResetPassword;

  TRes call({
    Mutation_MobileResetPassword_mobileResetPassword? mobileResetPassword,
    String? $__typename,
  });
  CopyWith_Mutation_MobileResetPassword_mobileResetPassword<TRes>
      get mobileResetPassword;
}

class _CopyWithImpl_Mutation_MobileResetPassword<TRes>
    implements CopyWith_Mutation_MobileResetPassword<TRes> {
  _CopyWithImpl_Mutation_MobileResetPassword(
    this._instance,
    this._then,
  );

  final Mutation_MobileResetPassword _instance;

  final TRes Function(Mutation_MobileResetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileResetPassword = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileResetPassword(
        mobileResetPassword:
            mobileResetPassword == _undefined || mobileResetPassword == null
                ? _instance.mobileResetPassword
                : (mobileResetPassword
                    as Mutation_MobileResetPassword_mobileResetPassword),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileResetPassword_mobileResetPassword<TRes>
      get mobileResetPassword {
    final local$mobileResetPassword = _instance.mobileResetPassword;
    return CopyWith_Mutation_MobileResetPassword_mobileResetPassword(
        local$mobileResetPassword, (e) => call(mobileResetPassword: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileResetPassword<TRes>
    implements CopyWith_Mutation_MobileResetPassword<TRes> {
  _CopyWithStubImpl_Mutation_MobileResetPassword(this._res);

  TRes _res;

  call({
    Mutation_MobileResetPassword_mobileResetPassword? mobileResetPassword,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileResetPassword_mobileResetPassword<TRes>
      get mobileResetPassword =>
          CopyWith_Mutation_MobileResetPassword_mobileResetPassword.stub(_res);
}

const documentNodeMutationMobileResetPassword = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MobileResetPassword'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'passwordResetInput')),
        type: NamedTypeNode(
          name: NameNode(value: 'PasswordResetInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mobileResetPassword'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'passwordResetInput'),
            value: VariableNode(name: NameNode(value: 'passwordResetInput')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'success'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'message'),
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
Mutation_MobileResetPassword _parserFn_Mutation_MobileResetPassword(
        Map<String, dynamic> data) =>
    Mutation_MobileResetPassword.fromJson(data);
typedef OnMutationCompleted_Mutation_MobileResetPassword = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation_MobileResetPassword?,
);

class Options_Mutation_MobileResetPassword
    extends graphql.MutationOptions<Mutation_MobileResetPassword> {
  Options_Mutation_MobileResetPassword({
    String? operationName,
    required Variables_Mutation_MobileResetPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileResetPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileResetPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileResetPassword>? update,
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
                        : _parserFn_Mutation_MobileResetPassword(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileResetPassword,
          parserFn: _parserFn_Mutation_MobileResetPassword,
        );

  final OnMutationCompleted_Mutation_MobileResetPassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MobileResetPassword
    extends graphql.WatchQueryOptions<Mutation_MobileResetPassword> {
  WatchOptions_Mutation_MobileResetPassword({
    String? operationName,
    required Variables_Mutation_MobileResetPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileResetPassword? typedOptimisticResult,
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
          document: documentNodeMutationMobileResetPassword,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MobileResetPassword,
        );
}

extension ClientExtension_Mutation_MobileResetPassword
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MobileResetPassword>>
      mutate_MobileResetPassword(
              Options_Mutation_MobileResetPassword options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MobileResetPassword>
      watchMutation_MobileResetPassword(
              WatchOptions_Mutation_MobileResetPassword options) =>
          this.watchMutation(options);
}

class Mutation_MobileResetPassword_HookResult {
  Mutation_MobileResetPassword_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MobileResetPassword runMutation;

  final graphql.QueryResult<Mutation_MobileResetPassword> result;
}

Mutation_MobileResetPassword_HookResult useMutation_MobileResetPassword(
    [WidgetOptions_Mutation_MobileResetPassword? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MobileResetPassword());
  return Mutation_MobileResetPassword_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MobileResetPassword>
    useWatchMutation_MobileResetPassword(
            WatchOptions_Mutation_MobileResetPassword options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MobileResetPassword
    extends graphql.MutationOptions<Mutation_MobileResetPassword> {
  WidgetOptions_Mutation_MobileResetPassword({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileResetPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileResetPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileResetPassword>? update,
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
                        : _parserFn_Mutation_MobileResetPassword(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileResetPassword,
          parserFn: _parserFn_Mutation_MobileResetPassword,
        );

  final OnMutationCompleted_Mutation_MobileResetPassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MobileResetPassword
    = graphql.MultiSourceResult<Mutation_MobileResetPassword> Function(
  Variables_Mutation_MobileResetPassword, {
  Object? optimisticResult,
  Mutation_MobileResetPassword? typedOptimisticResult,
});
typedef Builder_Mutation_MobileResetPassword = widgets.Widget Function(
  RunMutation_Mutation_MobileResetPassword,
  graphql.QueryResult<Mutation_MobileResetPassword>?,
);

class Mutation_MobileResetPassword_Widget
    extends graphql_flutter.Mutation<Mutation_MobileResetPassword> {
  Mutation_MobileResetPassword_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MobileResetPassword? options,
    required Builder_Mutation_MobileResetPassword builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MobileResetPassword(),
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

class Mutation_MobileResetPassword_mobileResetPassword {
  Mutation_MobileResetPassword_mobileResetPassword({
    required this.success,
    required this.message,
    this.$__typename = 'ReturnMessage',
  });

  factory Mutation_MobileResetPassword_mobileResetPassword.fromJson(
      Map<String, dynamic> json) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileResetPassword_mobileResetPassword(
      success: (l$success as bool),
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final bool success;

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$success = success;
    _resultData['success'] = l$success;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileResetPassword_mobileResetPassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension_Mutation_MobileResetPassword_mobileResetPassword
    on Mutation_MobileResetPassword_mobileResetPassword {
  CopyWith_Mutation_MobileResetPassword_mobileResetPassword<
          Mutation_MobileResetPassword_mobileResetPassword>
      get copyWith => CopyWith_Mutation_MobileResetPassword_mobileResetPassword(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileResetPassword_mobileResetPassword<TRes> {
  factory CopyWith_Mutation_MobileResetPassword_mobileResetPassword(
    Mutation_MobileResetPassword_mobileResetPassword instance,
    TRes Function(Mutation_MobileResetPassword_mobileResetPassword) then,
  ) = _CopyWithImpl_Mutation_MobileResetPassword_mobileResetPassword;

  factory CopyWith_Mutation_MobileResetPassword_mobileResetPassword.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MobileResetPassword_mobileResetPassword;

  TRes call({
    bool? success,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MobileResetPassword_mobileResetPassword<TRes>
    implements CopyWith_Mutation_MobileResetPassword_mobileResetPassword<TRes> {
  _CopyWithImpl_Mutation_MobileResetPassword_mobileResetPassword(
    this._instance,
    this._then,
  );

  final Mutation_MobileResetPassword_mobileResetPassword _instance;

  final TRes Function(Mutation_MobileResetPassword_mobileResetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileResetPassword_mobileResetPassword(
        success: success == _undefined || success == null
            ? _instance.success
            : (success as bool),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MobileResetPassword_mobileResetPassword<TRes>
    implements CopyWith_Mutation_MobileResetPassword_mobileResetPassword<TRes> {
  _CopyWithStubImpl_Mutation_MobileResetPassword_mobileResetPassword(this._res);

  TRes _res;

  call({
    bool? success,
    String? message,
    String? $__typename,
  }) =>
      _res;
}
