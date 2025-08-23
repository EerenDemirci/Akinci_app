// ignore_for_file: type=lint
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_ChangeUserPrefferedLanguage {
  factory Variables_Mutation_ChangeUserPrefferedLanguage(
          {required String langCode}) =>
      Variables_Mutation_ChangeUserPrefferedLanguage._({
        r'langCode': langCode,
      });

  Variables_Mutation_ChangeUserPrefferedLanguage._(this._$data);

  factory Variables_Mutation_ChangeUserPrefferedLanguage.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$langCode = data['langCode'];
    result$data['langCode'] = (l$langCode as String);
    return Variables_Mutation_ChangeUserPrefferedLanguage._(result$data);
  }

  Map<String, dynamic> _$data;

  String get langCode => (_$data['langCode'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$langCode = langCode;
    result$data['langCode'] = l$langCode;
    return result$data;
  }

  CopyWith_Variables_Mutation_ChangeUserPrefferedLanguage<
          Variables_Mutation_ChangeUserPrefferedLanguage>
      get copyWith => CopyWith_Variables_Mutation_ChangeUserPrefferedLanguage(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_ChangeUserPrefferedLanguage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$langCode = langCode;
    final lOther$langCode = other.langCode;
    if (l$langCode != lOther$langCode) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$langCode = langCode;
    return Object.hashAll([l$langCode]);
  }
}

abstract class CopyWith_Variables_Mutation_ChangeUserPrefferedLanguage<TRes> {
  factory CopyWith_Variables_Mutation_ChangeUserPrefferedLanguage(
    Variables_Mutation_ChangeUserPrefferedLanguage instance,
    TRes Function(Variables_Mutation_ChangeUserPrefferedLanguage) then,
  ) = _CopyWithImpl_Variables_Mutation_ChangeUserPrefferedLanguage;

  factory CopyWith_Variables_Mutation_ChangeUserPrefferedLanguage.stub(
          TRes res) =
      _CopyWithStubImpl_Variables_Mutation_ChangeUserPrefferedLanguage;

  TRes call({String? langCode});
}

