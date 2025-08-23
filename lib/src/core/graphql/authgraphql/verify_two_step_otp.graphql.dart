// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_VerifyTwoStepOtp {
  factory Variables_Mutation_VerifyTwoStepOtp(
          {required Input_VerifyTwoStepDto verifyOtpInput}) =>
      Variables_Mutation_VerifyTwoStepOtp._({
        r'verifyOtpInput': verifyOtpInput,
      });

  Variables_Mutation_VerifyTwoStepOtp._(this._$data);

  factory Variables_Mutation_VerifyTwoStepOtp.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$verifyOtpInput = data['verifyOtpInput'];
    result$data['verifyOtpInput'] = Input_VerifyTwoStepDto.fromJson(
        (l$verifyOtpInput as Map<String, dynamic>));
    return Variables_Mutation_VerifyTwoStepOtp._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_VerifyTwoStepDto get verifyOtpInput =>
      (_$data['verifyOtpInput'] as Input_VerifyTwoStepDto);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$verifyOtpInput = verifyOtpInput;
    result$data['verifyOtpInput'] = l$verifyOtpInput.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_VerifyTwoStepOtp<
          Variables_Mutation_VerifyTwoStepOtp>
      get copyWith => CopyWith_Variables_Mutation_VerifyTwoStepOtp(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_VerifyTwoStepOtp ||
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

abstract class CopyWith_Variables_Mutation_VerifyTwoStepOtp<TRes> {
  factory CopyWith_Variables_Mutation_VerifyTwoStepOtp(
    Variables_Mutation_VerifyTwoStepOtp instance,
    TRes Function(Variables_Mutation_VerifyTwoStepOtp) then,
  ) = _CopyWithImpl_Variables_Mutation_VerifyTwoStepOtp;

  factory CopyWith_Variables_Mutation_VerifyTwoStepOtp.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_VerifyTwoStepOtp;

  TRes call({Input_VerifyTwoStepDto? verifyOtpInput});
}

class _CopyWithImpl_Variables_Mutation_VerifyTwoStepOtp<TRes>
    implements CopyWith_Variables_Mutation_VerifyTwoStepOtp<TRes> {
  _CopyWithImpl_Variables_Mutation_VerifyTwoStepOtp(
    this._instance,
    this._then,
  );

  final Variables_Mutation_VerifyTwoStepOtp _instance;

  final TRes Function(Variables_Mutation_VerifyTwoStepOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? verifyOtpInput = _undefined}) =>
      _then(Variables_Mutation_VerifyTwoStepOtp._({
        ..._instance._$data,
        if (verifyOtpInput != _undefined && verifyOtpInput != null)
          'verifyOtpInput': (verifyOtpInput as Input_VerifyTwoStepDto),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_VerifyTwoStepOtp<TRes>
    implements CopyWith_Variables_Mutation_VerifyTwoStepOtp<TRes> {
  _CopyWithStubImpl_Variables_Mutation_VerifyTwoStepOtp(this._res);

  TRes _res;

  call({Input_VerifyTwoStepDto? verifyOtpInput}) => _res;
}

class Mutation_VerifyTwoStepOtp {
  Mutation_VerifyTwoStepOtp({
    required this.verifyTwoStepOtp,
    this.$__typename = 'Mutation',
  });

  factory Mutation_VerifyTwoStepOtp.fromJson(Map<String, dynamic> json) {
    final l$verifyTwoStepOtp = json['verifyTwoStepOtp'];
    final l$$__typename = json['__typename'];
    return Mutation_VerifyTwoStepOtp(
      verifyTwoStepOtp: Mutation_VerifyTwoStepOtp_verifyTwoStepOtp.fromJson(
          (l$verifyTwoStepOtp as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_VerifyTwoStepOtp_verifyTwoStepOtp verifyTwoStepOtp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$verifyTwoStepOtp = verifyTwoStepOtp;
    _resultData['verifyTwoStepOtp'] = l$verifyTwoStepOtp.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$verifyTwoStepOtp = verifyTwoStepOtp;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$verifyTwoStepOtp,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_VerifyTwoStepOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$verifyTwoStepOtp = verifyTwoStepOtp;
    final lOther$verifyTwoStepOtp = other.verifyTwoStepOtp;
    if (l$verifyTwoStepOtp != lOther$verifyTwoStepOtp) {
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

extension UtilityExtension_Mutation_VerifyTwoStepOtp
    on Mutation_VerifyTwoStepOtp {
  CopyWith_Mutation_VerifyTwoStepOtp<Mutation_VerifyTwoStepOtp> get copyWith =>
      CopyWith_Mutation_VerifyTwoStepOtp(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_VerifyTwoStepOtp<TRes> {
  factory CopyWith_Mutation_VerifyTwoStepOtp(
    Mutation_VerifyTwoStepOtp instance,
    TRes Function(Mutation_VerifyTwoStepOtp) then,
  ) = _CopyWithImpl_Mutation_VerifyTwoStepOtp;

  factory CopyWith_Mutation_VerifyTwoStepOtp.stub(TRes res) =
      _CopyWithStubImpl_Mutation_VerifyTwoStepOtp;

  TRes call({
    Mutation_VerifyTwoStepOtp_verifyTwoStepOtp? verifyTwoStepOtp,
    String? $__typename,
  });
  CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes>
      get verifyTwoStepOtp;
}

class _CopyWithImpl_Mutation_VerifyTwoStepOtp<TRes>
    implements CopyWith_Mutation_VerifyTwoStepOtp<TRes> {
  _CopyWithImpl_Mutation_VerifyTwoStepOtp(
    this._instance,
    this._then,
  );

  final Mutation_VerifyTwoStepOtp _instance;

  final TRes Function(Mutation_VerifyTwoStepOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? verifyTwoStepOtp = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_VerifyTwoStepOtp(
        verifyTwoStepOtp: verifyTwoStepOtp == _undefined ||
                verifyTwoStepOtp == null
            ? _instance.verifyTwoStepOtp
            : (verifyTwoStepOtp as Mutation_VerifyTwoStepOtp_verifyTwoStepOtp),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes>
      get verifyTwoStepOtp {
    final local$verifyTwoStepOtp = _instance.verifyTwoStepOtp;
    return CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp(
        local$verifyTwoStepOtp, (e) => call(verifyTwoStepOtp: e));
  }
}

class _CopyWithStubImpl_Mutation_VerifyTwoStepOtp<TRes>
    implements CopyWith_Mutation_VerifyTwoStepOtp<TRes> {
  _CopyWithStubImpl_Mutation_VerifyTwoStepOtp(this._res);

  TRes _res;

  call({
    Mutation_VerifyTwoStepOtp_verifyTwoStepOtp? verifyTwoStepOtp,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes>
      get verifyTwoStepOtp =>
          CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp.stub(_res);
}

const documentNodeMutationVerifyTwoStepOtp = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'VerifyTwoStepOtp'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'verifyOtpInput')),
        type: NamedTypeNode(
          name: NameNode(value: 'VerifyTwoStepDto'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'verifyTwoStepOtp'),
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
            name: NameNode(value: 'accessToken'),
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
            name: NameNode(value: 'email'),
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
Mutation_VerifyTwoStepOtp _parserFn_Mutation_VerifyTwoStepOtp(
        Map<String, dynamic> data) =>
    Mutation_VerifyTwoStepOtp.fromJson(data);
typedef OnMutationCompleted_Mutation_VerifyTwoStepOtp = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_VerifyTwoStepOtp?,
);

class Options_Mutation_VerifyTwoStepOtp
    extends graphql.MutationOptions<Mutation_VerifyTwoStepOtp> {
  Options_Mutation_VerifyTwoStepOtp({
    String? operationName,
    required Variables_Mutation_VerifyTwoStepOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_VerifyTwoStepOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_VerifyTwoStepOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation_VerifyTwoStepOtp>? update,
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
                        : _parserFn_Mutation_VerifyTwoStepOtp(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationVerifyTwoStepOtp,
          parserFn: _parserFn_Mutation_VerifyTwoStepOtp,
        );

  final OnMutationCompleted_Mutation_VerifyTwoStepOtp? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_VerifyTwoStepOtp
    extends graphql.WatchQueryOptions<Mutation_VerifyTwoStepOtp> {
  WatchOptions_Mutation_VerifyTwoStepOtp({
    String? operationName,
    required Variables_Mutation_VerifyTwoStepOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_VerifyTwoStepOtp? typedOptimisticResult,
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
          document: documentNodeMutationVerifyTwoStepOtp,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_VerifyTwoStepOtp,
        );
}

extension ClientExtension_Mutation_VerifyTwoStepOtp on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_VerifyTwoStepOtp>>
      mutate_VerifyTwoStepOtp(
              Options_Mutation_VerifyTwoStepOtp options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_VerifyTwoStepOtp>
      watchMutation_VerifyTwoStepOtp(
              WatchOptions_Mutation_VerifyTwoStepOtp options) =>
          this.watchMutation(options);
}

class Mutation_VerifyTwoStepOtp_HookResult {
  Mutation_VerifyTwoStepOtp_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_VerifyTwoStepOtp runMutation;

  final graphql.QueryResult<Mutation_VerifyTwoStepOtp> result;
}

Mutation_VerifyTwoStepOtp_HookResult useMutation_VerifyTwoStepOtp(
    [WidgetOptions_Mutation_VerifyTwoStepOtp? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_VerifyTwoStepOtp());
  return Mutation_VerifyTwoStepOtp_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_VerifyTwoStepOtp>
    useWatchMutation_VerifyTwoStepOtp(
            WatchOptions_Mutation_VerifyTwoStepOtp options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_VerifyTwoStepOtp
    extends graphql.MutationOptions<Mutation_VerifyTwoStepOtp> {
  WidgetOptions_Mutation_VerifyTwoStepOtp({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_VerifyTwoStepOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_VerifyTwoStepOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation_VerifyTwoStepOtp>? update,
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
                        : _parserFn_Mutation_VerifyTwoStepOtp(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationVerifyTwoStepOtp,
          parserFn: _parserFn_Mutation_VerifyTwoStepOtp,
        );

  final OnMutationCompleted_Mutation_VerifyTwoStepOtp? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_VerifyTwoStepOtp
    = graphql.MultiSourceResult<Mutation_VerifyTwoStepOtp> Function(
  Variables_Mutation_VerifyTwoStepOtp, {
  Object? optimisticResult,
  Mutation_VerifyTwoStepOtp? typedOptimisticResult,
});
typedef Builder_Mutation_VerifyTwoStepOtp = widgets.Widget Function(
  RunMutation_Mutation_VerifyTwoStepOtp,
  graphql.QueryResult<Mutation_VerifyTwoStepOtp>?,
);

class Mutation_VerifyTwoStepOtp_Widget
    extends graphql_flutter.Mutation<Mutation_VerifyTwoStepOtp> {
  Mutation_VerifyTwoStepOtp_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_VerifyTwoStepOtp? options,
    required Builder_Mutation_VerifyTwoStepOtp builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_VerifyTwoStepOtp(),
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

class Mutation_VerifyTwoStepOtp_verifyTwoStepOtp {
  Mutation_VerifyTwoStepOtp_verifyTwoStepOtp({
    this.accessToken,
    this.message,
    this.email,
    this.$__typename = 'LoginReturn',
  });

  factory Mutation_VerifyTwoStepOtp_verifyTwoStepOtp.fromJson(
      Map<String, dynamic> json) {
    final l$accessToken = json['accessToken'];
    final l$message = json['message'];
    final l$email = json['email'];
    final l$$__typename = json['__typename'];
    return Mutation_VerifyTwoStepOtp_verifyTwoStepOtp(
      accessToken: (l$accessToken as String?),
      message: (l$message as String?),
      email: (l$email as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? accessToken;

  final String? message;

  final String? email;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$accessToken = accessToken;
    _resultData['accessToken'] = l$accessToken;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$accessToken = accessToken;
    final l$message = message;
    final l$email = email;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$accessToken,
      l$message,
      l$email,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_VerifyTwoStepOtp_verifyTwoStepOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$accessToken = accessToken;
    final lOther$accessToken = other.accessToken;
    if (l$accessToken != lOther$accessToken) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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

extension UtilityExtension_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp
    on Mutation_VerifyTwoStepOtp_verifyTwoStepOtp {
  CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<
          Mutation_VerifyTwoStepOtp_verifyTwoStepOtp>
      get copyWith => CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes> {
  factory CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp(
    Mutation_VerifyTwoStepOtp_verifyTwoStepOtp instance,
    TRes Function(Mutation_VerifyTwoStepOtp_verifyTwoStepOtp) then,
  ) = _CopyWithImpl_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp;

  factory CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp.stub(TRes res) =
      _CopyWithStubImpl_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp;

  TRes call({
    String? accessToken,
    String? message,
    String? email,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes>
    implements CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes> {
  _CopyWithImpl_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp(
    this._instance,
    this._then,
  );

  final Mutation_VerifyTwoStepOtp_verifyTwoStepOtp _instance;

  final TRes Function(Mutation_VerifyTwoStepOtp_verifyTwoStepOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? accessToken = _undefined,
    Object? message = _undefined,
    Object? email = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_VerifyTwoStepOtp_verifyTwoStepOtp(
        accessToken: accessToken == _undefined
            ? _instance.accessToken
            : (accessToken as String?),
        message:
            message == _undefined ? _instance.message : (message as String?),
        email: email == _undefined ? _instance.email : (email as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes>
    implements CopyWith_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp<TRes> {
  _CopyWithStubImpl_Mutation_VerifyTwoStepOtp_verifyTwoStepOtp(this._res);

  TRes _res;

  call({
    String? accessToken,
    String? message,
    String? email,
    String? $__typename,
  }) =>
      _res;
}
