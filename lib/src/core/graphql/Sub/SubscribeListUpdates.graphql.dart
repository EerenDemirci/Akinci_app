// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Subscription_SubscribeListUpdates {
  factory Variables_Subscription_SubscribeListUpdates(
          {required String workspaceId}) =>
      Variables_Subscription_SubscribeListUpdates._({
        r'workspaceId': workspaceId,
      });

  Variables_Subscription_SubscribeListUpdates._(this._$data);

  factory Variables_Subscription_SubscribeListUpdates.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Subscription_SubscribeListUpdates._(result$data);
  }

  Map<String, dynamic> _$data;

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Subscription_SubscribeListUpdates<
          Variables_Subscription_SubscribeListUpdates>
      get copyWith => CopyWith_Variables_Subscription_SubscribeListUpdates(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Subscription_SubscribeListUpdates ||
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

abstract class CopyWith_Variables_Subscription_SubscribeListUpdates<TRes> {
  factory CopyWith_Variables_Subscription_SubscribeListUpdates(
    Variables_Subscription_SubscribeListUpdates instance,
    TRes Function(Variables_Subscription_SubscribeListUpdates) then,
  ) = _CopyWithImpl_Variables_Subscription_SubscribeListUpdates;

  factory CopyWith_Variables_Subscription_SubscribeListUpdates.stub(TRes res) =
      _CopyWithStubImpl_Variables_Subscription_SubscribeListUpdates;

  TRes call({String? workspaceId});
}

class _CopyWithImpl_Variables_Subscription_SubscribeListUpdates<TRes>
    implements CopyWith_Variables_Subscription_SubscribeListUpdates<TRes> {
  _CopyWithImpl_Variables_Subscription_SubscribeListUpdates(
    this._instance,
    this._then,
  );

  final Variables_Subscription_SubscribeListUpdates _instance;

  final TRes Function(Variables_Subscription_SubscribeListUpdates) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? workspaceId = _undefined}) =>
      _then(Variables_Subscription_SubscribeListUpdates._({
        ..._instance._$data,
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Subscription_SubscribeListUpdates<TRes>
    implements CopyWith_Variables_Subscription_SubscribeListUpdates<TRes> {
  _CopyWithStubImpl_Variables_Subscription_SubscribeListUpdates(this._res);

  TRes _res;

  call({String? workspaceId}) => _res;
}

class Subscription_SubscribeListUpdates {
  Subscription_SubscribeListUpdates({
    required this.subscribeListUpdates,
    this.$__typename = 'Subscription',
  });

  factory Subscription_SubscribeListUpdates.fromJson(
      Map<String, dynamic> json) {
    final l$subscribeListUpdates = json['subscribeListUpdates'];
    final l$$__typename = json['__typename'];
    return Subscription_SubscribeListUpdates(
      subscribeListUpdates:
          Subscription_SubscribeListUpdates_subscribeListUpdates.fromJson(
              (l$subscribeListUpdates as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Subscription_SubscribeListUpdates_subscribeListUpdates
      subscribeListUpdates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscribeListUpdates = subscribeListUpdates;
    _resultData['subscribeListUpdates'] = l$subscribeListUpdates.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscribeListUpdates = subscribeListUpdates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscribeListUpdates,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription_SubscribeListUpdates ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscribeListUpdates = subscribeListUpdates;
    final lOther$subscribeListUpdates = other.subscribeListUpdates;
    if (l$subscribeListUpdates != lOther$subscribeListUpdates) {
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

extension UtilityExtension_Subscription_SubscribeListUpdates
    on Subscription_SubscribeListUpdates {
  CopyWith_Subscription_SubscribeListUpdates<Subscription_SubscribeListUpdates>
      get copyWith => CopyWith_Subscription_SubscribeListUpdates(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_SubscribeListUpdates<TRes> {
  factory CopyWith_Subscription_SubscribeListUpdates(
    Subscription_SubscribeListUpdates instance,
    TRes Function(Subscription_SubscribeListUpdates) then,
  ) = _CopyWithImpl_Subscription_SubscribeListUpdates;

  factory CopyWith_Subscription_SubscribeListUpdates.stub(TRes res) =
      _CopyWithStubImpl_Subscription_SubscribeListUpdates;

  TRes call({
    Subscription_SubscribeListUpdates_subscribeListUpdates?
        subscribeListUpdates,
    String? $__typename,
  });
  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates<TRes>
      get subscribeListUpdates;
}

class _CopyWithImpl_Subscription_SubscribeListUpdates<TRes>
    implements CopyWith_Subscription_SubscribeListUpdates<TRes> {
  _CopyWithImpl_Subscription_SubscribeListUpdates(
    this._instance,
    this._then,
  );

  final Subscription_SubscribeListUpdates _instance;

  final TRes Function(Subscription_SubscribeListUpdates) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscribeListUpdates = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_SubscribeListUpdates(
        subscribeListUpdates:
            subscribeListUpdates == _undefined || subscribeListUpdates == null
                ? _instance.subscribeListUpdates
                : (subscribeListUpdates
                    as Subscription_SubscribeListUpdates_subscribeListUpdates),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates<TRes>
      get subscribeListUpdates {
    final local$subscribeListUpdates = _instance.subscribeListUpdates;
    return CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates(
        local$subscribeListUpdates, (e) => call(subscribeListUpdates: e));
  }
}

class _CopyWithStubImpl_Subscription_SubscribeListUpdates<TRes>
    implements CopyWith_Subscription_SubscribeListUpdates<TRes> {
  _CopyWithStubImpl_Subscription_SubscribeListUpdates(this._res);

  TRes _res;

  call({
    Subscription_SubscribeListUpdates_subscribeListUpdates?
        subscribeListUpdates,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates<TRes>
      get subscribeListUpdates =>
          CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates.stub(
              _res);
}

const documentNodeSubscriptionSubscribeListUpdates = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.subscription,
    name: NameNode(value: 'SubscribeListUpdates'),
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
        name: NameNode(value: 'subscribeListUpdates'),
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
            name: NameNode(value: 'createdAt'),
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
                name: NameNode(value: 'lastname'),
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
            name: NameNode(value: 'deleted_at'),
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
                name: NameNode(value: 'email'),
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
            name: NameNode(value: 'progress'),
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
Subscription_SubscribeListUpdates _parserFn_Subscription_SubscribeListUpdates(
        Map<String, dynamic> data) =>
    Subscription_SubscribeListUpdates.fromJson(data);

class Options_Subscription_SubscribeListUpdates
    extends graphql.SubscriptionOptions<Subscription_SubscribeListUpdates> {
  Options_Subscription_SubscribeListUpdates({
    String? operationName,
    required Variables_Subscription_SubscribeListUpdates variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription_SubscribeListUpdates? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeSubscriptionSubscribeListUpdates,
          parserFn: _parserFn_Subscription_SubscribeListUpdates,
        );
}

class WatchOptions_Subscription_SubscribeListUpdates
    extends graphql.WatchQueryOptions<Subscription_SubscribeListUpdates> {
  WatchOptions_Subscription_SubscribeListUpdates({
    String? operationName,
    required Variables_Subscription_SubscribeListUpdates variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription_SubscribeListUpdates? typedOptimisticResult,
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
          document: documentNodeSubscriptionSubscribeListUpdates,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Subscription_SubscribeListUpdates,
        );
}

class FetchMoreOptions_Subscription_SubscribeListUpdates
    extends graphql.FetchMoreOptions {
  FetchMoreOptions_Subscription_SubscribeListUpdates({
    required graphql.UpdateQuery updateQuery,
    required Variables_Subscription_SubscribeListUpdates variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeSubscriptionSubscribeListUpdates,
        );
}

extension ClientExtension_Subscription_SubscribeListUpdates
    on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription_SubscribeListUpdates>>
      subscribe_SubscribeListUpdates(
              Options_Subscription_SubscribeListUpdates options) =>
          this.subscribe(options);
  graphql.ObservableQuery<Subscription_SubscribeListUpdates>
      watchSubscription_SubscribeListUpdates(
              WatchOptions_Subscription_SubscribeListUpdates options) =>
          this.watchQuery(options);
}

graphql.QueryResult<Subscription_SubscribeListUpdates>
    useSubscription_SubscribeListUpdates(
            Options_Subscription_SubscribeListUpdates options) =>
        graphql_flutter.useSubscription(options);

class Subscription_SubscribeListUpdates_Widget
    extends graphql_flutter.Subscription<Subscription_SubscribeListUpdates> {
  Subscription_SubscribeListUpdates_Widget({
    widgets.Key? key,
    required Options_Subscription_SubscribeListUpdates options,
    required graphql_flutter
        .SubscriptionBuilder<Subscription_SubscribeListUpdates>
        builder,
    graphql_flutter.OnSubscriptionResult<Subscription_SubscribeListUpdates>?
        onSubscriptionResult,
  }) : super(
          key: key,
          options: options,
          builder: builder,
          onSubscriptionResult: onSubscriptionResult,
        );
}

class Subscription_SubscribeListUpdates_subscribeListUpdates {
  Subscription_SubscribeListUpdates_subscribeListUpdates({
    this.createdAt,
    required this.creator,
    this.deleted_at,
    this.done_at,
    required this.id,
    required this.isActive,
    required this.itemCount,
    required this.itemsBought,
    required this.lastUpdater,
    this.guest_users,
    required this.progress,
    required this.name,
    this.$__typename = 'ListWebsocketResponse',
  });

  factory Subscription_SubscribeListUpdates_subscribeListUpdates.fromJson(
      Map<String, dynamic> json) {
    final l$createdAt = json['createdAt'];
    final l$creator = json['creator'];
    final l$deleted_at = json['deleted_at'];
    final l$done_at = json['done_at'];
    final l$id = json['id'];
    final l$isActive = json['isActive'];
    final l$itemCount = json['itemCount'];
    final l$itemsBought = json['itemsBought'];
    final l$lastUpdater = json['lastUpdater'];
    final l$guest_users = json['guest_users'];
    final l$progress = json['progress'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Subscription_SubscribeListUpdates_subscribeListUpdates(
      createdAt: (l$createdAt as String?),
      creator: Subscription_SubscribeListUpdates_subscribeListUpdates_creator
          .fromJson((l$creator as Map<String, dynamic>)),
      deleted_at: (l$deleted_at as String?),
      done_at: (l$done_at as String?),
      id: (l$id as String),
      isActive: (l$isActive as bool),
      itemCount: (l$itemCount as num).toDouble(),
      itemsBought: (l$itemsBought as num).toDouble(),
      lastUpdater:
          Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater
              .fromJson((l$lastUpdater as Map<String, dynamic>)),
      guest_users: (l$guest_users as List<dynamic>?)
          ?.map((e) =>
              Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      progress: (l$progress as num).toDouble(),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String? createdAt;

  final Subscription_SubscribeListUpdates_subscribeListUpdates_creator creator;

  final String? deleted_at;

  final String? done_at;

  final String id;

  final bool isActive;

  final double itemCount;

  final double itemsBought;

  final Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater
      lastUpdater;

  final List<
          Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>?
      guest_users;

  final double progress;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$creator = creator;
    _resultData['creator'] = l$creator.toJson();
    final l$deleted_at = deleted_at;
    _resultData['deleted_at'] = l$deleted_at;
    final l$done_at = done_at;
    _resultData['done_at'] = l$done_at;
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
    final l$progress = progress;
    _resultData['progress'] = l$progress;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createdAt = createdAt;
    final l$creator = creator;
    final l$deleted_at = deleted_at;
    final l$done_at = done_at;
    final l$id = id;
    final l$isActive = isActive;
    final l$itemCount = itemCount;
    final l$itemsBought = itemsBought;
    final l$lastUpdater = lastUpdater;
    final l$guest_users = guest_users;
    final l$progress = progress;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createdAt,
      l$creator,
      l$deleted_at,
      l$done_at,
      l$id,
      l$isActive,
      l$itemCount,
      l$itemsBought,
      l$lastUpdater,
      l$guest_users == null
          ? null
          : Object.hashAll(l$guest_users.map((v) => v)),
      l$progress,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription_SubscribeListUpdates_subscribeListUpdates ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$creator = creator;
    final lOther$creator = other.creator;
    if (l$creator != lOther$creator) {
      return false;
    }
    final l$deleted_at = deleted_at;
    final lOther$deleted_at = other.deleted_at;
    if (l$deleted_at != lOther$deleted_at) {
      return false;
    }
    final l$done_at = done_at;
    final lOther$done_at = other.done_at;
    if (l$done_at != lOther$done_at) {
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
    final l$progress = progress;
    final lOther$progress = other.progress;
    if (l$progress != lOther$progress) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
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

extension UtilityExtension_Subscription_SubscribeListUpdates_subscribeListUpdates
    on Subscription_SubscribeListUpdates_subscribeListUpdates {
  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates<
          Subscription_SubscribeListUpdates_subscribeListUpdates>
      get copyWith =>
          CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates<
    TRes> {
  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates(
    Subscription_SubscribeListUpdates_subscribeListUpdates instance,
    TRes Function(Subscription_SubscribeListUpdates_subscribeListUpdates) then,
  ) = _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates;

  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates;

  TRes call({
    String? createdAt,
    Subscription_SubscribeListUpdates_subscribeListUpdates_creator? creator,
    String? deleted_at,
    String? done_at,
    String? id,
    bool? isActive,
    double? itemCount,
    double? itemsBought,
    Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater?
        lastUpdater,
    List<Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>?
        guest_users,
    double? progress,
    String? name,
    String? $__typename,
  });
  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<TRes>
      get creator;
  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
      TRes> get lastUpdater;
  TRes guest_users(
      Iterable<Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>? Function(
              Iterable<
                  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
                      Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>>?)
          _fn);
}

class _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates<TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates<TRes> {
  _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates(
    this._instance,
    this._then,
  );

  final Subscription_SubscribeListUpdates_subscribeListUpdates _instance;

  final TRes Function(Subscription_SubscribeListUpdates_subscribeListUpdates)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createdAt = _undefined,
    Object? creator = _undefined,
    Object? deleted_at = _undefined,
    Object? done_at = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? itemCount = _undefined,
    Object? itemsBought = _undefined,
    Object? lastUpdater = _undefined,
    Object? guest_users = _undefined,
    Object? progress = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_SubscribeListUpdates_subscribeListUpdates(
        createdAt: createdAt == _undefined
            ? _instance.createdAt
            : (createdAt as String?),
        creator: creator == _undefined || creator == null
            ? _instance.creator
            : (creator
                as Subscription_SubscribeListUpdates_subscribeListUpdates_creator),
        deleted_at: deleted_at == _undefined
            ? _instance.deleted_at
            : (deleted_at as String?),
        done_at:
            done_at == _undefined ? _instance.done_at : (done_at as String?),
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
                as Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater),
        guest_users: guest_users == _undefined
            ? _instance.guest_users
            : (guest_users as List<
                Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>?),
        progress: progress == _undefined || progress == null
            ? _instance.progress
            : (progress as double),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<TRes>
      get creator {
    final local$creator = _instance.creator;
    return CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator(
        local$creator, (e) => call(creator: e));
  }

  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
      TRes> get lastUpdater {
    final local$lastUpdater = _instance.lastUpdater;
    return CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater(
        local$lastUpdater, (e) => call(lastUpdater: e));
  }

  TRes guest_users(
          Iterable<Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>? Function(
                  Iterable<
                      CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
                          Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>>?)
              _fn) =>
      call(
          guest_users: _fn(_instance.guest_users?.map((e) =>
              CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users(
                e,
                (i) => i,
              )))?.toList());
}

class _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates<
        TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates<TRes> {
  _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates(
      this._res);

  TRes _res;

  call({
    String? createdAt,
    Subscription_SubscribeListUpdates_subscribeListUpdates_creator? creator,
    String? deleted_at,
    String? done_at,
    String? id,
    bool? isActive,
    double? itemCount,
    double? itemsBought,
    Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater?
        lastUpdater,
    List<Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>?
        guest_users,
    double? progress,
    String? name,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<TRes>
      get creator =>
          CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator
              .stub(_res);

  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
          TRes>
      get lastUpdater =>
          CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater
              .stub(_res);

  guest_users(_fn) => _res;
}

class Subscription_SubscribeListUpdates_subscribeListUpdates_creator {
  Subscription_SubscribeListUpdates_subscribeListUpdates_creator({
    this.avatar,
    this.email,
    this.id,
    this.lastname,
    this.firstname,
    this.$__typename = 'Auth',
  });

  factory Subscription_SubscribeListUpdates_subscribeListUpdates_creator.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$email = json['email'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$firstname = json['firstname'];
    final l$$__typename = json['__typename'];
    return Subscription_SubscribeListUpdates_subscribeListUpdates_creator(
      avatar: (l$avatar as String?),
      email: (l$email as String?),
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      firstname: (l$firstname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? avatar;

  final String? email;

  final String? id;

  final String? lastname;

  final String? firstname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$avatar = avatar;
    _resultData['avatar'] = l$avatar;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastname = lastname;
    _resultData['lastname'] = l$lastname;
    final l$firstname = firstname;
    _resultData['firstname'] = l$firstname;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$avatar = avatar;
    final l$email = email;
    final l$id = id;
    final l$lastname = lastname;
    final l$firstname = firstname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$avatar,
      l$email,
      l$id,
      l$lastname,
      l$firstname,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription_SubscribeListUpdates_subscribeListUpdates_creator ||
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

extension UtilityExtension_Subscription_SubscribeListUpdates_subscribeListUpdates_creator
    on Subscription_SubscribeListUpdates_subscribeListUpdates_creator {
  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<
          Subscription_SubscribeListUpdates_subscribeListUpdates_creator>
      get copyWith =>
          CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<
    TRes> {
  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator(
    Subscription_SubscribeListUpdates_subscribeListUpdates_creator instance,
    TRes Function(
            Subscription_SubscribeListUpdates_subscribeListUpdates_creator)
        then,
  ) = _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_creator;

  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_creator;

  TRes call({
    String? avatar,
    String? email,
    String? id,
    String? lastname,
    String? firstname,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<
        TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<
            TRes> {
  _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_creator(
    this._instance,
    this._then,
  );

  final Subscription_SubscribeListUpdates_subscribeListUpdates_creator
      _instance;

  final TRes Function(
      Subscription_SubscribeListUpdates_subscribeListUpdates_creator) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? email = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? firstname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_SubscribeListUpdates_subscribeListUpdates_creator(
        avatar: avatar == _undefined ? _instance.avatar : (avatar as String?),
        email: email == _undefined ? _instance.email : (email as String?),
        id: id == _undefined ? _instance.id : (id as String?),
        lastname:
            lastname == _undefined ? _instance.lastname : (lastname as String?),
        firstname: firstname == _undefined
            ? _instance.firstname
            : (firstname as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<
        TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_creator<
            TRes> {
  _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_creator(
      this._res);

  TRes _res;

  call({
    String? avatar,
    String? email,
    String? id,
    String? lastname,
    String? firstname,
    String? $__typename,
  }) =>
      _res;
}

class Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater {
  Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater({
    this.email,
    this.avatar,
    this.firstname,
    this.id,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater.fromJson(
      Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$avatar = json['avatar'];
    final l$firstname = json['firstname'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater(
      email: (l$email as String?),
      avatar: (l$avatar as String?),
      firstname: (l$firstname as String?),
      id: (l$id as String?),
      lastname: (l$lastname as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? email;

  final String? avatar;

  final String? firstname;

  final String? id;

  final String? lastname;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$email = email;
    _resultData['email'] = l$email;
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
    final l$email = email;
    final l$avatar = avatar;
    final l$firstname = firstname;
    final l$id = id;
    final l$lastname = lastname;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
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
            is! Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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

extension UtilityExtension_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater
    on Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater {
  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
          Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater>
      get copyWith =>
          CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
    TRes> {
  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater(
    Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater instance,
    TRes Function(
            Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater)
        then,
  ) = _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater;

  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater;

  TRes call({
    String? email,
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
        TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
            TRes> {
  _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater(
    this._instance,
    this._then,
  );

  final Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater
      _instance;

  final TRes Function(
      Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater(
        email: email == _undefined ? _instance.email : (email as String?),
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

class _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
        TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater<
            TRes> {
  _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_lastUpdater(
      this._res);

  TRes _res;

  call({
    String? email,
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  }) =>
      _res;
}

class Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users {
  Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users({
    this.avatar,
    this.firstname,
    this.id,
    this.lastname,
    this.$__typename = 'Auth',
  });

  factory Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users.fromJson(
      Map<String, dynamic> json) {
    final l$avatar = json['avatar'];
    final l$firstname = json['firstname'];
    final l$id = json['id'];
    final l$lastname = json['lastname'];
    final l$$__typename = json['__typename'];
    return Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users(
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
            is! Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users ||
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

extension UtilityExtension_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users
    on Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users {
  CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
          Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users>
      get copyWith =>
          CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
    TRes> {
  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users(
    Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users instance,
    TRes Function(
            Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users)
        then,
  ) = _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users;

  factory CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users.stub(
          TRes res) =
      _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users;

  TRes call({
    String? avatar,
    String? firstname,
    String? id,
    String? lastname,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
        TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
            TRes> {
  _CopyWithImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users(
    this._instance,
    this._then,
  );

  final Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users
      _instance;

  final TRes Function(
      Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? lastname = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users(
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

class _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
        TRes>
    implements
        CopyWith_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users<
            TRes> {
  _CopyWithStubImpl_Subscription_SubscribeListUpdates_subscribeListUpdates_guest_users(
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
