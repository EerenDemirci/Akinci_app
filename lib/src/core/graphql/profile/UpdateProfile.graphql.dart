// ignore_for_file: type=lint
import '../scheme.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables_Mutation_UpdateProfile {
  factory Variables_Mutation_UpdateProfile({
    required bool changeAvatar,
    required Input_updateProfileDto updateProfileInput,
  }) =>
      Variables_Mutation_UpdateProfile._({
        r'changeAvatar': changeAvatar,
        r'updateProfileInput': updateProfileInput,
      });

  Variables_Mutation_UpdateProfile._(this._$data);

  factory Variables_Mutation_UpdateProfile.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$changeAvatar = data['changeAvatar'];
    result$data['changeAvatar'] = (l$changeAvatar as bool);
    final l$updateProfileInput = data['updateProfileInput'];
    result$data['updateProfileInput'] = Input_updateProfileDto.fromJson(
        (l$updateProfileInput as Map<String, dynamic>));
    return Variables_Mutation_UpdateProfile._(result$data);
  }

  Map<String, dynamic> _$data;

  bool get changeAvatar => (_$data['changeAvatar'] as bool);

  Input_updateProfileDto get updateProfileInput =>
      (_$data['updateProfileInput'] as Input_updateProfileDto);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$changeAvatar = changeAvatar;
    result$data['changeAvatar'] = l$changeAvatar;
    final l$updateProfileInput = updateProfileInput;
    result$data['updateProfileInput'] = l$updateProfileInput.toJson();
    return result$data;
  }

  CopyWith_Variables_Mutation_UpdateProfile<Variables_Mutation_UpdateProfile>
      get copyWith => CopyWith_Variables_Mutation_UpdateProfile(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables_Mutation_UpdateProfile ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$changeAvatar = changeAvatar;
    final lOther$changeAvatar = other.changeAvatar;
    if (l$changeAvatar != lOther$changeAvatar) {
      return false;
    }
    final l$updateProfileInput = updateProfileInput;
    final lOther$updateProfileInput = other.updateProfileInput;
    if (l$updateProfileInput != lOther$updateProfileInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$changeAvatar = changeAvatar;
    final l$updateProfileInput = updateProfileInput;
    return Object.hashAll([
      l$changeAvatar,
      l$updateProfileInput,
    ]);
  }
}

abstract class CopyWith_Variables_Mutation_UpdateProfile<TRes> {
  factory CopyWith_Variables_Mutation_UpdateProfile(
    Variables_Mutation_UpdateProfile instance,
    TRes Function(Variables_Mutation_UpdateProfile) then,
  ) = _CopyWithImpl_Variables_Mutation_UpdateProfile;

  factory CopyWith_Variables_Mutation_UpdateProfile.stub(TRes res) =
      _CopyWithStubImpl_Variables_Mutation_UpdateProfile;

  TRes call({
    bool? changeAvatar,
    Input_updateProfileDto? updateProfileInput,
  });
}

class _CopyWithImpl_Variables_Mutation_UpdateProfile<TRes>
    implements CopyWith_Variables_Mutation_UpdateProfile<TRes> {
  _CopyWithImpl_Variables_Mutation_UpdateProfile(
    this._instance,
    this._then,
  );

  final Variables_Mutation_UpdateProfile _instance;

  final TRes Function(Variables_Mutation_UpdateProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? changeAvatar = _undefined,
    Object? updateProfileInput = _undefined,
  }) =>
      _then(Variables_Mutation_UpdateProfile._({
        ..._instance._$data,
        if (changeAvatar != _undefined && changeAvatar != null)
          'changeAvatar': (changeAvatar as bool),
        if (updateProfileInput != _undefined && updateProfileInput != null)
          'updateProfileInput': (updateProfileInput as Input_updateProfileDto),
      }));
}

class _CopyWithStubImpl_Variables_Mutation_UpdateProfile<TRes>
    implements CopyWith_Variables_Mutation_UpdateProfile<TRes> {
  _CopyWithStubImpl_Variables_Mutation_UpdateProfile(this._res);

  TRes _res;

  call({
    bool? changeAvatar,
    Input_updateProfileDto? updateProfileInput,
  }) =>
      _res;
}

class Mutation_UpdateProfile {
  Mutation_UpdateProfile({
    required this.updateProfile,
    this.$__typename = 'Mutation',
  });

