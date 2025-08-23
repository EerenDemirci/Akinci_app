// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query_WorkspacesWithLists {
  Query_WorkspacesWithLists({
    required this.workspacesWithLists,
    this.$__typename = 'Query',
  });

  factory Query_WorkspacesWithLists.fromJson(Map<String, dynamic> json) {
    final l$workspacesWithLists = json['workspacesWithLists'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists(
      workspacesWithLists: (l$workspacesWithLists as List<dynamic>)
          .map((e) => Query_WorkspacesWithLists_workspacesWithLists.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query_WorkspacesWithLists_workspacesWithLists> workspacesWithLists;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$workspacesWithLists = workspacesWithLists;
    _resultData['workspacesWithLists'] =
        l$workspacesWithLists.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$workspacesWithLists = workspacesWithLists;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$workspacesWithLists.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_WorkspacesWithLists ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$workspacesWithLists = workspacesWithLists;
    final lOther$workspacesWithLists = other.workspacesWithLists;
    if (l$workspacesWithLists.length != lOther$workspacesWithLists.length) {
      return false;
    }
    for (int i = 0; i < l$workspacesWithLists.length; i++) {
      final l$workspacesWithLists$entry = l$workspacesWithLists[i];
      final lOther$workspacesWithLists$entry = lOther$workspacesWithLists[i];
      if (l$workspacesWithLists$entry != lOther$workspacesWithLists$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Query_WorkspacesWithLists
    on Query_WorkspacesWithLists {
  CopyWith_Query_WorkspacesWithLists<Query_WorkspacesWithLists> get copyWith =>
      CopyWith_Query_WorkspacesWithLists(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Query_WorkspacesWithLists<TRes> {
  factory CopyWith_Query_WorkspacesWithLists(
    Query_WorkspacesWithLists instance,
    TRes Function(Query_WorkspacesWithLists) then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists;

  factory CopyWith_Query_WorkspacesWithLists.stub(TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists;

  TRes call({
    List<Query_WorkspacesWithLists_workspacesWithLists>? workspacesWithLists,
    String? $__typename,
  });
  TRes workspacesWithLists(
      Iterable<Query_WorkspacesWithLists_workspacesWithLists> Function(
              Iterable<
                  CopyWith_Query_WorkspacesWithLists_workspacesWithLists<
                      Query_WorkspacesWithLists_workspacesWithLists>>)
          _fn);
}

class _CopyWithImpl_Query_WorkspacesWithLists<TRes>
    implements CopyWith_Query_WorkspacesWithLists<TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists _instance;

  final TRes Function(Query_WorkspacesWithLists) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? workspacesWithLists = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists(
        workspacesWithLists:
            workspacesWithLists == _undefined || workspacesWithLists == null
                ? _instance.workspacesWithLists
                : (workspacesWithLists
                    as List<Query_WorkspacesWithLists_workspacesWithLists>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes workspacesWithLists(
          Iterable<Query_WorkspacesWithLists_workspacesWithLists> Function(
                  Iterable<
                      CopyWith_Query_WorkspacesWithLists_workspacesWithLists<
                          Query_WorkspacesWithLists_workspacesWithLists>>)
              _fn) =>
      call(
          workspacesWithLists: _fn(_instance.workspacesWithLists.map(
              (e) => CopyWith_Query_WorkspacesWithLists_workspacesWithLists(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl_Query_WorkspacesWithLists<TRes>
    implements CopyWith_Query_WorkspacesWithLists<TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists(this._res);

  TRes _res;

  call({
    List<Query_WorkspacesWithLists_workspacesWithLists>? workspacesWithLists,
    String? $__typename,
  }) =>
      _res;

  workspacesWithLists(_fn) => _res;
}

const documentNodeQueryWorkspacesWithLists = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'WorkspacesWithLists'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'workspacesWithLists'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'name'),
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
                    name: NameNode(value: 'avatar'),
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
          FieldNode(
            name: NameNode(value: 'id'),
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
            name: NameNode(value: 'deleted_at'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'creator'),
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
                name: NameNode(value: 'firstname'),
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
            name: NameNode(value: 'lists'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'createdAt'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'progress'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'updatedAt'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'name'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'done_at'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'deleted_at'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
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
                    name: NameNode(value: 'firstname'),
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
                name: NameNode(value: 'isActive'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'itemCount'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'itemsBought'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'lastUpdater'),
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
                    name: NameNode(value: 'firstname'),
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
                name: NameNode(value: 'guest_users'),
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
                    name: NameNode(value: 'id'),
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
Query_WorkspacesWithLists _parserFn_Query_WorkspacesWithLists(
        Map<String, dynamic> data) =>
    Query_WorkspacesWithLists.fromJson(data);
typedef OnQueryComplete_Query_WorkspacesWithLists = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query_WorkspacesWithLists?,
);

class Options_Query_WorkspacesWithLists
    extends graphql.QueryOptions<Query_WorkspacesWithLists> {
  Options_Query_WorkspacesWithLists({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_WorkspacesWithLists? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete_Query_WorkspacesWithLists? onComplete,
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
                    data == null
                        ? null
                        : _parserFn_Query_WorkspacesWithLists(data),
                  ),
          onError: onError,
          document: documentNodeQueryWorkspacesWithLists,
          parserFn: _parserFn_Query_WorkspacesWithLists,
        );

  final OnQueryComplete_Query_WorkspacesWithLists? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions_Query_WorkspacesWithLists
    extends graphql.WatchQueryOptions<Query_WorkspacesWithLists> {
  WatchOptions_Query_WorkspacesWithLists({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query_WorkspacesWithLists? typedOptimisticResult,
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
          document: documentNodeQueryWorkspacesWithLists,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Query_WorkspacesWithLists,
        );
}

class FetchMoreOptions_Query_WorkspacesWithLists
    extends graphql.FetchMoreOptions {
  FetchMoreOptions_Query_WorkspacesWithLists(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryWorkspacesWithLists,
        );
}

extension ClientExtension_Query_WorkspacesWithLists on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query_WorkspacesWithLists>>
      query_WorkspacesWithLists(
              [Options_Query_WorkspacesWithLists? options]) async =>
          await this.query(options ?? Options_Query_WorkspacesWithLists());
  graphql.ObservableQuery<Query_WorkspacesWithLists>
      watchQuery_WorkspacesWithLists(
              [WatchOptions_Query_WorkspacesWithLists? options]) =>
          this.watchQuery(options ?? WatchOptions_Query_WorkspacesWithLists());
  void writeQuery_WorkspacesWithLists({
    required Query_WorkspacesWithLists data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation: graphql.Operation(
                document: documentNodeQueryWorkspacesWithLists)),
        data: data.toJson(),
        broadcast: broadcast,
      );
  Query_WorkspacesWithLists? readQuery_WorkspacesWithLists(
      {bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation: graphql.Operation(
              document: documentNodeQueryWorkspacesWithLists)),
      optimistic: optimistic,
    );
    return result == null ? null : Query_WorkspacesWithLists.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query_WorkspacesWithLists>
    useQuery_WorkspacesWithLists(
            [Options_Query_WorkspacesWithLists? options]) =>
        graphql_flutter
            .useQuery(options ?? Options_Query_WorkspacesWithLists());
graphql.ObservableQuery<Query_WorkspacesWithLists>
    useWatchQuery_WorkspacesWithLists(
            [WatchOptions_Query_WorkspacesWithLists? options]) =>
        graphql_flutter
            .useWatchQuery(options ?? WatchOptions_Query_WorkspacesWithLists());

class Query_WorkspacesWithLists_Widget
    extends graphql_flutter.Query<Query_WorkspacesWithLists> {
  Query_WorkspacesWithLists_Widget({
    widgets.Key? key,
    Options_Query_WorkspacesWithLists? options,
    required graphql_flutter.QueryBuilder<Query_WorkspacesWithLists> builder,
  }) : super(
          key: key,
          options: options ?? Options_Query_WorkspacesWithLists(),
          builder: builder,
        );
}

class Query_WorkspacesWithLists_workspacesWithLists {
  Query_WorkspacesWithLists_workspacesWithLists({
    required this.name,
    required this.users,
    this.id,
    required this.isActive,
    this.deleted_at,
    required this.creator,
    required this.lists,
    this.$__typename = 'WorkspaceEntity',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists.fromJson(
      Map<String, dynamic> json) {
    final l$name = json['name'];
    final l$users = json['users'];
    final l$id = json['id'];
    final l$isActive = json['isActive'];
    final l$deleted_at = json['deleted_at'];
    final l$creator = json['creator'];
    final l$lists = json['lists'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists(
      name: (l$name as String),
      users: (l$users as List<dynamic>)
          .map((e) =>
              Query_WorkspacesWithLists_workspacesWithLists_users.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      id: (l$id as String?),
      isActive: (l$isActive as bool),
      deleted_at: l$deleted_at == null
          ? null
          : DateTime.parse((l$deleted_at as String)),
      creator: Query_WorkspacesWithLists_workspacesWithLists_creator.fromJson(
          (l$creator as Map<String, dynamic>)),
      lists: (l$lists as List<dynamic>)
          .map((e) =>
              Query_WorkspacesWithLists_workspacesWithLists_lists.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String name;

  final List<Query_WorkspacesWithLists_workspacesWithLists_users> users;

  final String? id;

  final bool isActive;

  final DateTime? deleted_at;

  final Query_WorkspacesWithLists_workspacesWithLists_creator creator;

  final List<Query_WorkspacesWithLists_workspacesWithLists_lists> lists;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$users = users;
    _resultData['users'] = l$users.map((e) => e.toJson()).toList();
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isActive = isActive;
    _resultData['isActive'] = l$isActive;
    final l$deleted_at = deleted_at;
    _resultData['deleted_at'] = l$deleted_at?.toIso8601String();
    final l$creator = creator;
    _resultData['creator'] = l$creator.toJson();
    final l$lists = lists;
    _resultData['lists'] = l$lists.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$users = users;
    final l$id = id;
    final l$isActive = isActive;
    final l$deleted_at = deleted_at;
    final l$creator = creator;
    final l$lists = lists;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$name,
      Object.hashAll(l$users.map((v) => v)),
      l$id,
      l$isActive,
      l$deleted_at,
      l$creator,
      Object.hashAll(l$lists.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_WorkspacesWithLists_workspacesWithLists ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$users = users;
    final lOther$users = other.users;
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
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$deleted_at = deleted_at;
    final lOther$deleted_at = other.deleted_at;
    if (l$deleted_at != lOther$deleted_at) {
      return false;
    }
    final l$creator = creator;
    final lOther$creator = other.creator;
    if (l$creator != lOther$creator) {
      return false;
    }
    final l$lists = lists;
    final lOther$lists = other.lists;
    if (l$lists.length != lOther$lists.length) {
      return false;
    }
    for (int i = 0; i < l$lists.length; i++) {
      final l$lists$entry = l$lists[i];
      final lOther$lists$entry = lOther$lists[i];
      if (l$lists$entry != lOther$lists$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists
    on Query_WorkspacesWithLists_workspacesWithLists {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists<
          Query_WorkspacesWithLists_workspacesWithLists>
      get copyWith => CopyWith_Query_WorkspacesWithLists_workspacesWithLists(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists<TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists(
    Query_WorkspacesWithLists_workspacesWithLists instance,
    TRes Function(Query_WorkspacesWithLists_workspacesWithLists) then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists;

  TRes call({
    String? name,
    List<Query_WorkspacesWithLists_workspacesWithLists_users>? users,
    String? id,
    bool? isActive,
    DateTime? deleted_at,
    Query_WorkspacesWithLists_workspacesWithLists_creator? creator,
    List<Query_WorkspacesWithLists_workspacesWithLists_lists>? lists,
    String? $__typename,
  });
  TRes users(
      Iterable<Query_WorkspacesWithLists_workspacesWithLists_users> Function(
              Iterable<
                  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users<
                      Query_WorkspacesWithLists_workspacesWithLists_users>>)
          _fn);
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator<TRes>
      get creator;
  TRes lists(
      Iterable<Query_WorkspacesWithLists_workspacesWithLists_lists> Function(
              Iterable<
                  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists<
                      Query_WorkspacesWithLists_workspacesWithLists_lists>>)
          _fn);
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists<TRes>
    implements CopyWith_Query_WorkspacesWithLists_workspacesWithLists<TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists _instance;

  final TRes Function(Query_WorkspacesWithLists_workspacesWithLists) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? users = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? deleted_at = _undefined,
    Object? creator = _undefined,
    Object? lists = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists(
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        users: users == _undefined || users == null
            ? _instance.users
            : (users
                as List<Query_WorkspacesWithLists_workspacesWithLists_users>),
        id: id == _undefined ? _instance.id : (id as String?),
        isActive: isActive == _undefined || isActive == null
            ? _instance.isActive
            : (isActive as bool),
        deleted_at: deleted_at == _undefined
            ? _instance.deleted_at
            : (deleted_at as DateTime?),
        creator: creator == _undefined || creator == null
            ? _instance.creator
            : (creator
                as Query_WorkspacesWithLists_workspacesWithLists_creator),
        lists: lists == _undefined || lists == null
            ? _instance.lists
            : (lists
                as List<Query_WorkspacesWithLists_workspacesWithLists_lists>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes users(
          Iterable<Query_WorkspacesWithLists_workspacesWithLists_users> Function(
                  Iterable<
                      CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users<
                          Query_WorkspacesWithLists_workspacesWithLists_users>>)
              _fn) =>
      call(
          users: _fn(_instance.users.map((e) =>
              CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users(
                e,
                (i) => i,
              ))).toList());

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator<TRes>
      get creator {
    final local$creator = _instance.creator;
    return CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator(
        local$creator, (e) => call(creator: e));
  }

  TRes lists(
          Iterable<Query_WorkspacesWithLists_workspacesWithLists_lists> Function(
                  Iterable<
                      CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists<
                          Query_WorkspacesWithLists_workspacesWithLists_lists>>)
              _fn) =>
      call(
          lists: _fn(_instance.lists.map((e) =>
              CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists<TRes>
    implements CopyWith_Query_WorkspacesWithLists_workspacesWithLists<TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists(this._res);

  TRes _res;

  call({
    String? name,
    List<Query_WorkspacesWithLists_workspacesWithLists_users>? users,
    String? id,
    bool? isActive,
    DateTime? deleted_at,
    Query_WorkspacesWithLists_workspacesWithLists_creator? creator,
    List<Query_WorkspacesWithLists_workspacesWithLists_lists>? lists,
    String? $__typename,
  }) =>
      _res;

  users(_fn) => _res;

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator<TRes>
      get creator =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator.stub(
              _res);

  lists(_fn) => _res;
}

class Query_WorkspacesWithLists_workspacesWithLists_users {
  Query_WorkspacesWithLists_workspacesWithLists_users({
    required this.can_edit,
    required this.user,
    this.$__typename = 'UserWithRole',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists_users.fromJson(
      Map<String, dynamic> json) {
    final l$can_edit = json['can_edit'];
    final l$user = json['user'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists_users(
      can_edit: (l$can_edit as bool),
      user: Query_WorkspacesWithLists_workspacesWithLists_users_user.fromJson(
          (l$user as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final bool can_edit;

  final Query_WorkspacesWithLists_workspacesWithLists_users_user user;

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
    if (other is! Query_WorkspacesWithLists_workspacesWithLists_users ||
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

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists_users
    on Query_WorkspacesWithLists_workspacesWithLists_users {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users<
          Query_WorkspacesWithLists_workspacesWithLists_users>
      get copyWith =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users<
    TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users(
    Query_WorkspacesWithLists_workspacesWithLists_users instance,
    TRes Function(Query_WorkspacesWithLists_workspacesWithLists_users) then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_users;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_users;

  TRes call({
    bool? can_edit,
    Query_WorkspacesWithLists_workspacesWithLists_users_user? user,
    String? $__typename,
  });
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user<TRes>
      get user;
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_users<TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users<TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_users(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists_users _instance;

  final TRes Function(Query_WorkspacesWithLists_workspacesWithLists_users)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? can_edit = _undefined,
    Object? user = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists_users(
        can_edit: can_edit == _undefined || can_edit == null
            ? _instance.can_edit
            : (can_edit as bool),
        user: user == _undefined || user == null
            ? _instance.user
            : (user
                as Query_WorkspacesWithLists_workspacesWithLists_users_user),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user<TRes>
      get user {
    final local$user = _instance.user;
    return CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user(
        local$user, (e) => call(user: e));
  }
}

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_users<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users<TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_users(
      this._res);

  TRes _res;

  call({
    bool? can_edit,
    Query_WorkspacesWithLists_workspacesWithLists_users_user? user,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user<TRes>
      get user =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user
              .stub(_res);
}

class Query_WorkspacesWithLists_workspacesWithLists_users_user {
  Query_WorkspacesWithLists_workspacesWithLists_users_user({
    this.firstname,
    this.avatar,
    this.id,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists_users_user.fromJson(
      Map<String, dynamic> json) {
    final l$firstname = json['firstname'];
    final l$avatar = json['avatar'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists_users_user(
      firstname: (l$firstname as String?),
      avatar: (l$avatar as String?),
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? firstname;

  final String? avatar;

  final String? id;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$firstname = firstname;
    final l$avatar = avatar;
    final l$id = id;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$firstname,
      l$avatar,
      l$id,
      l$lastname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_WorkspacesWithLists_workspacesWithLists_users_user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists_users_user
    on Query_WorkspacesWithLists_workspacesWithLists_users_user {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user<
          Query_WorkspacesWithLists_workspacesWithLists_users_user>
      get copyWith =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user<
    TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user(
    Query_WorkspacesWithLists_workspacesWithLists_users_user instance,
    TRes Function(Query_WorkspacesWithLists_workspacesWithLists_users_user)
        then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_users_user;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_users_user;

  TRes call({
    String? firstname,
    String? avatar,
    String? id,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_users_user<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user<
            TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_users_user(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists_users_user _instance;

  final TRes Function(Query_WorkspacesWithLists_workspacesWithLists_users_user)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? firstname = _undefined,
    Object? avatar = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists_users_user(
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_users_user<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_users_user<
            TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_users_user(
      this._res);

  TRes _res;

  call({
    String? firstname,
    String? avatar,
    String? id,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}

class Query_WorkspacesWithLists_workspacesWithLists_creator {
  Query_WorkspacesWithLists_workspacesWithLists_creator({
    this.avatar,
    this.firstname,
    this.id,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists_creator.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$firstname = json['firstname'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists_creator(
      avatar: (l$avatar as String?),
      firstname: (l$firstname as String?),
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatar;

  final String? firstname;

  final String? id;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$avatar = avatar;
    final l$firstname = firstname;
    final l$id = id;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatar,
      l$firstname,
      l$id,
      l$lastname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_WorkspacesWithLists_workspacesWithLists_creator ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists_creator
    on Query_WorkspacesWithLists_workspacesWithLists_creator {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator<
          Query_WorkspacesWithLists_workspacesWithLists_creator>
      get copyWith =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator<
    TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator(
    Query_WorkspacesWithLists_workspacesWithLists_creator instance,
    TRes Function(Query_WorkspacesWithLists_workspacesWithLists_creator) then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_creator;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_creator;

  TRes call({
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_creator<TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator<TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_creator(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists_creator _instance;

  final TRes Function(Query_WorkspacesWithLists_workspacesWithLists_creator)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists_creator(
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_creator<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_creator<TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_creator(
      this._res);

  TRes _res;

  call({
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}

class Query_WorkspacesWithLists_workspacesWithLists_lists {
  Query_WorkspacesWithLists_workspacesWithLists_lists({
    this.createdAt,
    required this.progress,
    this.updatedAt,
    required this.name,
    this.done_at,
    this.deleted_at,
    required this.creator,
    required this.id,
    required this.isActive,
    required this.itemCount,
    required this.itemsBought,
    required this.lastUpdater,
    this.guest_users,
    this.$__typename = 'ListEntity',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists_lists.fromJson(
      Map<String, dynamic> json) {
    final l$createdAt = json['createdAt'];
    final l$progress = json['progress'];
    final l$updatedAt = json['updatedAt'];
    final l$name = json['name'];
    final l$done_at = json['done_at'];
    final l$deleted_at = json['deleted_at'];
    final l$creator = json['creator'];
    final l$id = json['id'];
    final l$isActive = json['isActive'];
    final l$itemCount = json['itemCount'];
    final l$itemsBought = json['itemsBought'];
    final l$lastUpdater = json['lastUpdater'];
    final l$guest_users = json['guest_users'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists_lists(
      createdAt:
          l$createdAt == null ? null : DateTime.parse((l$createdAt as String)),
      progress: (l$progress as num).toDouble(),
      updatedAt:
          l$updatedAt == null ? null : DateTime.parse((l$updatedAt as String)),
      name: (l$name as String),
      done_at: l$done_at == null ? null : DateTime.parse((l$done_at as String)),
      deleted_at: l$deleted_at == null
          ? null
          : DateTime.parse((l$deleted_at as String)),
      creator:
          Query_WorkspacesWithLists_workspacesWithLists_lists_creator.fromJson(
              (l$creator as Map<String, dynamic>)),
      id: (l$id as String),
      isActive: (l$isActive as bool),
      itemCount: (l$itemCount as num).toDouble(),
      itemsBought: (l$itemsBought as num).toDouble(),
      lastUpdater:
          Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater
              .fromJson((l$lastUpdater as Map<String, dynamic>)),
      guest_users: (l$guest_users as List<dynamic>?)
          ?.map((e) =>
              Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final DateTime? createdAt;

  final double progress;

  final DateTime? updatedAt;

  final String name;

  final DateTime? done_at;

  final DateTime? deleted_at;

  final Query_WorkspacesWithLists_workspacesWithLists_lists_creator creator;

  final String id;

  final bool isActive;

  final double itemCount;

  final double itemsBought;

  final Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater
      lastUpdater;

  final List<Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>?
      guest_users;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt?.toIso8601String();
    final l$progress = progress;
    _resultData['progress'] = l$progress;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt?.toIso8601String();
    final l$name = name;
    _resultData['name'] = l$name;
    final l$done_at = done_at;
    _resultData['done_at'] = l$done_at?.toIso8601String();
    final l$deleted_at = deleted_at;
    _resultData['deleted_at'] = l$deleted_at?.toIso8601String();
    final l$creator = creator;
    _resultData['creator'] = l$creator.toJson();
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isActive = isActive;
    _resultData['isActive'] = l$isActive;
    final l$itemCount = itemCount;
    _resultData['itemCount'] = l$itemCount;
    final l$itemsBought = itemsBought;
    _resultData['itemsBought'] = l$itemsBought;
    final l$lastUpdater = lastUpdater;
    _resultData['lastUpdater'] = l$lastUpdater.toJson();
    final l$guest_users = guest_users;
    _resultData['guest_users'] = l$guest_users?.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createdAt = createdAt;
    final l$progress = progress;
    final l$updatedAt = updatedAt;
    final l$name = name;
    final l$done_at = done_at;
    final l$deleted_at = deleted_at;
    final l$creator = creator;
    final l$id = id;
    final l$isActive = isActive;
    final l$itemCount = itemCount;
    final l$itemsBought = itemsBought;
    final l$lastUpdater = lastUpdater;
    final l$guest_users = guest_users;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createdAt,
      l$progress,
      l$updatedAt,
      l$name,
      l$done_at,
      l$deleted_at,
      l$creator,
      l$id,
      l$isActive,
      l$itemCount,
      l$itemsBought,
      l$lastUpdater,
      l$guest_users == null
          ? null
          : Object.hashAll(l$guest_users.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_WorkspacesWithLists_workspacesWithLists_lists ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$progress = progress;
    final lOther$progress = other.progress;
    if (l$progress != lOther$progress) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$done_at = done_at;
    final lOther$done_at = other.done_at;
    if (l$done_at != lOther$done_at) {
      return false;
    }
    final l$deleted_at = deleted_at;
    final lOther$deleted_at = other.deleted_at;
    if (l$deleted_at != lOther$deleted_at) {
      return false;
    }
    final l$creator = creator;
    final lOther$creator = other.creator;
    if (l$creator != lOther$creator) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$itemCount = itemCount;
    final lOther$itemCount = other.itemCount;
    if (l$itemCount != lOther$itemCount) {
      return false;
    }
    final l$itemsBought = itemsBought;
    final lOther$itemsBought = other.itemsBought;
    if (l$itemsBought != lOther$itemsBought) {
      return false;
    }
    final l$lastUpdater = lastUpdater;
    final lOther$lastUpdater = other.lastUpdater;
    if (l$lastUpdater != lOther$lastUpdater) {
      return false;
    }
    final l$guest_users = guest_users;
    final lOther$guest_users = other.guest_users;
    if (l$guest_users != null && lOther$guest_users != null) {
      if (l$guest_users.length != lOther$guest_users.length) {
        return false;
      }
      for (int i = 0; i < l$guest_users.length; i++) {
        final l$guest_users$entry = l$guest_users[i];
        final lOther$guest_users$entry = lOther$guest_users[i];
        if (l$guest_users$entry != lOther$guest_users$entry) {
          return false;
        }
      }
    } else if (l$guest_users != lOther$guest_users) {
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

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists_lists
    on Query_WorkspacesWithLists_workspacesWithLists_lists {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists<
          Query_WorkspacesWithLists_workspacesWithLists_lists>
      get copyWith =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists<
    TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists(
    Query_WorkspacesWithLists_workspacesWithLists_lists instance,
    TRes Function(Query_WorkspacesWithLists_workspacesWithLists_lists) then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists;

  TRes call({
    DateTime? createdAt,
    double? progress,
    DateTime? updatedAt,
    String? name,
    DateTime? done_at,
    DateTime? deleted_at,
    Query_WorkspacesWithLists_workspacesWithLists_lists_creator? creator,
    String? id,
    bool? isActive,
    double? itemCount,
    double? itemsBought,
    Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater?
        lastUpdater,
    List<Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>?
        guest_users,
    String? $__typename,
  });
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<TRes>
      get creator;
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<TRes>
      get lastUpdater;
  TRes guest_users(
      Iterable<Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>? Function(
              Iterable<
                  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
                      Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>>?)
          _fn);
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists<TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists<TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists_lists _instance;

  final TRes Function(Query_WorkspacesWithLists_workspacesWithLists_lists)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createdAt = _undefined,
    Object? progress = _undefined,
    Object? updatedAt = _undefined,
    Object? name = _undefined,
    Object? done_at = _undefined,
    Object? deleted_at = _undefined,
    Object? creator = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? itemCount = _undefined,
    Object? itemsBought = _undefined,
    Object? lastUpdater = _undefined,
    Object? guest_users = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists_lists(
        createdAt: createdAt == _undefined
            ? _instance.createdAt
            : (createdAt as DateTime?),
        progress: progress == _undefined || progress == null
            ? _instance.progress
            : (progress as double),
        updatedAt: updatedAt == _undefined
            ? _instance.updatedAt
            : (updatedAt as DateTime?),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        done_at:
            done_at == _undefined ? _instance.done_at : (done_at as DateTime?),
        deleted_at: deleted_at == _undefined
            ? _instance.deleted_at
            : (deleted_at as DateTime?),
        creator: creator == _undefined || creator == null
            ? _instance.creator
            : (creator
                as Query_WorkspacesWithLists_workspacesWithLists_lists_creator),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        isActive: isActive == _undefined || isActive == null
            ? _instance.isActive
            : (isActive as bool),
        itemCount: itemCount == _undefined || itemCount == null
            ? _instance.itemCount
            : (itemCount as double),
        itemsBought: itemsBought == _undefined || itemsBought == null
            ? _instance.itemsBought
            : (itemsBought as double),
        lastUpdater: lastUpdater == _undefined || lastUpdater == null
            ? _instance.lastUpdater
            : (lastUpdater
                as Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater),
        guest_users: guest_users == _undefined
            ? _instance.guest_users
            : (guest_users as List<
                Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<TRes>
      get creator {
    final local$creator = _instance.creator;
    return CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator(
        local$creator, (e) => call(creator: e));
  }

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<TRes>
      get lastUpdater {
    final local$lastUpdater = _instance.lastUpdater;
    return CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater(
        local$lastUpdater, (e) => call(lastUpdater: e));
  }

  TRes guest_users(
          Iterable<Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>? Function(
                  Iterable<
                      CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
                          Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>>?)
              _fn) =>
      call(
          guest_users: _fn(_instance.guest_users?.map((e) =>
              CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users(
                e,
                (i) => i,
              )))?.toList());
}

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists<TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists(
      this._res);

  TRes _res;

  call({
    DateTime? createdAt,
    double? progress,
    DateTime? updatedAt,
    String? name,
    DateTime? done_at,
    DateTime? deleted_at,
    Query_WorkspacesWithLists_workspacesWithLists_lists_creator? creator,
    String? id,
    bool? isActive,
    double? itemCount,
    double? itemsBought,
    Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater?
        lastUpdater,
    List<Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>?
        guest_users,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<TRes>
      get creator =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator
              .stub(_res);

  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<TRes>
      get lastUpdater =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater
              .stub(_res);

  guest_users(_fn) => _res;
}

class Query_WorkspacesWithLists_workspacesWithLists_lists_creator {
  Query_WorkspacesWithLists_workspacesWithLists_lists_creator({
    this.id,
    this.lastname,
    this.avatar,
    this.firstname,
    this.$__typename = 'Auth',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists_lists_creator.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$avatar = json['avatar'];
    final l$firstname = json['firstname'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists_lists_creator(
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      avatar: (l$avatar as String?),
      firstname: (l$firstname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? lastname;

  final String? avatar;

  final String? firstname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$lastname = lastname;
    final l$avatar = avatar;
    final l$firstname = firstname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$lastname,
      l$avatar,
      l$firstname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query_WorkspacesWithLists_workspacesWithLists_lists_creator ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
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

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists_lists_creator
    on Query_WorkspacesWithLists_workspacesWithLists_lists_creator {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<
          Query_WorkspacesWithLists_workspacesWithLists_lists_creator>
      get copyWith =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<
    TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator(
    Query_WorkspacesWithLists_workspacesWithLists_lists_creator instance,
    TRes Function(Query_WorkspacesWithLists_workspacesWithLists_lists_creator)
        then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_creator;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_creator;

  TRes call({
    String? id,
    String? lastname,
    String? avatar,
    String? firstname,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<
            TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_creator(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists_lists_creator _instance;

  final TRes Function(
      Query_WorkspacesWithLists_workspacesWithLists_lists_creator) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists_lists_creator(
        id: id == _undefined ? _instance.id : (id as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_creator<
            TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_creator(
      this._res);

  TRes _res;

  call({
    String? id,
    String? lastname,
    String? avatar,
    String? firstname,
    String? $__typename,
  }) =>
      _res;
}

class Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater {
  Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater({
    this.avatar,
    this.firstname,
    this.id,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$firstname = json['firstname'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater(
      avatar: (l$avatar as String?),
      firstname: (l$firstname as String?),
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatar;

  final String? firstname;

  final String? id;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$avatar = avatar;
    final l$firstname = firstname;
    final l$id = id;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatar,
      l$firstname,
      l$id,
      l$lastname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater
    on Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<
          Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater>
      get copyWith =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<
    TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater(
    Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater instance,
    TRes Function(
            Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater)
        then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater;

  TRes call({
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<
            TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater
      _instance;

  final TRes Function(
      Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater(
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater<
            TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_lastUpdater(
      this._res);

  TRes _res;

  call({
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}

class Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users {
  Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users({
    this.avatar,
    this.id,
    this.firstname,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$id = json['id'];
    final l$firstname = json['firstname'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users(
      avatar: (l$avatar as String?),
      id: (l$id as String?),
      firstname: (l$firstname as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatar;

  final String? id;

  final String? firstname;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$id = id;
    _resultData['id'] = l$id;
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
    final l$id = id;
    final l$firstname = firstname;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatar,
      l$id,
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
    if (other
            is! Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users
    on Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users {
  CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
          Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users>
      get copyWith =>
          CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
    TRes> {
  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users(
    Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users instance,
    TRes Function(
            Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users)
        then,
  ) = _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users;

  factory CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users.stub(
          TRes res) =
      _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users;

  TRes call({
    String? avatar,
    String? id,
    String? firstname,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
            TRes> {
  _CopyWithImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users(
    this._instance,
    this._then,
  );

  final Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users
      _instance;

  final TRes Function(
      Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? id = _undefined,
    Object? firstname = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users(
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        id: id == _undefined ? _instance.id : (id as String?),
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

class _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
        TRes>
    implements
        CopyWith_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users<
            TRes> {
  _CopyWithStubImpl_Query_WorkspacesWithLists_workspacesWithLists_lists_guest_users(
      this._res);

  TRes _res;

  call({
    String? avatar,
    String? id,
    String? firstname,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}
