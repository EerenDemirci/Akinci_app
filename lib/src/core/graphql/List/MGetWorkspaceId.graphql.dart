// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Query_MGetWorkspaceId {
  factory Variables_Query_MGetWorkspaceId({required String workspaceId}) =>
      Variables_Query_MGetWorkspaceId._({
        r'workspaceId': workspaceId,
      });

  Variables_Query_MGetWorkspaceId._(this._$data);

  factory Variables_Query_MGetWorkspaceId.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Query_MGetWorkspaceId._(result$data);
  }

  Map<String, dynamic> _$data;

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Query_MGetWorkspaceId<Variables_Query_MGetWorkspaceId>
      get copyWith => CopyWith_Variables_Query_MGetWorkspaceId(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Query_MGetWorkspaceId ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$workspaceId = workspaceId;
    return Object.hashAll([l$workspaceId]);
  }
}

abstract class CopyWith_Variables_Query_MGetWorkspaceId<TRes> {
  factory CopyWith_Variables_Query_MGetWorkspaceId(
    Variables_Query_MGetWorkspaceId instance,
    TRes Function(Variables_Query_MGetWorkspaceId) then,
  ) = _CopyWithImpl_Variables_Query_MGetWorkspaceId;

  factory CopyWith_Variables_Query_MGetWorkspaceId.stub(TRes res) =
      _CopyWithStubImpl_Variables_Query_MGetWorkspaceId;

  TRes call({String? workspaceId});
}

