// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_MobileRegister {
  factory Variables_Mutation_MobileRegister(
          {required Input_MobileRegisterDto registerDto}) =>
      Variables_Mutation_MobileRegister._({
        r'registerDto': registerDto,
      });

  Variables_Mutation_MobileRegister._(this._$data);

  factory Variables_Mutation_MobileRegister.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$registerDto = data['registerDto'];
    result$data['registerDto'] = Input_MobileRegisterDto.fromJson(
        (l$registerDto as Map<String, dynamic>));
    return Variables_Mutation_MobileRegister._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_MobileRegisterDto get registerDto =>
      (_$data['registerDto'] as Input_MobileRegisterDto);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$registerDto = registerDto;
    result$data['registerDto'] = l$registerDto.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_MobileRegister<Variables_Mutation_MobileRegister>
      get copyWith => CopyWith_Variables_Mutation_MobileRegister(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_MobileRegister ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$registerDto = registerDto;
    final lOther$registerDto = other.registerDto;
    if (l$registerDto != lOther$registerDto) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$registerDto = registerDto;
    return Object.hashAll([l$registerDto]);
  }
}

abstract class CopyWith_Variables_Mutation_MobileRegister<TRes> {
  factory CopyWith_Variables_Mutation_MobileRegister(
    Variables_Mutation_MobileRegister instance,
    TRes Function(Variables_Mutation_MobileRegister) then,
  ) = _CopyWithImpl_Variables_Mutation_MobileRegister;

  factory CopyWith_Variables_Mutation_MobileRegister.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_MobileRegister;

  TRes call({Input_MobileRegisterDto? registerDto});
}

