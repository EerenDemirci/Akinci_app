// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Subscription_asss {
  factory Variables_Subscription_asss({
    required String listId,
    required String workspaceId,
  }) =>
      Variables_Subscription_asss._({
        r'listId': listId,
        r'workspaceId': workspaceId,
      });

  Variables_Subscription_asss._(this._$data);

  factory Variables_Subscription_asss.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Variables_Subscription_asss._(result$data);
  }

  Map<String, dynamic> _$data;

  String get listId => (_$data['listId'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listId = listId;
    result$data['listId'] = l$listId;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Variables_Subscription_asss<Variables_Subscription_asss>
      get copyWith => CopyWith_Variables_Subscription_asss(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Subscription_asss ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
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
    final l$listId = listId;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      l$listId,
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Variables_Subscription_asss<TRes> {
  factory CopyWith_Variables_Subscription_asss(
    Variables_Subscription_asss instance,
    TRes Function(Variables_Subscription_asss) then,
  ) = _CopyWithImpl_Variables_Subscription_asss;

  factory CopyWith_Variables_Subscription_asss.stub(TRes res) =
      _CopyWithStubImpl_Variables_Subscription_asss;

  TRes call({
    String? listId,
    String? workspaceId,
  });
}

class _CopyWithImpl_Variables_Subscription_asss<TRes>
    implements CopyWith_Variables_Subscription_asss<TRes> {
  _CopyWithImpl_Variables_Subscription_asss(
    this._instance,
    this._then,
  );

  final Variables_Subscription_asss _instance;

  final TRes Function(Variables_Subscription_asss) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listId = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Variables_Subscription_asss._({
        ..._instance._$data,
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Variables_Subscription_asss<TRes>
    implements CopyWith_Variables_Subscription_asss<TRes> {
  _CopyWithStubImpl_Variables_Subscription_asss(this._res);

  TRes _res;

  call({
    String? listId,
    String? workspaceId,
  }) =>
      _res;
}

class Subscription_asss {
  Subscription_asss({
    required this.getListItemUpdates,
    this.$__typename = 'Subscription',
  });

  factory Subscription_asss.fromJson(Map<String, dynamic> json) {
    final l$getListItemUpdates = json['getListItemUpdates'];
    final l$$__typename = json['__typename'];
    return Subscription_asss(
      getListItemUpdates: Subscription_asss_getListItemUpdates.fromJson(
          (l$getListItemUpdates as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Subscription_asss_getListItemUpdates getListItemUpdates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getListItemUpdates = getListItemUpdates;
    _resultData['getListItemUpdates'] = l$getListItemUpdates.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getListItemUpdates = getListItemUpdates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$getListItemUpdates,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription_asss || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getListItemUpdates = getListItemUpdates;
    final lOther$getListItemUpdates = other.getListItemUpdates;
    if (l$getListItemUpdates != lOther$getListItemUpdates) {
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

extension UtilityExtension_Subscription_asss on Subscription_asss {
  CopyWith_Subscription_asss<Subscription_asss> get copyWith =>
      CopyWith_Subscription_asss(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Subscription_asss<TRes> {
  factory CopyWith_Subscription_asss(
    Subscription_asss instance,
    TRes Function(Subscription_asss) then,
  ) = _CopyWithImpl_Subscription_asss;

  factory CopyWith_Subscription_asss.stub(TRes res) =
      _CopyWithStubImpl_Subscription_asss;

  TRes call({
    Subscription_asss_getListItemUpdates? getListItemUpdates,
    String? $__typename,
  });
  CopyWith_Subscription_asss_getListItemUpdates<TRes> get getListItemUpdates;
}

class _CopyWithImpl_Subscription_asss<TRes>
    implements CopyWith_Subscription_asss<TRes> {
  _CopyWithImpl_Subscription_asss(
    this._instance,
    this._then,
  );

  final Subscription_asss _instance;

  final TRes Function(Subscription_asss) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getListItemUpdates = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_asss(
        getListItemUpdates:
            getListItemUpdates == _undefined || getListItemUpdates == null
                ? _instance.getListItemUpdates
                : (getListItemUpdates as Subscription_asss_getListItemUpdates),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Subscription_asss_getListItemUpdates<TRes> get getListItemUpdates {
    final local$getListItemUpdates = _instance.getListItemUpdates;
    return CopyWith_Subscription_asss_getListItemUpdates(
        local$getListItemUpdates, (e) => call(getListItemUpdates: e));
  }
}

class _CopyWithStubImpl_Subscription_asss<TRes>
    implements CopyWith_Subscription_asss<TRes> {
  _CopyWithStubImpl_Subscription_asss(this._res);

  TRes _res;

  call({
    Subscription_asss_getListItemUpdates? getListItemUpdates,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Subscription_asss_getListItemUpdates<TRes> get getListItemUpdates =>
      CopyWith_Subscription_asss_getListItemUpdates.stub(_res);
}

const documentNodeSubscriptionasss = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.subscription,
    name: NameNode(value: 'asss'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'listId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'workspaceId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'getListItemUpdates'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'listId'),
            value: VariableNode(name: NameNode(value: 'listId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'workspaceId'),
            value: VariableNode(name: NameNode(value: 'workspaceId')),
          ),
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
Subscription_asss _parserFn_Subscription_asss(Map<String, dynamic> data) =>
    Subscription_asss.fromJson(data);

class Options_Subscription_asss
    extends graphql.SubscriptionOptions<Subscription_asss> {
  Options_Subscription_asss({
    String? operationName,
    required Variables_Subscription_asss variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription_asss? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeSubscriptionasss,
          parserFn: _parserFn_Subscription_asss,
        );
}

class WatchOptions_Subscription_asss
    extends graphql.WatchQueryOptions<Subscription_asss> {
  WatchOptions_Subscription_asss({
    String? operationName,
    required Variables_Subscription_asss variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription_asss? typedOptimisticResult,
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
          document: documentNodeSubscriptionasss,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Subscription_asss,
        );
}

class FetchMoreOptions_Subscription_asss extends graphql.FetchMoreOptions {
  FetchMoreOptions_Subscription_asss({
    required graphql.UpdateQuery updateQuery,
    required Variables_Subscription_asss variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeSubscriptionasss,
        );
}

extension ClientExtension_Subscription_asss on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription_asss>> subscribe_asss(
          Options_Subscription_asss options) =>
      this.subscribe(options);
  graphql.ObservableQuery<Subscription_asss> watchSubscription_asss(
          WatchOptions_Subscription_asss options) =>
      this.watchQuery(options);
}

graphql.QueryResult<Subscription_asss> useSubscription_asss(
        Options_Subscription_asss options) =>
    graphql_flutter.useSubscription(options);

class Subscription_asss_Widget
    extends graphql_flutter.Subscription<Subscription_asss> {
  Subscription_asss_Widget({
    widgets.Key? key,
    required Options_Subscription_asss options,
    required graphql_flutter.SubscriptionBuilder<Subscription_asss> builder,
    graphql_flutter.OnSubscriptionResult<Subscription_asss>?
        onSubscriptionResult,
  }) : super(
          key: key,
          options: options,
          builder: builder,
          onSubscriptionResult: onSubscriptionResult,
        );
}

class Subscription_asss_getListItemUpdates {
  Subscription_asss_getListItemUpdates({
    required this.id,
    this.$__typename = 'ListItemWebsocketResponse',
  });

  factory Subscription_asss_getListItemUpdates.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Subscription_asss_getListItemUpdates(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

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
    if (other is! Subscription_asss_getListItemUpdates ||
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

extension UtilityExtension_Subscription_asss_getListItemUpdates
    on Subscription_asss_getListItemUpdates {
  CopyWith_Subscription_asss_getListItemUpdates<
          Subscription_asss_getListItemUpdates>
      get copyWith => CopyWith_Subscription_asss_getListItemUpdates(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Subscription_asss_getListItemUpdates<TRes> {
  factory CopyWith_Subscription_asss_getListItemUpdates(
    Subscription_asss_getListItemUpdates instance,
    TRes Function(Subscription_asss_getListItemUpdates) then,
  ) = _CopyWithImpl_Subscription_asss_getListItemUpdates;

  factory CopyWith_Subscription_asss_getListItemUpdates.stub(TRes res) =
      _CopyWithStubImpl_Subscription_asss_getListItemUpdates;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Subscription_asss_getListItemUpdates<TRes>
    implements CopyWith_Subscription_asss_getListItemUpdates<TRes> {
  _CopyWithImpl_Subscription_asss_getListItemUpdates(
    this._instance,
    this._then,
  );

  final Subscription_asss_getListItemUpdates _instance;

  final TRes Function(Subscription_asss_getListItemUpdates) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Subscription_asss_getListItemUpdates(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Subscription_asss_getListItemUpdates<TRes>
    implements CopyWith_Subscription_asss_getListItemUpdates<TRes> {
  _CopyWithStubImpl_Subscription_asss_getListItemUpdates(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