class _CopyWithImpl_Variables_Query_MGetWorkspaceId<TRes>
    implements CopyWith_Variables_Query_MGetWorkspaceId<TRes> {
  _CopyWithImpl_Variables_Query_MGetWorkspaceId(
    this._instance,
    this._then,
  );

  final Variables_Query_MGetWorkspaceId _instance;

  final TRes Function(Variables_Query_MGetWorkspaceId) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? workspaceId = _undefined}) =>
      _then(Variables_Query_MGetWorkspaceId._({
        ..._instance._$data,
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Query_MGetWorkspaceId<TRes>
    implements CopyWith_Variables_Query_MGetWorkspaceId<TRes> {
  _CopyWithStubImpl_Variables_Query_MGetWorkspaceId(this._res);

  TRes _res;

  call({String? workspaceId}) => _res;
}

class Query_MGetWorkspaceId {
  Query_MGetWorkspaceId({
    required this.mGetWorkspace,
    this.$__typename = 'Query',
  });

  factory Query_MGetWorkspaceId.fromJson(Map<String, dynamic> json) {
    final l$mGetWorkspace = json['mGetWorkspace'];
    final l$$__typename = json['__typename'];
    return Query_MGetWorkspaceId(
      mGetWorkspace: Query_MGetWorkspaceId_mGetWorkspace.fromJson(
          (l$mGetWorkspace as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query_MGetWorkspaceId_mGetWorkspace mGetWorkspace;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mGetWorkspace = mGetWorkspace;
    _resultData['mGetWorkspace'] = l$mGetWorkspace.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mGetWorkspace = mGetWorkspace;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mGetWorkspace,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetWorkspaceId || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mGetWorkspace = mGetWorkspace;
    final lOther$mGetWorkspace = other.mGetWorkspace;
    if (l$mGetWorkspace != lOther$mGetWorkspace) {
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

extension UtilityExtension_Query_MGetWorkspaceId on Query_MGetWorkspaceId {
  CopyWith_Query_MGetWorkspaceId<Query_MGetWorkspaceId> get copyWith =>
      CopyWith_Query_MGetWorkspaceId(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Query_MGetWorkspaceId<TRes> {
  factory CopyWith_Query_MGetWorkspaceId(
    Query_MGetWorkspaceId instance,
    TRes Function(Query_MGetWorkspaceId) then,
  ) = _CopyWithImpl_Query_MGetWorkspaceId;

  factory CopyWith_Query_MGetWorkspaceId.stub(TRes res) =
      _CopyWithStubImpl_Query_MGetWorkspaceId;

  TRes call({
    Query_MGetWorkspaceId_mGetWorkspace? mGetWorkspace,
    String? $__typename,
  });
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace<TRes> get mGetWorkspace;
}

class _CopyWithImpl_Query_MGetWorkspaceId<TRes>
    implements CopyWith_Query_MGetWorkspaceId<TRes> {
  _CopyWithImpl_Query_MGetWorkspaceId(
    this._instance,
    this._then,
  );

  final Query_MGetWorkspaceId _instance;

  final TRes Function(Query_MGetWorkspaceId) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mGetWorkspace = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetWorkspaceId(
        mGetWorkspace: mGetWorkspace == _undefined || mGetWorkspace == null
            ? _instance.mGetWorkspace
            : (mGetWorkspace as Query_MGetWorkspaceId_mGetWorkspace),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace<TRes> get mGetWorkspace {
    final local$mGetWorkspace = _instance.mGetWorkspace;
    return CopyWith_Query_MGetWorkspaceId_mGetWorkspace(
        local$mGetWorkspace, (e) => call(mGetWorkspace: e));
  }
}

class _CopyWithStubImpl_Query_MGetWorkspaceId<TRes>
    implements CopyWith_Query_MGetWorkspaceId<TRes> {
  _CopyWithStubImpl_Query_MGetWorkspaceId(this._res);

  TRes _res;

  call({
    Query_MGetWorkspaceId_mGetWorkspace? mGetWorkspace,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace<TRes> get mGetWorkspace =>
      CopyWith_Query_MGetWorkspaceId_mGetWorkspace.stub(_res);
}

const documentNodeQueryMGetWorkspaceId = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'MGetWorkspaceId'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'workspaceId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mGetWorkspace'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
          )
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
            name: NameNode(value: 'users'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'can_edit'),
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
                    name: NameNode(value: 'avatar'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'role'),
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
                        name: NameNode(value: 'title'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'type'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'isActive'),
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
          FieldNode(
            name: NameNode(value: 'creator'),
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
Query_MGetWorkspaceId _parserFn_Query_MGetWorkspaceId(
        Map<String, dynamic> data) =>
    Query_MGetWorkspaceId.fromJson(data);
typedef OnQueryComplete_Query_MGetWorkspaceId = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query_MGetWorkspaceId?,
);

class Options_Query_MGetWorkspaceId
    extends graphql.QueryOptions<Query_MGetWorkspaceId> {
  Options_Query_MGetWorkspaceId({
    String? operationName,
    required Variables_Query_MGetWorkspaceId variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_MGetWorkspaceId? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete_Query_MGetWorkspaceId? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          variables: variables.toJson(),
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
                    data == null ? null : _parserFn_Query_MGetWorkspaceId(data),
                  ),
          onError: onError,
          document: documentNodeQueryMGetWorkspaceId,
          parserFn: _parserFn_Query_MGetWorkspaceId,
        );

  final OnQueryComplete_Query_MGetWorkspaceId? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions_Query_MGetWorkspaceId
    extends graphql.WatchQueryOptions<Query_MGetWorkspaceId> {
  WatchOptions_Query_MGetWorkspaceId({
    String? operationName,
    required Variables_Query_MGetWorkspaceId variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_MGetWorkspaceId? typedOptimisticResult,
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
          document: documentNodeQueryMGetWorkspaceId,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Query_MGetWorkspaceId,
        );
}

class FetchMoreOptions_Query_MGetWorkspaceId extends graphql.FetchMoreOptions {
  FetchMoreOptions_Query_MGetWorkspaceId({
    required graphql.UpdateQuery updateQuery,
    required Variables_Query_MGetWorkspaceId variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryMGetWorkspaceId,
        );
}

extension ClientExtension_Query_MGetWorkspaceId on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query_MGetWorkspaceId>> query_MGetWorkspaceId(
          Options_Query_MGetWorkspaceId options) async =>
      await this.query(options);
  graphql.ObservableQuery<Query_MGetWorkspaceId> watchQuery_MGetWorkspaceId(
          WatchOptions_Query_MGetWorkspaceId options) =>
      this.watchQuery(options);
  void writeQuery_MGetWorkspaceId({
    required Query_MGetWorkspaceId data,
    required Variables_Query_MGetWorkspaceId variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryMGetWorkspaceId),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query_MGetWorkspaceId? readQuery_MGetWorkspaceId({
    required Variables_Query_MGetWorkspaceId variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation:
            graphql.Operation(document: documentNodeQueryMGetWorkspaceId),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query_MGetWorkspaceId.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query_MGetWorkspaceId> useQuery_MGetWorkspaceId(
        Options_Query_MGetWorkspaceId options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query_MGetWorkspaceId> useWatchQuery_MGetWorkspaceId(
        WatchOptions_Query_MGetWorkspaceId options) =>
    graphql_flutter.useWatchQuery(options);

class Query_MGetWorkspaceId_Widget
    extends graphql_flutter.Query<Query_MGetWorkspaceId> {
  Query_MGetWorkspaceId_Widget({
    widgets.Key? key,
    required Options_Query_MGetWorkspaceId options,
    required graphql_flutter.QueryBuilder<Query_MGetWorkspaceId> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query_MGetWorkspaceId_mGetWorkspace {
  Query_MGetWorkspaceId_mGetWorkspace({
    required this.id,
    this.users,
    this.creator,
    this.$__typename = 'Workspace',
  });

  factory Query_MGetWorkspaceId_mGetWorkspace.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$users = json['users'];
    final l$creator = json['creator'];
    final l$$__typename = json['__typename'];
    return Query_MGetWorkspaceId_mGetWorkspace(
      id: (l$id as String),
      users: (l$users as List<dynamic>?)
          ?.map((e) => Query_MGetWorkspaceId_mGetWorkspace_users.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      creator: l$creator == null
          ? null
          : Query_MGetWorkspaceId_mGetWorkspace_creator.fromJson(
              (l$creator as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final List<Query_MGetWorkspaceId_mGetWorkspace_users>? users;

  final Query_MGetWorkspaceId_mGetWorkspace_creator? creator;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$users = users;
    _resultData['users'] = l$users?.map((e) => e.toJson()).toList();
    final l$creator = creator;
    _resultData['creator'] = l$creator?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$users = users;
    final l$creator = creator;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$users == null ? null : Object.hashAll(l$users.map((v) => v)),
      l$creator,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetWorkspaceId_mGetWorkspace ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$users = users;
    final lOther$users = other.users;
    if (l$users != null && lOther$users != null) {
      if (l$users.length != lOther$users.length) {
        return false;
      }
      for (int i = 0; i < l$users.length; i++) {
        final l$users$entry = l$users[i];
        final lOther$users$entry = lOther$users[i];
        if (l$users$entry != lOther$users$entry) {
          return false;
        }
      }
    } else if (l$users != lOther$users) {
      return false;
    }
    final l$creator = creator;
    final lOther$creator = other.creator;
    if (l$creator != lOther$creator) {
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

extension UtilityExtension_Query_MGetWorkspaceId_mGetWorkspace
    on Query_MGetWorkspaceId_mGetWorkspace {
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace<
          Query_MGetWorkspaceId_mGetWorkspace>
      get copyWith => CopyWith_Query_MGetWorkspaceId_mGetWorkspace(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetWorkspaceId_mGetWorkspace<TRes> {
  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace(
    Query_MGetWorkspaceId_mGetWorkspace instance,
    TRes Function(Query_MGetWorkspaceId_mGetWorkspace) then,
  ) = _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace;

  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace.stub(TRes res) =
      _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace;

  TRes call({
    String? id,
    List<Query_MGetWorkspaceId_mGetWorkspace_users>? users,
    Query_MGetWorkspaceId_mGetWorkspace_creator? creator,
    String? $__typename,
  });
  TRes users(
      Iterable<Query_MGetWorkspaceId_mGetWorkspace_users>? Function(
              Iterable<
                  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users<
                      Query_MGetWorkspaceId_mGetWorkspace_users>>?)
          _fn);
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes> get creator;
}

class _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace<TRes> {
  _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace(
    this._instance,
    this._then,
  );

  final Query_MGetWorkspaceId_mGetWorkspace _instance;

  final TRes Function(Query_MGetWorkspaceId_mGetWorkspace) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? users = _undefined,
    Object? creator = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetWorkspaceId_mGetWorkspace(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        users: users == _undefined
            ? _instance.users
            : (users as List<Query_MGetWorkspaceId_mGetWorkspace_users>?),
        creator: creator == _undefined
            ? _instance.creator
            : (creator as Query_MGetWorkspaceId_mGetWorkspace_creator?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes users(
          Iterable<Query_MGetWorkspaceId_mGetWorkspace_users>? Function(
                  Iterable<
                      CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users<
                          Query_MGetWorkspaceId_mGetWorkspace_users>>?)
              _fn) =>
      call(
          users: _fn(_instance.users
              ?.map((e) => CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users(
                    e,
                    (i) => i,
                  )))?.toList());

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes> get creator {
    final local$creator = _instance.creator;
    return local$creator == null
        ? CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator.stub(
            _then(_instance))
        : CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator(
            local$creator, (e) => call(creator: e));
  }
}

class _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace<TRes> {
  _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace(this._res);

  TRes _res;

  call({
    String? id,
    List<Query_MGetWorkspaceId_mGetWorkspace_users>? users,
    Query_MGetWorkspaceId_mGetWorkspace_creator? creator,
    String? $__typename,
  }) =>
      _res;

  users(_fn) => _res;

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes> get creator =>
      CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator.stub(_res);
}

class Query_MGetWorkspaceId_mGetWorkspace_users {
  Query_MGetWorkspaceId_mGetWorkspace_users({
    required this.can_edit,
    required this.user,
    this.$__typename = 'UserWithRole',
  });

  factory Query_MGetWorkspaceId_mGetWorkspace_users.fromJson(
      Map<String, dynamic> json) {
    final l$can_edit = json['can_edit'];
    final l$user = json['user'];
    final l$$__typename = json['__typename'];
    return Query_MGetWorkspaceId_mGetWorkspace_users(
      can_edit: (l$can_edit as bool),
      user: Query_MGetWorkspaceId_mGetWorkspace_users_user.fromJson(
          (l$user as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final bool can_edit;

  final Query_MGetWorkspaceId_mGetWorkspace_users_user user;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$can_edit = can_edit;
    _resultData['can_edit'] = l$can_edit;
    final l$user = user;
    _resultData['user'] = l$user.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$can_edit = can_edit;
    final l$user = user;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$can_edit,
      l$user,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetWorkspaceId_mGetWorkspace_users ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$can_edit = can_edit;
    final lOther$can_edit = other.can_edit;
    if (l$can_edit != lOther$can_edit) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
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

extension UtilityExtension_Query_MGetWorkspaceId_mGetWorkspace_users
    on Query_MGetWorkspaceId_mGetWorkspace_users {
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users<
          Query_MGetWorkspaceId_mGetWorkspace_users>
      get copyWith => CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users<TRes> {
  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users(
    Query_MGetWorkspaceId_mGetWorkspace_users instance,
    TRes Function(Query_MGetWorkspaceId_mGetWorkspace_users) then,
  ) = _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users;

  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users.stub(TRes res) =
      _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users;

  TRes call({
    bool? can_edit,
    Query_MGetWorkspaceId_mGetWorkspace_users_user? user,
    String? $__typename,
  });
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes> get user;
}

class _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users<TRes> {
  _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users(
    this._instance,
    this._then,
  );

  final Query_MGetWorkspaceId_mGetWorkspace_users _instance;

  final TRes Function(Query_MGetWorkspaceId_mGetWorkspace_users) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? can_edit = _undefined,
    Object? user = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetWorkspaceId_mGetWorkspace_users(
        can_edit: can_edit == _undefined || can_edit == null
            ? _instance.can_edit
            : (can_edit as bool),
        user: user == _undefined || user == null
            ? _instance.user
            : (user as Query_MGetWorkspaceId_mGetWorkspace_users_user),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes> get user {
    final local$user = _instance.user;
    return CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user(
        local$user, (e) => call(user: e));
  }
}

class _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users<TRes> {
  _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users(this._res);

  TRes _res;

  call({
    bool? can_edit,
    Query_MGetWorkspaceId_mGetWorkspace_users_user? user,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes> get user =>
      CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user.stub(_res);
}

class Query_MGetWorkspaceId_mGetWorkspace_users_user {
  Query_MGetWorkspaceId_mGetWorkspace_users_user({
    this.firstname,
    this.lastname,
    this.avatar,
    this.role,
    this.id,
    this.$__typename = 'Auth',
  });

  factory Query_MGetWorkspaceId_mGetWorkspace_users_user.fromJson(
      Map<String, dynamic> json) {
    final l$firstname = json['firstname'];
    final l$lastname = json['lastname'];
    final l$avatar = json['avatar'];
    final l$role = json['role'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query_MGetWorkspaceId_mGetWorkspace_users_user(
      firstname: (l$firstname as String?),
      lastname: (l$lastname as String?),
      avatar: (l$avatar as String?),
      role: l$role == null
          ? null
          : Query_MGetWorkspaceId_mGetWorkspace_users_user_role.fromJson(
              (l$role as Map<String, dynamic>)),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? firstname;

  final String? lastname;

  final String? avatar;

  final Query_MGetWorkspaceId_mGetWorkspace_users_user_role? role;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$role = role;
    _resultData['role'] = l$role?.toJson();
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$firstname = firstname;
    final l$lastname = lastname;
    final l$avatar = avatar;
    final l$role = role;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$firstname,
      l$lastname,
      l$avatar,
      l$role,
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetWorkspaceId_mGetWorkspace_users_user ||
        runtimeType != other.runtimeType) {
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
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (l$role != lOther$role) {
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

extension UtilityExtension_Query_MGetWorkspaceId_mGetWorkspace_users_user
    on Query_MGetWorkspaceId_mGetWorkspace_users_user {
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user<
          Query_MGetWorkspaceId_mGetWorkspace_users_user>
      get copyWith => CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes> {
  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user(
    Query_MGetWorkspaceId_mGetWorkspace_users_user instance,
    TRes Function(Query_MGetWorkspaceId_mGetWorkspace_users_user) then,
  ) = _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user;

  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user.stub(
          TRes res) =
      _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user;

  TRes call({
    String? firstname,
    String? lastname,
    String? avatar,
    Query_MGetWorkspaceId_mGetWorkspace_users_user_role? role,
    String? id,
    String? $__typename,
  });
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<TRes> get role;
}

class _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes> {
  _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user(
    this._instance,
    this._then,
  );

  final Query_MGetWorkspaceId_mGetWorkspace_users_user _instance;

  final TRes Function(Query_MGetWorkspaceId_mGetWorkspace_users_user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? firstname = _undefined,
    Object? lastname = _undefined,
    Object? avatar = _undefined,
    Object? role = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetWorkspaceId_mGetWorkspace_users_user(
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        role: role == _undefined
            ? _instance.role
            : (role as Query_MGetWorkspaceId_mGetWorkspace_users_user_role?),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<TRes> get role {
    final local$role = _instance.role;
    return local$role == null
        ? CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role.stub(
            _then(_instance))
        : CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role(
            local$role, (e) => call(role: e));
  }
}

class _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user<TRes> {
  _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user(this._res);

  TRes _res;

  call({
    String? firstname,
    String? lastname,
    String? avatar,
    Query_MGetWorkspaceId_mGetWorkspace_users_user_role? role,
    String? id,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<TRes> get role =>
      CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role.stub(_res);
}

class Query_MGetWorkspaceId_mGetWorkspace_users_user_role {
  Query_MGetWorkspaceId_mGetWorkspace_users_user_role({
    this.id,
    this.title,
    this.type,
    this.isActive,
    this.$__typename = 'Roles',
  });

  factory Query_MGetWorkspaceId_mGetWorkspace_users_user_role.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$type = json['type'];
    final l$isActive = json['isActive'];
    final l$$__typename = json['__typename'];
    return Query_MGetWorkspaceId_mGetWorkspace_users_user_role(
      id: (l$id as String?),
      title: (l$title as String?),
      type: (l$type as String?),
      isActive: (l$isActive as bool?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? title;

  final String? type;

  final bool? isActive;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$type = type;
    _resultData['type'] = l$type;
    final l$isActive = isActive;
    _resultData['isActive'] = l$isActive;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$title = title;
    final l$type = type;
    final l$isActive = isActive;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$title,
      l$type,
      l$isActive,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_MGetWorkspaceId_mGetWorkspace_users_user_role ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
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

extension UtilityExtension_Query_MGetWorkspaceId_mGetWorkspace_users_user_role
    on Query_MGetWorkspaceId_mGetWorkspace_users_user_role {
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<
          Query_MGetWorkspaceId_mGetWorkspace_users_user_role>
      get copyWith =>
          CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<
    TRes> {
  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role(
    Query_MGetWorkspaceId_mGetWorkspace_users_user_role instance,
    TRes Function(Query_MGetWorkspaceId_mGetWorkspace_users_user_role) then,
  ) = _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user_role;

  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role.stub(
          TRes res) =
      _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user_role;

  TRes call({
    String? id,
    String? title,
    String? type,
    bool? isActive,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<TRes>
    implements
        CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<TRes> {
  _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user_role(
    this._instance,
    this._then,
  );

  final Query_MGetWorkspaceId_mGetWorkspace_users_user_role _instance;

  final TRes Function(Query_MGetWorkspaceId_mGetWorkspace_users_user_role)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? title = _undefined,
    Object? type = _undefined,
    Object? isActive = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetWorkspaceId_mGetWorkspace_users_user_role(
        id: id == _undefined ? _instance.id : (id as String?),
        title: title == _undefined ? _instance.title : (title as String?),
        type: type == _undefined ? _instance.type : (type as String?),
        isActive:
            isActive == _undefined ? _instance.isActive : (isActive as bool?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<
        TRes>
    implements
        CopyWith_Query_MGetWorkspaceId_mGetWorkspace_users_user_role<TRes> {
  _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_users_user_role(
      this._res);

  TRes _res;

  call({
    String? id,
    String? title,
    String? type,
    bool? isActive,
    String? $__typename,
  }) =>
      _res;
}

class Query_MGetWorkspaceId_mGetWorkspace_creator {
  Query_MGetWorkspaceId_mGetWorkspace_creator({
    this.id,
    this.$__typename = 'Auth',
  });

  factory Query_MGetWorkspaceId_mGetWorkspace_creator.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query_MGetWorkspaceId_mGetWorkspace_creator(
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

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
    if (other is! Query_MGetWorkspaceId_mGetWorkspace_creator ||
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

extension UtilityExtension_Query_MGetWorkspaceId_mGetWorkspace_creator
    on Query_MGetWorkspaceId_mGetWorkspace_creator {
  CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator<
          Query_MGetWorkspaceId_mGetWorkspace_creator>
      get copyWith => CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes> {
  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator(
    Query_MGetWorkspaceId_mGetWorkspace_creator instance,
    TRes Function(Query_MGetWorkspaceId_mGetWorkspace_creator) then,
  ) = _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_creator;

  factory CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator.stub(TRes res) =
      _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_creator;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes> {
  _CopyWithImpl_Query_MGetWorkspaceId_mGetWorkspace_creator(
    this._instance,
    this._then,
  );

  final Query_MGetWorkspaceId_mGetWorkspace_creator _instance;

  final TRes Function(Query_MGetWorkspaceId_mGetWorkspace_creator) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_MGetWorkspaceId_mGetWorkspace_creator(
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes>
    implements CopyWith_Query_MGetWorkspaceId_mGetWorkspace_creator<TRes> {
  _CopyWithStubImpl_Query_MGetWorkspaceId_mGetWorkspace_creator(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
