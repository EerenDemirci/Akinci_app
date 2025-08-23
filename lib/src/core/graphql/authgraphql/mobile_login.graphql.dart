// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MobileLogin {
  factory Variables_Mutation_MobileLogin(
          {required Input_MobileLoginDto loginDto}) =>
      Variables_Mutation_MobileLogin._({
        r'loginDto': loginDto,
      });

  Variables_Mutation_MobileLogin._(this._$data);

  factory Variables_Mutation_MobileLogin.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$loginDto = data['loginDto'];
    result$data['loginDto'] =
        Input_MobileLoginDto.fromJson((l$loginDto as Map<String, dynamic>));
    return Variables_Mutation_MobileLogin._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_MobileLoginDto get loginDto =>
      (_$data['loginDto'] as Input_MobileLoginDto);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$loginDto = loginDto;
    result$data['loginDto'] = l$loginDto.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MobileLogin<Variables_Mutation_MobileLogin>
      get copyWith => CopyWith_Variables_Mutation_MobileLogin(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MobileLogin ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$loginDto = loginDto;
    final lOther$loginDto = other.loginDto;
    if (l$loginDto != lOther$loginDto) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$loginDto = loginDto;
    return Object.hashAll([l$loginDto]);
  }
}

abstract class CopyWith_Variables_Mutation_MobileLogin<TRes> {
  factory CopyWith_Variables_Mutation_MobileLogin(
    Variables_Mutation_MobileLogin instance,
    TRes Function(Variables_Mutation_MobileLogin) then,
  ) = _CopyWithImpl_Variables_Mutation_MobileLogin;

  factory CopyWith_Variables_Mutation_MobileLogin.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MobileLogin;

  TRes call({Input_MobileLoginDto? loginDto});
}

