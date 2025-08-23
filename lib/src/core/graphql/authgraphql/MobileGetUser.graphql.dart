// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query_MobileGetUser {
  Query_MobileGetUser({
    required this.mobileGetUser,
    this.$__typename = 'Query',
  });

  factory Query_MobileGetUser.fromJson(Map<String, dynamic> json) {
    final l$mobileGetUser = json['mobileGetUser'];
    final l$$__typename = json['__typename'];
    return Query_MobileGetUser(
      mobileGetUser: Query_MobileGetUser_mobileGetUser.fromJson(
          (l$mobileGetUser as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query_MobileGetUser_mobileGetUser mobileGetUser;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileGetUser = mobileGetUser;
    _resultData['mobileGetUser'] = l$mobileGetUser.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileGetUser = mobileGetUser;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileGetUser,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MobileGetUser || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileGetUser = mobileGetUser;
    final lOther$mobileGetUser = other.mobileGetUser;
    if (l$mobileGetUser != lOther$mobileGetUser) {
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

extension UtilityExtension_Query_MobileGetUser on Query_MobileGetUser {
  CopyWith_Query_MobileGetUser<Query_MobileGetUser> get copyWith =>
      CopyWith_Query_MobileGetUser(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Query_MobileGetUser<TRes> {
  factory CopyWith_Query_MobileGetUser(
    Query_MobileGetUser instance,
    TRes Function(Query_MobileGetUser) then,
  ) = _CopyWithImpl_Query_MobileGetUser;

  factory CopyWith_Query_MobileGetUser.stub(TRes res) =
      _CopyWithStubImpl_Query_MobileGetUser;

  TRes call({
    Query_MobileGetUser_mobileGetUser? mobileGetUser,
    String? $__typename,
  });
  CopyWith_Query_MobileGetUser_mobileGetUser<TRes> get mobileGetUser;
}

class _CopyWithImpl_Query_MobileGetUser<TRes>
    implements CopyWith_Query_MobileGetUser<TRes> {
  _CopyWithImpl_Query_MobileGetUser(
    this._instance,
    this._then,
  );

  final Query_MobileGetUser _instance;

  final TRes Function(Query_MobileGetUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileGetUser = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MobileGetUser(
        mobileGetUser: mobileGetUser == _undefined || mobileGetUser == null
            ? _instance.mobileGetUser
            : (mobileGetUser as Query_MobileGetUser_mobileGetUser),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_MobileGetUser_mobileGetUser<TRes> get mobileGetUser {
    final local$mobileGetUser = _instance.mobileGetUser;
    return CopyWith_Query_MobileGetUser_mobileGetUser(
        local$mobileGetUser, (e) => call(mobileGetUser: e));
  }
}

class _CopyWithStubImpl_Query_MobileGetUser<TRes>
    implements CopyWith_Query_MobileGetUser<TRes> {
  _CopyWithStubImpl_Query_MobileGetUser(this._res);

  TRes _res;

  call({
    Query_MobileGetUser_mobileGetUser? mobileGetUser,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_MobileGetUser_mobileGetUser<TRes> get mobileGetUser =>
      CopyWith_Query_MobileGetUser_mobileGetUser.stub(_res);
}

const documentNodeQueryMobileGetUser = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'MobileGetUser'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mobileGetUser'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'avatar'),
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
            name: NameNode(value: 'firstname'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'lastname'),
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
Query_MobileGetUser _parserFn_Query_MobileGetUser(Map<String, dynamic> data) =>
    Query_MobileGetUser.fromJson(data);
typedef OnQueryComplete_Query_MobileGetUser = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query_MobileGetUser?,
);

class Options_Query_MobileGetUser
    extends graphql.QueryOptions<Query_MobileGetUser> {
  Options_Query_MobileGetUser({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_MobileGetUser? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete_Query_MobileGetUser? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          pollInterval: pollInterval,
          context: context,
          onComplete: onComplete == null
              ? null
              : (data) => onComplete(
                    data,
                    data == null ? null : _parserFn_Query_MobileGetUser(data),
                  ),
          onError: onError,
          document: documentNodeQueryMobileGetUser,
          parserFn: _parserFn_Query_MobileGetUser,
        );

  final OnQueryComplete_Query_MobileGetUser? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions_Query_MobileGetUser
    extends graphql.WatchQueryOptions<Query_MobileGetUser> {
  WatchOptions_Query_MobileGetUser({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_MobileGetUser? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeQueryMobileGetUser,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Query_MobileGetUser,
        );
}

class FetchMoreOptions_Query_MobileGetUser extends graphql.FetchMoreOptions {
  FetchMoreOptions_Query_MobileGetUser(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryMobileGetUser,
        );
}

extension ClientExtension_Query_MobileGetUser on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query_MobileGetUser>> query_MobileGetUser(
          [Options_Query_MobileGetUser? options]) async =>
      await this.query(options ?? Options_Query_MobileGetUser());
  graphql.ObservableQuery<Query_MobileGetUser> watchQuery_MobileGetUser(
          [WatchOptions_Query_MobileGetUser? options]) =>
      this.watchQuery(options ?? WatchOptions_Query_MobileGetUser());
  void writeQuery_MobileGetUser({
    required Query_MobileGetUser data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation:
                graphql.Operation(document: documentNodeQueryMobileGetUser)),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query_MobileGetUser? readQuery_MobileGetUser({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryMobileGetUser)),
      optimistic: optimistic,
    );
    return result == null ? null : Query_MobileGetUser.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query_MobileGetUser> useQuery_MobileGetUser(
        [Options_Query_MobileGetUser? options]) =>
    graphql_flutter.useQuery(options ?? Options_Query_MobileGetUser());
graphql.ObservableQuery<Query_MobileGetUser> useWatchQuery_MobileGetUser(
        [WatchOptions_Query_MobileGetUser? options]) =>
    graphql_flutter
        .useWatchQuery(options ?? WatchOptions_Query_MobileGetUser());

class Query_MobileGetUser_Widget
    extends graphql_flutter.Query<Query_MobileGetUser> {
  Query_MobileGetUser_Widget({
    widgets.Key? key,
    Options_Query_MobileGetUser? options,
    required graphql_flutter.QueryBuilder<Query_MobileGetUser> builder,
  }) : super(
          key: key,
          options: options ?? Options_Query_MobileGetUser(),
          builder: builder,
        );
}

class Query_MobileGetUser_mobileGetUser {
  Query_MobileGetUser_mobileGetUser({
    this.avatar,
    this.email,
    this.firstname,
    this.lastname,
    this.$__typename = 'GetUserReturn',
  });

  factory Query_MobileGetUser_mobileGetUser.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$email = json['email'];
    final l$firstname = json['firstname'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Query_MobileGetUser_mobileGetUser(
      avatar: (l$avatar as String?),
      email: (l$email as String?),
      firstname: (l$firstname as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatar;

  final String? email;

  final String? firstname;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$avatar = avatar;
    final l$email = email;
    final l$firstname = firstname;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatar,
      l$email,
      l$firstname,
      l$lastname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MobileGetUser_mobileGetUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (l$lastname != lOther$lastname) {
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

extension UtilityExtension_Query_MobileGetUser_mobileGetUser
    on Query_MobileGetUser_mobileGetUser {
  CopyWith_Query_MobileGetUser_mobileGetUser<Query_MobileGetUser_mobileGetUser>
      get copyWith => CopyWith_Query_MobileGetUser_mobileGetUser(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MobileGetUser_mobileGetUser<TRes> {
  factory CopyWith_Query_MobileGetUser_mobileGetUser(
    Query_MobileGetUser_mobileGetUser instance,
    TRes Function(Query_MobileGetUser_mobileGetUser) then,
  ) = _CopyWithImpl_Query_MobileGetUser_mobileGetUser;

  factory CopyWith_Query_MobileGetUser_mobileGetUser.stub(TRes res) =
      _CopyWithStubImpl_Query_MobileGetUser_mobileGetUser;

  TRes call({
    String? avatar,
    String? email,
    String? firstname,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_MobileGetUser_mobileGetUser<TRes>
    implements CopyWith_Query_MobileGetUser_mobileGetUser<TRes> {
  _CopyWithImpl_Query_MobileGetUser_mobileGetUser(
    this._instance,
    this._then,
  );

  final Query_MobileGetUser_mobileGetUser _instance;

  final TRes Function(Query_MobileGetUser_mobileGetUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? email = _undefined,
    Object? firstname = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MobileGetUser_mobileGetUser(
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        email: email == _undefined ? _instance.email : (email as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_MobileGetUser_mobileGetUser<TRes>
    implements CopyWith_Query_MobileGetUser_mobileGetUser<TRes> {
  _CopyWithStubImpl_Query_MobileGetUser_mobileGetUser(this._res);

  TRes _res;

  call({
    String? avatar,
    String? email,
    String? firstname,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}