class _CopyWithImpl_Variables_Mutation_MobileRegister<TRes>
    implements CopyWith_Variables_Mutation_MobileRegister<TRes> {
  _CopyWithImpl_Variables_Mutation_MobileRegister(
    this._instance,
    this._then,
  );

  final Variables_Mutation_MobileRegister _instance;

  final TRes Function(Variables_Mutation_MobileRegister) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? registerDto = _undefined}) =>
      _then(Variables_Mutation_MobileRegister._({
        ..._instance._$data,
        if (registerDto != _undefined && registerDto != null)
          'registerDto': (registerDto as Input_MobileRegisterDto),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_MobileRegister<TRes>
    implements CopyWith_Variables_Mutation_MobileRegister<TRes> {
  _CopyWithStubImpl_Variables_Mutation_MobileRegister(this._res);

  TRes _res;

  call({Input_MobileRegisterDto? registerDto}) => _res;
}

class Mutation_MobileRegister {
  Mutation_MobileRegister({
    required this.mobileRegister,
    this.$__typename = 'Mutation',
  });

  factory Mutation_MobileRegister.fromJson(Map<String, dynamic> json) {
    final l$mobileRegister = json['mobileRegister'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileRegister(
      mobileRegister: Mutation_MobileRegister_mobileRegister.fromJson(
          (l$mobileRegister as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_MobileRegister_mobileRegister mobileRegister;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$mobileRegister = mobileRegister;
    _resultData['mobileRegister'] = l$mobileRegister.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$mobileRegister = mobileRegister;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$mobileRegister,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileRegister || runtimeType != other.runtimeType) {
      return false;
    }
    final l$mobileRegister = mobileRegister;
    final lOther$mobileRegister = other.mobileRegister;
    if (l$mobileRegister != lOther$mobileRegister) {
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

extension UtilityExtension_Mutation_MobileRegister on Mutation_MobileRegister {
  CopyWith_Mutation_MobileRegister<Mutation_MobileRegister> get copyWith =>
      CopyWith_Mutation_MobileRegister(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_MobileRegister<TRes> {
  factory CopyWith_Mutation_MobileRegister(
    Mutation_MobileRegister instance,
    TRes Function(Mutation_MobileRegister) then,
  ) = _CopyWithImpl_Mutation_MobileRegister;

  factory CopyWith_Mutation_MobileRegister.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileRegister;

  TRes call({
    Mutation_MobileRegister_mobileRegister? mobileRegister,
    String? $__typename,
  });
  CopyWith_Mutation_MobileRegister_mobileRegister<TRes> get mobileRegister;
}

class _CopyWithImpl_Mutation_MobileRegister<TRes>
    implements CopyWith_Mutation_MobileRegister<TRes> {
  _CopyWithImpl_Mutation_MobileRegister(
    this._instance,
    this._then,
  );

  final Mutation_MobileRegister _instance;

  final TRes Function(Mutation_MobileRegister) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? mobileRegister = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileRegister(
        mobileRegister: mobileRegister == _undefined || mobileRegister == null
            ? _instance.mobileRegister
            : (mobileRegister as Mutation_MobileRegister_mobileRegister),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_MobileRegister_mobileRegister<TRes> get mobileRegister {
    final local$mobileRegister = _instance.mobileRegister;
    return CopyWith_Mutation_MobileRegister_mobileRegister(
        local$mobileRegister, (e) => call(mobileRegister: e));
  }
}

class _CopyWithStubImpl_Mutation_MobileRegister<TRes>
    implements CopyWith_Mutation_MobileRegister<TRes> {
  _CopyWithStubImpl_Mutation_MobileRegister(this._res);

  TRes _res;

  call({
    Mutation_MobileRegister_mobileRegister? mobileRegister,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_MobileRegister_mobileRegister<TRes> get mobileRegister =>
      CopyWith_Mutation_MobileRegister_mobileRegister.stub(_res);
}

const documentNodeMutationMobileRegister = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'MobileRegister'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'registerDto')),
        type: NamedTypeNode(
          name: NameNode(value: 'MobileRegisterDto'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'mobileRegister'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'registerDto'),
            value: VariableNode(name: NameNode(value: 'registerDto')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'message'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'success'),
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
Mutation_MobileRegister _parserFn_Mutation_MobileRegister(
        Map<String, dynamic> data) =>
    Mutation_MobileRegister.fromJson(data);
typedef OnMutationCompleted_Mutation_MobileRegister = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_MobileRegister?,
);

class Options_Mutation_MobileRegister
    extends graphql.MutationOptions<Mutation_MobileRegister> {
  Options_Mutation_MobileRegister({
    String? operationName,
    required Variables_Mutation_MobileRegister variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileRegister? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileRegister? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileRegister>? update,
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
                        : _parserFn_Mutation_MobileRegister(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileRegister,
          parserFn: _parserFn_Mutation_MobileRegister,
        );

  final OnMutationCompleted_Mutation_MobileRegister? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_MobileRegister
    extends graphql.WatchQueryOptions<Mutation_MobileRegister> {
  WatchOptions_Mutation_MobileRegister({
    String? operationName,
    required Variables_Mutation_MobileRegister variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileRegister? typedOptimisticResult,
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
          document: documentNodeMutationMobileRegister,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_MobileRegister,
        );
}

extension ClientExtension_Mutation_MobileRegister on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_MobileRegister>> mutate_MobileRegister(
          Options_Mutation_MobileRegister options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_MobileRegister> watchMutation_MobileRegister(
          WatchOptions_Mutation_MobileRegister options) =>
      this.watchMutation(options);
}

class Mutation_MobileRegister_HookResult {
  Mutation_MobileRegister_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_MobileRegister runMutation;

  final graphql.QueryResult<Mutation_MobileRegister> result;
}

Mutation_MobileRegister_HookResult useMutation_MobileRegister(
    [WidgetOptions_Mutation_MobileRegister? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_MobileRegister());
  return Mutation_MobileRegister_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_MobileRegister>
    useWatchMutation_MobileRegister(
            WatchOptions_Mutation_MobileRegister options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_MobileRegister
    extends graphql.MutationOptions<Mutation_MobileRegister> {
  WidgetOptions_Mutation_MobileRegister({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_MobileRegister? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_MobileRegister? onCompleted,
    graphql.OnMutationUpdate<Mutation_MobileRegister>? update,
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
                        : _parserFn_Mutation_MobileRegister(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationMobileRegister,
          parserFn: _parserFn_Mutation_MobileRegister,
        );

  final OnMutationCompleted_Mutation_MobileRegister? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_MobileRegister
    = graphql.MultiSourceResult<Mutation_MobileRegister> Function(
  Variables_Mutation_MobileRegister, {
  Object? optimisticResult,
  Mutation_MobileRegister? typedOptimisticResult,
});
typedef Builder_Mutation_MobileRegister = widgets.Widget Function(
  RunMutation_Mutation_MobileRegister,
  graphql.QueryResult<Mutation_MobileRegister>?,
);

class Mutation_MobileRegister_Widget
    extends graphql_flutter.Mutation<Mutation_MobileRegister> {
  Mutation_MobileRegister_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_MobileRegister? options,
    required Builder_Mutation_MobileRegister builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_MobileRegister(),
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

class Mutation_MobileRegister_mobileRegister {
  Mutation_MobileRegister_mobileRegister({
    required this.message,
    required this.success,
    this.$__typename = 'ReturnMessage',
  });

  factory Mutation_MobileRegister_mobileRegister.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation_MobileRegister_mobileRegister(
      message: (l$message as String),
      success: (l$success as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$success = success;
    _resultData['success'] = l$success;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$message,
      l$success,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_MobileRegister_mobileRegister ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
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

extension UtilityExtension_Mutation_MobileRegister_mobileRegister
    on Mutation_MobileRegister_mobileRegister {
  CopyWith_Mutation_MobileRegister_mobileRegister<
          Mutation_MobileRegister_mobileRegister>
      get copyWith => CopyWith_Mutation_MobileRegister_mobileRegister(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_MobileRegister_mobileRegister<TRes> {
  factory CopyWith_Mutation_MobileRegister_mobileRegister(
    Mutation_MobileRegister_mobileRegister instance,
    TRes Function(Mutation_MobileRegister_mobileRegister) then,
  ) = _CopyWithImpl_Mutation_MobileRegister_mobileRegister;

  factory CopyWith_Mutation_MobileRegister_mobileRegister.stub(TRes res) =
      _CopyWithStubImpl_Mutation_MobileRegister_mobileRegister;

  TRes call({
    String? message,
    bool? success,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_MobileRegister_mobileRegister<TRes>
    implements CopyWith_Mutation_MobileRegister_mobileRegister<TRes> {
  _CopyWithImpl_Mutation_MobileRegister_mobileRegister(
    this._instance,
    this._then,
  );

  final Mutation_MobileRegister_mobileRegister _instance;

  final TRes Function(Mutation_MobileRegister_mobileRegister) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_MobileRegister_mobileRegister(
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        success: success == _undefined || success == null
            ? _instance.success
            : (success as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_MobileRegister_mobileRegister<TRes>
    implements CopyWith_Mutation_MobileRegister_mobileRegister<TRes> {
  _CopyWithStubImpl_Mutation_MobileRegister_mobileRegister(this._res);

  TRes _res;

  call({
    String? message,
    bool? success,
    String? $__typename,
  }) =>
      _res;
}
