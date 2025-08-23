// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MobileSocialLogin {
  factory Variables_Mutation_MobileSocialLogin(
          {required Input_SocialLoginDto socialLoginDto}) =>
      Variables_Mutation_MobileSocialLogin._({
        r'socialLoginDto': socialLoginDto,
      });

  Variables_Mutation_MobileSocialLogin._(this._$data);

  factory Variables_Mutation_MobileSocialLogin.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$socialLoginDto = data['socialLoginDto'];
    result$data['socialLoginDto'] = Input_SocialLoginDto.fromJson(
        (l$socialLoginDto as Map<String, dynamic>));
    return Variables_Mutation_MobileSocialLogin._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_SocialLoginDto get socialLoginDto =>
      (_$data['socialLoginDto'] as Input_SocialLoginDto);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$socialLoginDto = socialLoginDto;
    result$data['socialLoginDto'] = l$socialLoginDto.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MobileSocialLogin<
          Variables_Mutation_MobileSocialLogin>
      get copyWith => CopyWith_Variables_Mutation_MobileSocialLogin(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MobileSocialLogin ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$socialLoginDto = socialLoginDto;
    final lOther$socialLoginDto = other.socialLoginDto;
    if (l$socialLoginDto != lOther$socialLoginDto) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$socialLoginDto = socialLoginDto;
    return Object.hashAll([l$socialLoginDto]);
  }
}

abstract class CopyWith_Variables_Mutation_MobileSocialLogin<TRes> {
  factory CopyWith_Variables_Mutation_MobileSocialLogin(
    Variables_Mutation_MobileSocialLogin instance,
    TRes Function(Variables_Mutation_MobileSocialLogin) then,
  ) = _CopyWithImpl_Variables_Mutation_MobileSocialLogin;

  factory CopyWith_Variables_Mutation_MobileSocialLogin.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MobileSocialLogin;

  TRes call({Input_SocialLoginDto? socialLoginDto});
}