  factory Mutation_UpdateProfile.fromJson(Map<String, dynamic> json) {
    final l$updateProfile = json['updateProfile'];
    final l$$__typename = json['__typename'];
    return Mutation_UpdateProfile(
      updateProfile: Mutation_UpdateProfile_updateProfile.fromJson(
          (l$updateProfile as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation_UpdateProfile_updateProfile updateProfile;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updateProfile = updateProfile;
    _resultData['updateProfile'] = l$updateProfile.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updateProfile = updateProfile;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$updateProfile,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation_UpdateProfile || runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateProfile = updateProfile;
    final lOther$updateProfile = other.updateProfile;
    if (l$updateProfile != lOther$updateProfile) {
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

extension UtilityExtension_Mutation_UpdateProfile on Mutation_UpdateProfile {
  CopyWith_Mutation_UpdateProfile<Mutation_UpdateProfile> get copyWith =>
      CopyWith_Mutation_UpdateProfile(
        this,
        (i) => i,
      );
}

abstract class CopyWith_Mutation_UpdateProfile<TRes> {
  factory CopyWith_Mutation_UpdateProfile(
    Mutation_UpdateProfile instance,
    TRes Function(Mutation_UpdateProfile) then,
  ) = _CopyWithImpl_Mutation_UpdateProfile;

  factory CopyWith_Mutation_UpdateProfile.stub(TRes res) =
      _CopyWithStubImpl_Mutation_UpdateProfile;

  TRes call({
    Mutation_UpdateProfile_updateProfile? updateProfile,
    String? $__typename,
  });
  CopyWith_Mutation_UpdateProfile_updateProfile<TRes> get updateProfile;
}

class _CopyWithImpl_Mutation_UpdateProfile<TRes>
    implements CopyWith_Mutation_UpdateProfile<TRes> {
  _CopyWithImpl_Mutation_UpdateProfile(
    this._instance,
    this._then,
  );

  final Mutation_UpdateProfile _instance;

  final TRes Function(Mutation_UpdateProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateProfile = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_UpdateProfile(
        updateProfile: updateProfile == _undefined || updateProfile == null
            ? _instance.updateProfile
            : (updateProfile as Mutation_UpdateProfile_updateProfile),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith_Mutation_UpdateProfile_updateProfile<TRes> get updateProfile {
    final local$updateProfile = _instance.updateProfile;
    return CopyWith_Mutation_UpdateProfile_updateProfile(
        local$updateProfile, (e) => call(updateProfile: e));
  }
}

class _CopyWithStubImpl_Mutation_UpdateProfile<TRes>
    implements CopyWith_Mutation_UpdateProfile<TRes> {
  _CopyWithStubImpl_Mutation_UpdateProfile(this._res);

  TRes _res;

  call({
    Mutation_UpdateProfile_updateProfile? updateProfile,
    String? $__typename,
  }) =>
      _res;

  CopyWith_Mutation_UpdateProfile_updateProfile<TRes> get updateProfile =>
      CopyWith_Mutation_UpdateProfile_updateProfile.stub(_res);
}

const documentNodeMutationUpdateProfile = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'UpdateProfile'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'changeAvatar')),
        type: NamedTypeNode(
          name: NameNode(value: 'Boolean'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'updateProfileInput')),
        type: NamedTypeNode(
          name: NameNode(value: 'updateProfileDto'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'updateProfile'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'changeAvatar'),
            value: VariableNode(name: NameNode(value: 'changeAvatar')),
          ),
          ArgumentNode(
            name: NameNode(value: 'updateProfileInput'),
            value: VariableNode(name: NameNode(value: 'updateProfileInput')),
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
Mutation_UpdateProfile _parserFn_Mutation_UpdateProfile(
        Map<String, dynamic> data) =>
    Mutation_UpdateProfile.fromJson(data);
typedef OnMutationCompleted_Mutation_UpdateProfile = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation_UpdateProfile?,
);

class Options_Mutation_UpdateProfile
    extends graphql.MutationOptions<Mutation_UpdateProfile> {
  Options_Mutation_UpdateProfile({
    String? operationName,
    required Variables_Mutation_UpdateProfile variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_UpdateProfile? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_UpdateProfile? onCompleted,
    graphql.OnMutationUpdate<Mutation_UpdateProfile>? update,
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
                        : _parserFn_Mutation_UpdateProfile(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationUpdateProfile,
          parserFn: _parserFn_Mutation_UpdateProfile,
        );

  final OnMutationCompleted_Mutation_UpdateProfile? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions_Mutation_UpdateProfile
    extends graphql.WatchQueryOptions<Mutation_UpdateProfile> {
  WatchOptions_Mutation_UpdateProfile({
    String? operationName,
    required Variables_Mutation_UpdateProfile variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_UpdateProfile? typedOptimisticResult,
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
          document: documentNodeMutationUpdateProfile,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn_Mutation_UpdateProfile,
        );
}

extension ClientExtension_Mutation_UpdateProfile on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation_UpdateProfile>> mutate_UpdateProfile(
          Options_Mutation_UpdateProfile options) async =>
      await this.mutate(options);
  graphql.ObservableQuery<Mutation_UpdateProfile> watchMutation_UpdateProfile(
          WatchOptions_Mutation_UpdateProfile options) =>
      this.watchMutation(options);
}

class Mutation_UpdateProfile_HookResult {
  Mutation_UpdateProfile_HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation_Mutation_UpdateProfile runMutation;

  final graphql.QueryResult<Mutation_UpdateProfile> result;
}

Mutation_UpdateProfile_HookResult useMutation_UpdateProfile(
    [WidgetOptions_Mutation_UpdateProfile? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions_Mutation_UpdateProfile());
  return Mutation_UpdateProfile_HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation_UpdateProfile> useWatchMutation_UpdateProfile(
        WatchOptions_Mutation_UpdateProfile options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions_Mutation_UpdateProfile
    extends graphql.MutationOptions<Mutation_UpdateProfile> {
  WidgetOptions_Mutation_UpdateProfile({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation_UpdateProfile? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted_Mutation_UpdateProfile? onCompleted,
    graphql.OnMutationUpdate<Mutation_UpdateProfile>? update,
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
                        : _parserFn_Mutation_UpdateProfile(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationUpdateProfile,
          parserFn: _parserFn_Mutation_UpdateProfile,
        );

  final OnMutationCompleted_Mutation_UpdateProfile? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation_Mutation_UpdateProfile
    = graphql.MultiSourceResult<Mutation_UpdateProfile> Function(
  Variables_Mutation_UpdateProfile, {
  Object? optimisticResult,
  Mutation_UpdateProfile? typedOptimisticResult,
});
typedef Builder_Mutation_UpdateProfile = widgets.Widget Function(
  RunMutation_Mutation_UpdateProfile,
  graphql.QueryResult<Mutation_UpdateProfile>?,
);

class Mutation_UpdateProfile_Widget
    extends graphql_flutter.Mutation<Mutation_UpdateProfile> {
  Mutation_UpdateProfile_Widget({
    widgets.Key? key,
    WidgetOptions_Mutation_UpdateProfile? options,
    required Builder_Mutation_UpdateProfile builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions_Mutation_UpdateProfile(),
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

class Mutation_UpdateProfile_updateProfile {
  Mutation_UpdateProfile_updateProfile({
    this.id,
    this.$__typename = 'UserData',
  });

  factory Mutation_UpdateProfile_updateProfile.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation_UpdateProfile_updateProfile(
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
    if (other is! Mutation_UpdateProfile_updateProfile ||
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

extension UtilityExtension_Mutation_UpdateProfile_updateProfile
    on Mutation_UpdateProfile_updateProfile {
  CopyWith_Mutation_UpdateProfile_updateProfile<
          Mutation_UpdateProfile_updateProfile>
      get copyWith => CopyWith_Mutation_UpdateProfile_updateProfile(
            this,
            (i) => i,
          );
}

abstract class CopyWith_Mutation_UpdateProfile_updateProfile<TRes> {
  factory CopyWith_Mutation_UpdateProfile_updateProfile(
    Mutation_UpdateProfile_updateProfile instance,
    TRes Function(Mutation_UpdateProfile_updateProfile) then,
  ) = _CopyWithImpl_Mutation_UpdateProfile_updateProfile;

  factory CopyWith_Mutation_UpdateProfile_updateProfile.stub(TRes res) =
      _CopyWithStubImpl_Mutation_UpdateProfile_updateProfile;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl_Mutation_UpdateProfile_updateProfile<TRes>
    implements CopyWith_Mutation_UpdateProfile_updateProfile<TRes> {
  _CopyWithImpl_Mutation_UpdateProfile_updateProfile(
    this._instance,
    this._then,
  );

  final Mutation_UpdateProfile_updateProfile _instance;

  final TRes Function(Mutation_UpdateProfile_updateProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation_UpdateProfile_updateProfile(
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl_Mutation_UpdateProfile_updateProfile<TRes>
    implements CopyWith_Mutation_UpdateProfile_updateProfile<TRes> {
  _CopyWithStubImpl_Mutation_UpdateProfile_updateProfile(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