class _CopyWithImpl_Variables_Mutation_ChangeUserPrefferedLanguage<TRes>
    implements CopyWith_Variables_Mutation_ChangeUserPrefferedLanguage<TRes> {
  _CopyWithImpl_Variables_Mutation_ChangeUserPrefferedLanguage(
    this._instance,
    this._then,
  );

  final Variables_Mutation_ChangeUserPrefferedLanguage _instance;

  final TRes Function(Variables_Mutation_ChangeUserPrefferedLanguage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? langCode = _undefined}) =>
      _then(Variables_Mutation_ChangeUserPrefferedLanguage._({
        ..._instance._$data,
        if (langCode != _undefined && langCode != null)
          'langCode': (langCode as String),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_ChangeUserPrefferedLanguage<TRes>
    implements CopyWith_Variables_Mutation_ChangeUserPrefferedLanguage<TRes> {
  _CopyWithStubImpl_Variables_Mutation_ChangeUserPrefferedLanguage(this._res);

  TRes _res;

  call({String? langCode}) => _res;
}

class Mutation_ChangeUserPrefferedLanguage {
  Mutation_ChangeUserPrefferedLanguage({
    required this.changeUserPrefferedLanguage,
    this.$__typename = 'Mutation',
  });

  factory Mutation_ChangeUserPrefferedLanguage.fromJson(
      Map<String, dynamic> json) {
    final l$changeUserPrefferedLanguage = json['changeUserPrefferedLanguage'];
    final l$$__typename = json['__typename'];
    return Mutation_ChangeUserPrefferedLanguage(
      changeUserPrefferedLanguage: (l$changeUserPrefferedLanguage as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool changeUserPrefferedLanguage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$changeUserPrefferedLanguage = changeUserPrefferedLanguage;
    _resultData['changeUserPrefferedLanguage'] = l$changeUserPrefferedLanguage;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$changeUserPrefferedLanguage = changeUserPrefferedLanguage;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$changeUserPrefferedLanguage,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_ChangeUserPrefferedLanguage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$changeUserPrefferedLanguage = changeUserPrefferedLanguage;
    final lOther$changeUserPrefferedLanguage =
        other.changeUserPrefferedLanguage;
    if (l$changeUserPrefferedLanguage != lOther$changeUserPrefferedLanguage) {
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

extension UtilityExtension_Mutation_ChangeUserPrefferedLanguage
    on Mutation_ChangeUserPrefferedLanguage {
  CopyWith_Mutation_ChangeUserPrefferedLanguage<
          Mutation_ChangeUserPrefferedLanguage>
      get copyWith => CopyWith_Mutation_ChangeUserPrefferedLanguage(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_ChangeUserPrefferedLanguage<TRes> {
  factory CopyWith_Mutation_ChangeUserPrefferedLanguage(
    Mutation_ChangeUserPrefferedLanguage instance,
    TRes Function(Mutation_ChangeUserPrefferedLanguage) then,
  ) = _CopyWithImpl_Mutation_ChangeUserPrefferedLanguage;

  factory CopyWith_Mutation_ChangeUserPrefferedLanguage.stub(TRes res) =
      _CopyWithStubImpl_Mutation_ChangeUserPrefferedLanguage;

  TRes call({
    bool? changeUserPrefferedLanguage,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_ChangeUserPrefferedLanguage<TRes>
    implements CopyWith_Mutation_ChangeUserPrefferedLanguage<TRes> {
  _CopyWithImpl_Mutation_ChangeUserPrefferedLanguage(
    this._instance,
    this._then,
  );

  final Mutation_ChangeUserPrefferedLanguage _instance;

  final TRes Function(Mutation_ChangeUserPrefferedLanguage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? changeUserPrefferedLanguage = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_ChangeUserPrefferedLanguage(
        changeUserPrefferedLanguage:
            changeUserPrefferedLanguage == _undefined ||
                    changeUserPrefferedLanguage == null
                ? _instance.changeUserPrefferedLanguage
                : (changeUserPrefferedLanguage as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_ChangeUserPrefferedLanguage<TRes>
    implements CopyWith_Mutation_ChangeUserPrefferedLanguage<TRes> {
  _CopyWithStubImpl_Mutation_ChangeUserPrefferedLanguage(this._res);

  TRes _res;

  call({
    bool? changeUserPrefferedLanguage,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationChangeUserPrefferedLanguage =
    DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'ChangeUserPrefferedLanguage'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'langCode')),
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
        name: NameNode(value: 'changeUserPrefferedLanguage'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'langCode'),
            value: VariableNode(name: NameNode(value: 'langCode')),
          )
        ],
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
]);
Mutation_ChangeUserPrefferedLanguage
    _parserFn_Mutation_ChangeUserPrefferedLanguage(Map<String, dynamic> data) =>
        Mutation_ChangeUserPrefferedLanguage.fromJson(data);
typedef OnMutationCompleted_Mutation_ChangeUserPrefferedLanguage
    = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_ChangeUserPrefferedLanguage?,
);

class Options_Mutation_ChangeUserPrefferedLanguage
    extends graphql.MutationOptions<Mutation_ChangeUserPrefferedLanguage> {
  Options_Mutation_ChangeUserPrefferedLanguage({
    String? operationName,
    required Variables_Mutation_ChangeUserPrefferedLanguage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_ChangeUserPrefferedLanguage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_ChangeUserPrefferedLanguage? onCompleted,
    graphql.OnMutationUpdate<Mutation_ChangeUserPrefferedLanguage>? update,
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
                        : _parserFn_Mutation_ChangeUserPrefferedLanguage(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationChangeUserPrefferedLanguage,
          parserFn: _parserFn_Mutation_ChangeUserPrefferedLanguage,
        );

  final OnMutationCompleted_Mutation_ChangeUserPrefferedLanguage?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_ChangeUserPrefferedLanguage
    extends graphql.WatchQueryOptions<Mutation_ChangeUserPrefferedLanguage> {
  WatchOptions_Mutation_ChangeUserPrefferedLanguage({
    String? operationName,
    required Variables_Mutation_ChangeUserPrefferedLanguage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_ChangeUserPrefferedLanguage? typedOptimisticResult,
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
          document: documentNodeMutationChangeUserPrefferedLanguage,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_ChangeUserPrefferedLanguage,
        );
}

extension ClientExtension_Mutation_ChangeUserPrefferedLanguage
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_ChangeUserPrefferedLanguage>>
      mutate_ChangeUserPrefferedLanguage(
              Options_Mutation_ChangeUserPrefferedLanguage options) async =>
          await this.mutate(options);
  graphql.ObservableQuery<Mutation_ChangeUserPrefferedLanguage>
      watchMutation_ChangeUserPrefferedLanguage(
              WatchOptions_Mutation_ChangeUserPrefferedLanguage options) =>
          this.watchMutation(options);
}

class Mutation_ChangeUserPrefferedLanguage_HookResult {
  Mutation_ChangeUserPrefferedLanguage_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_ChangeUserPrefferedLanguage runMutation;

  final graphql.QueryResult<Mutation_ChangeUserPrefferedLanguage> result;
}

Mutation_ChangeUserPrefferedLanguage_HookResult
    useMutation_ChangeUserPrefferedLanguage(
        [WidgetOptions_Mutation_ChangeUserPrefferedLanguage? options]) {
  final result = graphql_flutter.useMutation(
      options ?? WidgetOptions_Mutation_ChangeUserPrefferedLanguage());
  return Mutation_ChangeUserPrefferedLanguage_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_ChangeUserPrefferedLanguage>
    useWatchMutation_ChangeUserPrefferedLanguage(
            WatchOptions_Mutation_ChangeUserPrefferedLanguage options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_ChangeUserPrefferedLanguage
    extends graphql.MutationOptions<Mutation_ChangeUserPrefferedLanguage> {
  WidgetOptions_Mutation_ChangeUserPrefferedLanguage({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_ChangeUserPrefferedLanguage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_ChangeUserPrefferedLanguage? onCompleted,
    graphql.OnMutationUpdate<Mutation_ChangeUserPrefferedLanguage>? update,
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
                        : _parserFn_Mutation_ChangeUserPrefferedLanguage(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationChangeUserPrefferedLanguage,
          parserFn: _parserFn_Mutation_ChangeUserPrefferedLanguage,
        );

  final OnMutationCompleted_Mutation_ChangeUserPrefferedLanguage?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_ChangeUserPrefferedLanguage
    = graphql.MultiSourceResult<Mutation_ChangeUserPrefferedLanguage> Function(
  Variables_Mutation_ChangeUserPrefferedLanguage, {
  Object? optimisticResult,
  Mutation_ChangeUserPrefferedLanguage? typedOptimisticResult,
});
typedef Builder_Mutation_ChangeUserPrefferedLanguage = widgets.Widget Function(
  RunMutation_Mutation_ChangeUserPrefferedLanguage,
  graphql.QueryResult<Mutation_ChangeUserPrefferedLanguage>?,
);

class Mutation_ChangeUserPrefferedLanguage_Widget
    extends graphql_flutter.Mutation<Mutation_ChangeUserPrefferedLanguage> {
  Mutation_ChangeUserPrefferedLanguage_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_ChangeUserPrefferedLanguage? options,
    required Builder_Mutation_ChangeUserPrefferedLanguage builder,
  }) : super(
          key: key,
          options:
              options ?? WidgetOptions_Mutation_ChangeUserPrefferedLanguage(),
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