class _CopyWithImpl_Variables_Mutation_MobileSocialLogin<TRes>
    implements CopyWith_Variables_Mutation_MobileSocialLogin<TRes> {
  _CopyWithImpl_Variables_Mutation_MobileSocialLogin(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MobileSocialLogin _instance;

  final TRes Function(Variables_Mutation_MobileSocialLogin) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? socialLoginDto = _undefined}) =>
      _then(Variables_Mutation_MobileSocialLogin._({
        ..._instance._$data,
        if (socialLoginDto != _undefined && socialLoginDto != null)
          'socialLoginDto': (socialLoginDto as Input_SocialLoginDto),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MobileSocialLogin<TRes>
    implements CopyWith_Variables_Mutation_MobileSocialLogin<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MobileSocialLogin(this._res);

  TRes _res;

  call({Input_SocialLoginDto? socialLoginDto}) => _res;
}

class Mutation_MobileSocialLogin {
  Mutation_MobileSocialLogin({
    required this.mobileSocialLogin,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MobileSocialLogin.fromJson(Map<String, dynamic> json) {
    final l$mobileSocialLogin = json['mobileSocialLogin'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileSocialLogin(
      mobileSocialLogin: Mutation_MobileSocialLogin_mobileSocialLogin.fromJson(
          (l$mobileSocialLogin as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MobileSocialLogin_mobileSocialLogin mobileSocialLogin;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileSocialLogin = mobileSocialLogin;
    _resultData['mobileSocialLogin'] = l$mobileSocialLogin.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileSocialLogin = mobileSocialLogin;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileSocialLogin,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileSocialLogin ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileSocialLogin = mobileSocialLogin;
    final lOther$mobileSocialLogin = other.mobileSocialLogin;
    if (l$mobileSocialLogin != lOther$mobileSocialLogin) {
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

extension UtilityExtension_Mutation_MobileSocialLogin
    on Mutation_MobileSocialLogin {
  CopyWith_Mutation_MobileSocialLogin<Mutation_MobileSocialLogin>
      get copyWith => CopyWith_Mutation_MobileSocialLogin(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileSocialLogin<TRes> {
  factory CopyWith_Mutation_MobileSocialLogin(
    Mutation_MobileSocialLogin instance,
    TRes Function(Mutation_MobileSocialLogin) then,
  ) = _CopyWithImpl_Mutation_MobileSocialLogin;

  factory CopyWith_Mutation_MobileSocialLogin.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileSocialLogin;

  TRes call({
    Mutation_MobileSocialLogin_mobileSocialLogin? mobileSocialLogin,
    String? $__typename,
  });
  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin<TRes>
      get mobileSocialLogin;
}

class _CopyWithImpl_Mutation_MobileSocialLogin<TRes>
    implements CopyWith_Mutation_MobileSocialLogin<TRes> {
  _CopyWithImpl_Mutation_MobileSocialLogin(
    this._instance,
    this._then,
  );

  final Mutation_MobileSocialLogin _instance;

  final TRes Function(Mutation_MobileSocialLogin) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileSocialLogin = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileSocialLogin(
        mobileSocialLogin:
            mobileSocialLogin == _undefined || mobileSocialLogin == null
                ? _instance.mobileSocialLogin
                : (mobileSocialLogin
                    as Mutation_MobileSocialLogin_mobileSocialLogin),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin<TRes>
      get mobileSocialLogin {
    final local$mobileSocialLogin = _instance.mobileSocialLogin;
    return CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin(
        local$mobileSocialLogin, (e) => call(mobileSocialLogin: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileSocialLogin<TRes>
    implements CopyWith_Mutation_MobileSocialLogin<TRes> {
  _CopyWithStubImpl_Mutation_MobileSocialLogin(this._res);

  TRes _res;

  call({
    Mutation_MobileSocialLogin_mobileSocialLogin? mobileSocialLogin,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin<TRes>
      get mobileSocialLogin =>
          CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin.stub(_res);
}

const documentNodeMutationMobileSocialLogin = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MobileSocialLogin'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'socialLoginDto')),
        type: NamedTypeNode(
          name: NameNode(value: 'SocialLoginDto'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mobileSocialLogin'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'socialLoginDto'),
            value: VariableNode(name: NameNode(value: 'socialLoginDto')),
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
            name: NameNode(value: 'user'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'email'),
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
            name: NameNode(value: 'langCode'),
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
Mutation_MobileSocialLogin _parserFn_Mutation_MobileSocialLogin(
        Map<String, dynamic> data) =>
    Mutation_MobileSocialLogin.fromJson(data);
typedef OnMutationCompleted_Mutation_MobileSocialLogin = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation_MobileSocialLogin?,
);

class Options_Mutation_MobileSocialLogin
    extends graphql.MutationOptions<Mutation_MobileSocialLogin> {
  Options_Mutation_MobileSocialLogin({
    String? operationName,
    required Variables_Mutation_MobileSocialLogin variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileSocialLogin? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileSocialLogin? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileSocialLogin>? update,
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
                        : _parserFn_Mutation_MobileSocialLogin(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileSocialLogin,
          parserFn: _parserFn_Mutation_MobileSocialLogin,
        );

  final OnMutationCompleted_Mutation_MobileSocialLogin? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MobileSocialLogin
    extends graphql.WatchQueryOptions<Mutation_MobileSocialLogin> {
  WatchOptions_Mutation_MobileSocialLogin({
    String? operationName,
    required Variables_Mutation_MobileSocialLogin variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileSocialLogin? typedOptimisticResult,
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
          document: documentNodeMutationMobileSocialLogin,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MobileSocialLogin,
        );
}

extension ClientExtension_Mutation_MobileSocialLogin on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MobileSocialLogin>>
      mutate_MobileSocialLogin(
              Options_Mutation_MobileSocialLogin options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_MobileSocialLogin>
      watchMutation_MobileSocialLogin(
              WatchOptions_Mutation_MobileSocialLogin options) =>
          this.watchMutation(options);
}

class Mutation_MobileSocialLogin_HookResult {
  Mutation_MobileSocialLogin_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MobileSocialLogin runMutation;

  final graphql.QueryResult<Mutation_MobileSocialLogin> result;
}

Mutation_MobileSocialLogin_HookResult useMutation_MobileSocialLogin(
    [WidgetOptions_Mutation_MobileSocialLogin? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MobileSocialLogin());
  return Mutation_MobileSocialLogin_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MobileSocialLogin>
    useWatchMutation_MobileSocialLogin(
            WatchOptions_Mutation_MobileSocialLogin options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MobileSocialLogin
    extends graphql.MutationOptions<Mutation_MobileSocialLogin> {
  WidgetOptions_Mutation_MobileSocialLogin({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileSocialLogin? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileSocialLogin? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileSocialLogin>? update,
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
                        : _parserFn_Mutation_MobileSocialLogin(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileSocialLogin,
          parserFn: _parserFn_Mutation_MobileSocialLogin,
        );

  final OnMutationCompleted_Mutation_MobileSocialLogin? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MobileSocialLogin
    = graphql.MultiSourceResult<Mutation_MobileSocialLogin> Function(
  Variables_Mutation_MobileSocialLogin, {
  Object? optimisticResult,
  Mutation_MobileSocialLogin? typedOptimisticResult,
});
typedef Builder_Mutation_MobileSocialLogin = widgets.Widget Function(
  RunMutation_Mutation_MobileSocialLogin,
  graphql.QueryResult<Mutation_MobileSocialLogin>?,
);

class Mutation_MobileSocialLogin_Widget
    extends graphql_flutter.Mutation<Mutation_MobileSocialLogin> {
  Mutation_MobileSocialLogin_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MobileSocialLogin? options,
    required Builder_Mutation_MobileSocialLogin builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MobileSocialLogin(),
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

class Mutation_MobileSocialLogin_mobileSocialLogin {
  Mutation_MobileSocialLogin_mobileSocialLogin({
    this.accessToken,
    this.message,
    this.user,
    this.langCode,
    this.$__typename = 'LoginReturn',
  });

  factory Mutation_MobileSocialLogin_mobileSocialLogin.fromJson(
      Map<String, dynamic> json) {
    final l$accessToken = json['accessToken'];
    final l$message = json['message'];
    final l$user = json['user'];
    final l$langCode = json['langCode'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileSocialLogin_mobileSocialLogin(
      accessToken: (l$accessToken as String?),
      message: (l$message as String?),
      user: l$user == null
          ? null
          : Mutation_MobileSocialLogin_mobileSocialLogin_user.fromJson(
              (l$user as Map<String, dynamic>)),
      langCode: (l$langCode as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? accessToken;

  final String? message;

  final Mutation_MobileSocialLogin_mobileSocialLogin_user? user;

  final String? langCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$accessToken = accessToken;
    _resultData['accessToken'] = l$accessToken;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$user = user;
    _resultData['user'] = l$user?.toJson();
    final l$langCode = langCode;
    _resultData['langCode'] = l$langCode;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$accessToken = accessToken;
    final l$message = message;
    final l$user = user;
    final l$langCode = langCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$accessToken,
      l$message,
      l$user,
      l$langCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileSocialLogin_mobileSocialLogin ||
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
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
      return false;
    }
    final l$langCode = langCode;
    final lOther$langCode = other.langCode;
    if (l$langCode != lOther$langCode) {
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

extension UtilityExtension_Mutation_MobileSocialLogin_mobileSocialLogin
    on Mutation_MobileSocialLogin_mobileSocialLogin {
  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin<
          Mutation_MobileSocialLogin_mobileSocialLogin>
      get copyWith => CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin<TRes> {
  factory CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin(
    Mutation_MobileSocialLogin_mobileSocialLogin instance,
    TRes Function(Mutation_MobileSocialLogin_mobileSocialLogin) then,
  ) = _CopyWithImpl_Mutation_MobileSocialLogin_mobileSocialLogin;

  factory CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileSocialLogin_mobileSocialLogin;

  TRes call({
    String? accessToken,
    String? message,
    Mutation_MobileSocialLogin_mobileSocialLogin_user? user,
    String? langCode,
    String? $__typename,
  });
  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user<TRes> get user;
}

class _CopyWithImpl_Mutation_MobileSocialLogin_mobileSocialLogin<TRes>
    implements CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin<TRes> {
  _CopyWithImpl_Mutation_MobileSocialLogin_mobileSocialLogin(
    this._instance,
    this._then,
  );

  final Mutation_MobileSocialLogin_mobileSocialLogin _instance;

  final TRes Function(Mutation_MobileSocialLogin_mobileSocialLogin) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? accessToken = _undefined,
    Object? message = _undefined,
    Object? user = _undefined,
    Object? langCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileSocialLogin_mobileSocialLogin(
        accessToken: accessToken == _undefined
            ? _instance.accessToken
            : (accessToken as String?),
        message:
            message == _undefined ? _instance.message : (message as String?),
        user: user == _undefined
            ? _instance.user
            : (user as Mutation_MobileSocialLogin_mobileSocialLogin_user?),
        langCode:
            langCode == _undefined ? _instance.langCode : (langCode as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user.stub(
            _then(_instance))
        : CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user(
            local$user, (e) => call(user: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileSocialLogin_mobileSocialLogin<TRes>
    implements CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin<TRes> {
  _CopyWithStubImpl_Mutation_MobileSocialLogin_mobileSocialLogin(this._res);

  TRes _res;

  call({
    String? accessToken,
    String? message,
    Mutation_MobileSocialLogin_mobileSocialLogin_user? user,
    String? langCode,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user<TRes> get user =>
      CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user.stub(_res);
}

class Mutation_MobileSocialLogin_mobileSocialLogin_user {
  Mutation_MobileSocialLogin_mobileSocialLogin_user({
    this.email,
    this.id,
    this.$__typename = 'UserData',
  });

  factory Mutation_MobileSocialLogin_mobileSocialLogin_user.fromJson(
      Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileSocialLogin_mobileSocialLogin_user(
      email: (l$email as String?),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? email;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$email = email;
    _resultData['email'] = l$email;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileSocialLogin_mobileSocialLogin_user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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

extension UtilityExtension_Mutation_MobileSocialLogin_mobileSocialLogin_user
    on Mutation_MobileSocialLogin_mobileSocialLogin_user {
  CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user<
          Mutation_MobileSocialLogin_mobileSocialLogin_user>
      get copyWith =>
          CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user<
    TRes> {
  factory CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user(
    Mutation_MobileSocialLogin_mobileSocialLogin_user instance,
    TRes Function(Mutation_MobileSocialLogin_mobileSocialLogin_user) then,
  ) = _CopyWithImpl_Mutation_MobileSocialLogin_mobileSocialLogin_user;

  factory CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user.stub(
          TRes res) =
      _CopyWithStubImpl_Mutation_MobileSocialLogin_mobileSocialLogin_user;

  TRes call({
    String? email,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MobileSocialLogin_mobileSocialLogin_user<TRes>
    implements
        CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user<TRes> {
  _CopyWithImpl_Mutation_MobileSocialLogin_mobileSocialLogin_user(
    this._instance,
    this._then,
  );

  final Mutation_MobileSocialLogin_mobileSocialLogin_user _instance;

  final TRes Function(Mutation_MobileSocialLogin_mobileSocialLogin_user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileSocialLogin_mobileSocialLogin_user(
        email: email == _undefined ? _instance.email : (email as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MobileSocialLogin_mobileSocialLogin_user<TRes>
    implements
        CopyWith_Mutation_MobileSocialLogin_mobileSocialLogin_user<TRes> {
  _CopyWithStubImpl_Mutation_MobileSocialLogin_mobileSocialLogin_user(
      this._res);

  TRes _res;

  call({
    String? email,
    String? id,
    String? $__typename,
  }) =>
      _res;
}