class _CopyWithImpl_Variables_Mutation_MobileLogin<TRes>
    implements CopyWith_Variables_Mutation_MobileLogin<TRes> {
  _CopyWithImpl_Variables_Mutation_MobileLogin(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MobileLogin _instance;

  final TRes Function(Variables_Mutation_MobileLogin) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? loginDto = _undefined}) =>
      _then(Variables_Mutation_MobileLogin._({
        ..._instance._$data,
        if (loginDto != _undefined && loginDto != null)
          'loginDto': (loginDto as Input_MobileLoginDto),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MobileLogin<TRes>
    implements CopyWith_Variables_Mutation_MobileLogin<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MobileLogin(this._res);

  TRes _res;

  call({Input_MobileLoginDto? loginDto}) => _res;
}

class Mutation_MobileLogin {
  Mutation_MobileLogin({
    required this.mobileLogin,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MobileLogin.fromJson(Map<String, dynamic> json) {
    final l$mobileLogin = json['mobileLogin'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileLogin(
      mobileLogin: Mutation_MobileLogin_mobileLogin.fromJson(
          (l$mobileLogin as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MobileLogin_mobileLogin mobileLogin;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileLogin = mobileLogin;
    _resultData['mobileLogin'] = l$mobileLogin.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileLogin = mobileLogin;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileLogin,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileLogin || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileLogin = mobileLogin;
    final lOther$mobileLogin = other.mobileLogin;
    if (l$mobileLogin != lOther$mobileLogin) {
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

extension UtilityExtension_Mutation_MobileLogin on Mutation_MobileLogin {
  CopyWith_Mutation_MobileLogin<Mutation_MobileLogin> get copyWith =>
      CopyWith_Mutation_MobileLogin(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MobileLogin<TRes> {
  factory CopyWith_Mutation_MobileLogin(
    Mutation_MobileLogin instance,
    TRes Function(Mutation_MobileLogin) then,
  ) = _CopyWithImpl_Mutation_MobileLogin;

  factory CopyWith_Mutation_MobileLogin.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileLogin;

  TRes call({
    Mutation_MobileLogin_mobileLogin? mobileLogin,
    String? $__typename,
  });
  CopyWith_Mutation_MobileLogin_mobileLogin<TRes> get mobileLogin;
}

class _CopyWithImpl_Mutation_MobileLogin<TRes>
    implements CopyWith_Mutation_MobileLogin<TRes> {
  _CopyWithImpl_Mutation_MobileLogin(
    this._instance,
    this._then,
  );

  final Mutation_MobileLogin _instance;

  final TRes Function(Mutation_MobileLogin) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileLogin = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileLogin(
        mobileLogin: mobileLogin == _undefined || mobileLogin == null
            ? _instance.mobileLogin
            : (mobileLogin as Mutation_MobileLogin_mobileLogin),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileLogin_mobileLogin<TRes> get mobileLogin {
    final local$mobileLogin = _instance.mobileLogin;
    return CopyWith_Mutation_MobileLogin_mobileLogin(
        local$mobileLogin, (e) => call(mobileLogin: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileLogin<TRes>
    implements CopyWith_Mutation_MobileLogin<TRes> {
  _CopyWithStubImpl_Mutation_MobileLogin(this._res);

  TRes _res;

  call({
    Mutation_MobileLogin_mobileLogin? mobileLogin,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileLogin_mobileLogin<TRes> get mobileLogin =>
      CopyWith_Mutation_MobileLogin_mobileLogin.stub(_res);
}

const documentNodeMutationMobileLogin = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MobileLogin'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'loginDto')),
        type: NamedTypeNode(
          name: NameNode(value: 'MobileLoginDto'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mobileLogin'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'loginDto'),
            value: VariableNode(name: NameNode(value: 'loginDto')),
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
                name: NameNode(value: 'id'),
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
Mutation_MobileLogin _parserFn_Mutation_MobileLogin(
        Map<String, dynamic> data) =>
    Mutation_MobileLogin.fromJson(data);
typedef OnMutationCompleted_Mutation_MobileLogin = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MobileLogin?,
);

class Options_Mutation_MobileLogin
    extends graphql.MutationOptions<Mutation_MobileLogin> {
  Options_Mutation_MobileLogin({
    String? operationName,
    required Variables_Mutation_MobileLogin variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileLogin? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileLogin? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileLogin>? update,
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
                    data == null ? null : _parserFn_Mutation_MobileLogin(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileLogin,
          parserFn: _parserFn_Mutation_MobileLogin,
        );

  final OnMutationCompleted_Mutation_MobileLogin? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MobileLogin
    extends graphql.WatchQueryOptions<Mutation_MobileLogin> {
  WatchOptions_Mutation_MobileLogin({
    String? operationName,
    required Variables_Mutation_MobileLogin variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileLogin? typedOptimisticResult,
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
          document: documentNodeMutationMobileLogin,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MobileLogin,
        );
}

extension ClientExtension_Mutation_MobileLogin on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MobileLogin>> mutate_MobileLogin(
          Options_Mutation_MobileLogin options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MobileLogin> watchMutation_MobileLogin(
          WatchOptions_Mutation_MobileLogin options) =>
      this.watchMutation(options);
}

class Mutation_MobileLogin_HookResult {
  Mutation_MobileLogin_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MobileLogin runMutation;

  final graphql.QueryResult<Mutation_MobileLogin> result;
}

Mutation_MobileLogin_HookResult useMutation_MobileLogin(
    [WidgetOptions_Mutation_MobileLogin? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MobileLogin());
  return Mutation_MobileLogin_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MobileLogin> useWatchMutation_MobileLogin(
        WatchOptions_Mutation_MobileLogin options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MobileLogin
    extends graphql.MutationOptions<Mutation_MobileLogin> {
  WidgetOptions_Mutation_MobileLogin({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileLogin? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileLogin? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileLogin>? update,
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
                    data == null ? null : _parserFn_Mutation_MobileLogin(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileLogin,
          parserFn: _parserFn_Mutation_MobileLogin,
        );

  final OnMutationCompleted_Mutation_MobileLogin? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MobileLogin
    = graphql.MultiSourceResult<Mutation_MobileLogin> Function(
  Variables_Mutation_MobileLogin, {
  Object? optimisticResult,
  Mutation_MobileLogin? typedOptimisticResult,
});
typedef Builder_Mutation_MobileLogin = widgets.Widget Function(
  RunMutation_Mutation_MobileLogin,
  graphql.QueryResult<Mutation_MobileLogin>?,
);

class Mutation_MobileLogin_Widget
    extends graphql_flutter.Mutation<Mutation_MobileLogin> {
  Mutation_MobileLogin_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MobileLogin? options,
    required Builder_Mutation_MobileLogin builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MobileLogin(),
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

class Mutation_MobileLogin_mobileLogin {
  Mutation_MobileLogin_mobileLogin({
    this.accessToken,
    this.message,
    this.user,
    this.langCode,
    this.$__typename = 'LoginReturn',
  });

  factory Mutation_MobileLogin_mobileLogin.fromJson(Map<String, dynamic> json) {
    final l$accessToken = json['accessToken'];
    final l$message = json['message'];
    final l$user = json['user'];
    final l$langCode = json['langCode'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileLogin_mobileLogin(
      accessToken: (l$accessToken as String?),
      message: (l$message as String?),
      user: l$user == null
          ? null
          : Mutation_MobileLogin_mobileLogin_user.fromJson(
              (l$user as Map<String, dynamic>)),
      langCode: (l$langCode as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? accessToken;

  final String? message;

  final Mutation_MobileLogin_mobileLogin_user? user;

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
    if (other is! Mutation_MobileLogin_mobileLogin ||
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

extension UtilityExtension_Mutation_MobileLogin_mobileLogin
    on Mutation_MobileLogin_mobileLogin {
  CopyWith_Mutation_MobileLogin_mobileLogin<Mutation_MobileLogin_mobileLogin>
      get copyWith => CopyWith_Mutation_MobileLogin_mobileLogin(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileLogin_mobileLogin<TRes> {
  factory CopyWith_Mutation_MobileLogin_mobileLogin(
    Mutation_MobileLogin_mobileLogin instance,
    TRes Function(Mutation_MobileLogin_mobileLogin) then,
  ) = _CopyWithImpl_Mutation_MobileLogin_mobileLogin;

  factory CopyWith_Mutation_MobileLogin_mobileLogin.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileLogin_mobileLogin;

  TRes call({
    String? accessToken,
    String? message,
    Mutation_MobileLogin_mobileLogin_user? user,
    String? langCode,
    String? $__typename,
  });
  CopyWith_Mutation_MobileLogin_mobileLogin_user<TRes> get user;
}

class _CopyWithImpl_Mutation_MobileLogin_mobileLogin<TRes>
    implements CopyWith_Mutation_MobileLogin_mobileLogin<TRes> {
  _CopyWithImpl_Mutation_MobileLogin_mobileLogin(
    this._instance,
    this._then,
  );

  final Mutation_MobileLogin_mobileLogin _instance;

  final TRes Function(Mutation_MobileLogin_mobileLogin) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? accessToken = _undefined,
    Object? message = _undefined,
    Object? user = _undefined,
    Object? langCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileLogin_mobileLogin(
        accessToken: accessToken == _undefined
            ? _instance.accessToken
            : (accessToken as String?),
        message:
            message == _undefined ? _instance.message : (message as String?),
        user: user == _undefined
            ? _instance.user
            : (user as Mutation_MobileLogin_mobileLogin_user?),
        langCode:
            langCode == _undefined ? _instance.langCode : (langCode as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileLogin_mobileLogin_user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith_Mutation_MobileLogin_mobileLogin_user.stub(_then(_instance))
        : CopyWith_Mutation_MobileLogin_mobileLogin_user(
            local$user, (e) => call(user: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileLogin_mobileLogin<TRes>
    implements CopyWith_Mutation_MobileLogin_mobileLogin<TRes> {
  _CopyWithStubImpl_Mutation_MobileLogin_mobileLogin(this._res);

  TRes _res;

  call({
    String? accessToken,
    String? message,
    Mutation_MobileLogin_mobileLogin_user? user,
    String? langCode,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileLogin_mobileLogin_user<TRes> get user =>
      CopyWith_Mutation_MobileLogin_mobileLogin_user.stub(_res);
}

class Mutation_MobileLogin_mobileLogin_user {
  Mutation_MobileLogin_mobileLogin_user({
    this.id,
    this.email,
    this.$__typename = 'UserData',
  });

  factory Mutation_MobileLogin_mobileLogin_user.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileLogin_mobileLogin_user(
      id: (l$id as String?),
      email: (l$email as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? email;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$email = email;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileLogin_mobileLogin_user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension_Mutation_MobileLogin_mobileLogin_user
    on Mutation_MobileLogin_mobileLogin_user {
  CopyWith_Mutation_MobileLogin_mobileLogin_user<
          Mutation_MobileLogin_mobileLogin_user>
      get copyWith => CopyWith_Mutation_MobileLogin_mobileLogin_user(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileLogin_mobileLogin_user<TRes> {
  factory CopyWith_Mutation_MobileLogin_mobileLogin_user(
    Mutation_MobileLogin_mobileLogin_user instance,
    TRes Function(Mutation_MobileLogin_mobileLogin_user) then,
  ) = _CopyWithImpl_Mutation_MobileLogin_mobileLogin_user;

  factory CopyWith_Mutation_MobileLogin_mobileLogin_user.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileLogin_mobileLogin_user;

  TRes call({
    String? id,
    String? email,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MobileLogin_mobileLogin_user<TRes>
    implements CopyWith_Mutation_MobileLogin_mobileLogin_user<TRes> {
  _CopyWithImpl_Mutation_MobileLogin_mobileLogin_user(
    this._instance,
    this._then,
  );

  final Mutation_MobileLogin_mobileLogin_user _instance;

  final TRes Function(Mutation_MobileLogin_mobileLogin_user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileLogin_mobileLogin_user(
        id: id == _undefined ? _instance.id : (id as String?),
        email: email == _undefined ? _instance.email : (email as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MobileLogin_mobileLogin_user<TRes>
    implements CopyWith_Mutation_MobileLogin_mobileLogin_user<TRes> {
  _CopyWithStubImpl_Mutation_MobileLogin_mobileLogin_user(this._res);

  TRes _res;

  call({
    String? id,
    String? email,
    String? $__typename,
  }) =>
      _res;
}
