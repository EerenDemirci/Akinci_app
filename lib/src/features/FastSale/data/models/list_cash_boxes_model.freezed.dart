// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_cash_boxes_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListCashBoxesModel _$ListCashBoxesModelFromJson(Map<String, dynamic> json) {
  return _ListCashBoxesModel.fromJson(json);
}

/// @nodoc
mixin _$ListCashBoxesModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  Type get type => throw _privateConstructorUsedError;
  @JsonKey(name: "currency")
  Currency get currency => throw _privateConstructorUsedError;
  @JsonKey(name: "branch_id")
  int get branchId => throw _privateConstructorUsedError;
  @JsonKey(name: "color")
  String get color => throw _privateConstructorUsedError;
  @JsonKey(name: "iban")
  dynamic get iban => throw _privateConstructorUsedError;
  @JsonKey(name: "is_active")
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: "balance")
  int get balance => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "branch")
  Branch get branch => throw _privateConstructorUsedError;
  @JsonKey(name: "has_active_session")
  bool get hasActiveSession => throw _privateConstructorUsedError;
  @JsonKey(name: "active_session")
  ActiveSession? get activeSession => throw _privateConstructorUsedError;

  /// Serializes this ListCashBoxesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListCashBoxesModelCopyWith<ListCashBoxesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListCashBoxesModelCopyWith<$Res> {
  factory $ListCashBoxesModelCopyWith(
          ListCashBoxesModel value, $Res Function(ListCashBoxesModel) then) =
      _$ListCashBoxesModelCopyWithImpl<$Res, ListCashBoxesModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "type") Type type,
      @JsonKey(name: "currency") Currency currency,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "color") String color,
      @JsonKey(name: "iban") dynamic iban,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "balance") int balance,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "branch") Branch branch,
      @JsonKey(name: "has_active_session") bool hasActiveSession,
      @JsonKey(name: "active_session") ActiveSession? activeSession});

  $TypeCopyWith<$Res> get type;
  $CurrencyCopyWith<$Res> get currency;
  $BranchCopyWith<$Res> get branch;
  $ActiveSessionCopyWith<$Res>? get activeSession;
}

/// @nodoc
class _$ListCashBoxesModelCopyWithImpl<$Res, $Val extends ListCashBoxesModel>
    implements $ListCashBoxesModelCopyWith<$Res> {
  _$ListCashBoxesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? currency = null,
    Object? branchId = null,
    Object? color = null,
    Object? iban = freezed,
    Object? isActive = null,
    Object? balance = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? branch = null,
    Object? hasActiveSession = null,
    Object? activeSession = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as Type,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as Currency,
      branchId: null == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      iban: freezed == iban
          ? _value.iban
          : iban // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      branch: null == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch,
      hasActiveSession: null == hasActiveSession
          ? _value.hasActiveSession
          : hasActiveSession // ignore: cast_nullable_to_non_nullable
              as bool,
      activeSession: freezed == activeSession
          ? _value.activeSession
          : activeSession // ignore: cast_nullable_to_non_nullable
              as ActiveSession?,
    ) as $Val);
  }

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TypeCopyWith<$Res> get type {
    return $TypeCopyWith<$Res>(_value.type, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res> get currency {
    return $CurrencyCopyWith<$Res>(_value.currency, (value) {
      return _then(_value.copyWith(currency: value) as $Val);
    });
  }

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BranchCopyWith<$Res> get branch {
    return $BranchCopyWith<$Res>(_value.branch, (value) {
      return _then(_value.copyWith(branch: value) as $Val);
    });
  }

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActiveSessionCopyWith<$Res>? get activeSession {
    if (_value.activeSession == null) {
      return null;
    }

    return $ActiveSessionCopyWith<$Res>(_value.activeSession!, (value) {
      return _then(_value.copyWith(activeSession: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ListCashBoxesModelImplCopyWith<$Res>
    implements $ListCashBoxesModelCopyWith<$Res> {
  factory _$$ListCashBoxesModelImplCopyWith(_$ListCashBoxesModelImpl value,
          $Res Function(_$ListCashBoxesModelImpl) then) =
      __$$ListCashBoxesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "type") Type type,
      @JsonKey(name: "currency") Currency currency,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "color") String color,
      @JsonKey(name: "iban") dynamic iban,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "balance") int balance,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "branch") Branch branch,
      @JsonKey(name: "has_active_session") bool hasActiveSession,
      @JsonKey(name: "active_session") ActiveSession? activeSession});

  @override
  $TypeCopyWith<$Res> get type;
  @override
  $CurrencyCopyWith<$Res> get currency;
  @override
  $BranchCopyWith<$Res> get branch;
  @override
  $ActiveSessionCopyWith<$Res>? get activeSession;
}

/// @nodoc
class __$$ListCashBoxesModelImplCopyWithImpl<$Res>
    extends _$ListCashBoxesModelCopyWithImpl<$Res, _$ListCashBoxesModelImpl>
    implements _$$ListCashBoxesModelImplCopyWith<$Res> {
  __$$ListCashBoxesModelImplCopyWithImpl(_$ListCashBoxesModelImpl _value,
      $Res Function(_$ListCashBoxesModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? currency = null,
    Object? branchId = null,
    Object? color = null,
    Object? iban = freezed,
    Object? isActive = null,
    Object? balance = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? branch = null,
    Object? hasActiveSession = null,
    Object? activeSession = freezed,
  }) {
    return _then(_$ListCashBoxesModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as Type,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as Currency,
      branchId: null == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      iban: freezed == iban
          ? _value.iban
          : iban // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      branch: null == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch,
      hasActiveSession: null == hasActiveSession
          ? _value.hasActiveSession
          : hasActiveSession // ignore: cast_nullable_to_non_nullable
              as bool,
      activeSession: freezed == activeSession
          ? _value.activeSession
          : activeSession // ignore: cast_nullable_to_non_nullable
              as ActiveSession?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListCashBoxesModelImpl implements _ListCashBoxesModel {
  const _$ListCashBoxesModelImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "type") required this.type,
      @JsonKey(name: "currency") required this.currency,
      @JsonKey(name: "branch_id") required this.branchId,
      @JsonKey(name: "color") required this.color,
      @JsonKey(name: "iban") required this.iban,
      @JsonKey(name: "is_active") required this.isActive,
      @JsonKey(name: "balance") required this.balance,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "branch") required this.branch,
      @JsonKey(name: "has_active_session") required this.hasActiveSession,
      @JsonKey(name: "active_session") this.activeSession});

  factory _$ListCashBoxesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListCashBoxesModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "type")
  final Type type;
  @override
  @JsonKey(name: "currency")
  final Currency currency;
  @override
  @JsonKey(name: "branch_id")
  final int branchId;
  @override
  @JsonKey(name: "color")
  final String color;
  @override
  @JsonKey(name: "iban")
  final dynamic iban;
  @override
  @JsonKey(name: "is_active")
  final bool isActive;
  @override
  @JsonKey(name: "balance")
  final int balance;
  @override
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;
  @override
  @JsonKey(name: "branch")
  final Branch branch;
  @override
  @JsonKey(name: "has_active_session")
  final bool hasActiveSession;
  @override
  @JsonKey(name: "active_session")
  final ActiveSession? activeSession;

  @override
  String toString() {
    return 'ListCashBoxesModel(id: $id, name: $name, type: $type, currency: $currency, branchId: $branchId, color: $color, iban: $iban, isActive: $isActive, balance: $balance, createdAt: $createdAt, updatedAt: $updatedAt, branch: $branch, hasActiveSession: $hasActiveSession, activeSession: $activeSession)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListCashBoxesModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other.iban, iban) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.hasActiveSession, hasActiveSession) ||
                other.hasActiveSession == hasActiveSession) &&
            (identical(other.activeSession, activeSession) ||
                other.activeSession == activeSession));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      type,
      currency,
      branchId,
      color,
      const DeepCollectionEquality().hash(iban),
      isActive,
      balance,
      createdAt,
      updatedAt,
      branch,
      hasActiveSession,
      activeSession);

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListCashBoxesModelImplCopyWith<_$ListCashBoxesModelImpl> get copyWith =>
      __$$ListCashBoxesModelImplCopyWithImpl<_$ListCashBoxesModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListCashBoxesModelImplToJson(
      this,
    );
  }
}

abstract class _ListCashBoxesModel implements ListCashBoxesModel {
  const factory _ListCashBoxesModel(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "type") required final Type type,
      @JsonKey(name: "currency") required final Currency currency,
      @JsonKey(name: "branch_id") required final int branchId,
      @JsonKey(name: "color") required final String color,
      @JsonKey(name: "iban") required final dynamic iban,
      @JsonKey(name: "is_active") required final bool isActive,
      @JsonKey(name: "balance") required final int balance,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "updated_at") required final DateTime updatedAt,
      @JsonKey(name: "branch") required final Branch branch,
      @JsonKey(name: "has_active_session") required final bool hasActiveSession,
      @JsonKey(name: "active_session")
      final ActiveSession? activeSession}) = _$ListCashBoxesModelImpl;

  factory _ListCashBoxesModel.fromJson(Map<String, dynamic> json) =
      _$ListCashBoxesModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "type")
  Type get type;
  @override
  @JsonKey(name: "currency")
  Currency get currency;
  @override
  @JsonKey(name: "branch_id")
  int get branchId;
  @override
  @JsonKey(name: "color")
  String get color;
  @override
  @JsonKey(name: "iban")
  dynamic get iban;
  @override
  @JsonKey(name: "is_active")
  bool get isActive;
  @override
  @JsonKey(name: "balance")
  int get balance;
  @override
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;
  @override
  @JsonKey(name: "branch")
  Branch get branch;
  @override
  @JsonKey(name: "has_active_session")
  bool get hasActiveSession;
  @override
  @JsonKey(name: "active_session")
  ActiveSession? get activeSession;

  /// Create a copy of ListCashBoxesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListCashBoxesModelImplCopyWith<_$ListCashBoxesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActiveSession _$ActiveSessionFromJson(Map<String, dynamic> json) {
  return _ActiveSession.fromJson(json);
}

/// @nodoc
mixin _$ActiveSession {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "session_date")
  DateTime get sessionDate => throw _privateConstructorUsedError;
  @JsonKey(name: "opened_at")
  DateTime get openedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  ActiveSessionStatus get status => throw _privateConstructorUsedError;

  /// Serializes this ActiveSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActiveSessionCopyWith<ActiveSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveSessionCopyWith<$Res> {
  factory $ActiveSessionCopyWith(
          ActiveSession value, $Res Function(ActiveSession) then) =
      _$ActiveSessionCopyWithImpl<$Res, ActiveSession>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "session_date") DateTime sessionDate,
      @JsonKey(name: "opened_at") DateTime openedAt,
      @JsonKey(name: "status") ActiveSessionStatus status});

  $ActiveSessionStatusCopyWith<$Res> get status;
}

/// @nodoc
class _$ActiveSessionCopyWithImpl<$Res, $Val extends ActiveSession>
    implements $ActiveSessionCopyWith<$Res> {
  _$ActiveSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionDate = null,
    Object? openedAt = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      sessionDate: null == sessionDate
          ? _value.sessionDate
          : sessionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openedAt: null == openedAt
          ? _value.openedAt
          : openedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ActiveSessionStatus,
    ) as $Val);
  }

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActiveSessionStatusCopyWith<$Res> get status {
    return $ActiveSessionStatusCopyWith<$Res>(_value.status, (value) {
      return _then(_value.copyWith(status: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ActiveSessionImplCopyWith<$Res>
    implements $ActiveSessionCopyWith<$Res> {
  factory _$$ActiveSessionImplCopyWith(
          _$ActiveSessionImpl value, $Res Function(_$ActiveSessionImpl) then) =
      __$$ActiveSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "session_date") DateTime sessionDate,
      @JsonKey(name: "opened_at") DateTime openedAt,
      @JsonKey(name: "status") ActiveSessionStatus status});

  @override
  $ActiveSessionStatusCopyWith<$Res> get status;
}

/// @nodoc
class __$$ActiveSessionImplCopyWithImpl<$Res>
    extends _$ActiveSessionCopyWithImpl<$Res, _$ActiveSessionImpl>
    implements _$$ActiveSessionImplCopyWith<$Res> {
  __$$ActiveSessionImplCopyWithImpl(
      _$ActiveSessionImpl _value, $Res Function(_$ActiveSessionImpl) _then)
      : super(_value, _then);

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionDate = null,
    Object? openedAt = null,
    Object? status = null,
  }) {
    return _then(_$ActiveSessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      sessionDate: null == sessionDate
          ? _value.sessionDate
          : sessionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openedAt: null == openedAt
          ? _value.openedAt
          : openedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ActiveSessionStatus,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActiveSessionImpl implements _ActiveSession {
  const _$ActiveSessionImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "session_date") required this.sessionDate,
      @JsonKey(name: "opened_at") required this.openedAt,
      @JsonKey(name: "status") required this.status});

  factory _$ActiveSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveSessionImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "session_date")
  final DateTime sessionDate;
  @override
  @JsonKey(name: "opened_at")
  final DateTime openedAt;
  @override
  @JsonKey(name: "status")
  final ActiveSessionStatus status;

  @override
  String toString() {
    return 'ActiveSession(id: $id, sessionDate: $sessionDate, openedAt: $openedAt, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActiveSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sessionDate, sessionDate) ||
                other.sessionDate == sessionDate) &&
            (identical(other.openedAt, openedAt) ||
                other.openedAt == openedAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, sessionDate, openedAt, status);

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveSessionImplCopyWith<_$ActiveSessionImpl> get copyWith =>
      __$$ActiveSessionImplCopyWithImpl<_$ActiveSessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveSessionImplToJson(
      this,
    );
  }
}

abstract class _ActiveSession implements ActiveSession {
  const factory _ActiveSession(
          {@JsonKey(name: "id") required final int id,
          @JsonKey(name: "session_date") required final DateTime sessionDate,
          @JsonKey(name: "opened_at") required final DateTime openedAt,
          @JsonKey(name: "status") required final ActiveSessionStatus status}) =
      _$ActiveSessionImpl;

  factory _ActiveSession.fromJson(Map<String, dynamic> json) =
      _$ActiveSessionImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "session_date")
  DateTime get sessionDate;
  @override
  @JsonKey(name: "opened_at")
  DateTime get openedAt;
  @override
  @JsonKey(name: "status")
  ActiveSessionStatus get status;

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActiveSessionImplCopyWith<_$ActiveSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActiveSessionStatus _$ActiveSessionStatusFromJson(Map<String, dynamic> json) {
  return _ActiveSessionStatus.fromJson(json);
}

/// @nodoc
mixin _$ActiveSessionStatus {
  @JsonKey(name: "value")
  String get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String get label => throw _privateConstructorUsedError;

  /// Serializes this ActiveSessionStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActiveSessionStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActiveSessionStatusCopyWith<ActiveSessionStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveSessionStatusCopyWith<$Res> {
  factory $ActiveSessionStatusCopyWith(
          ActiveSessionStatus value, $Res Function(ActiveSessionStatus) then) =
      _$ActiveSessionStatusCopyWithImpl<$Res, ActiveSessionStatus>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label});
}

/// @nodoc
class _$ActiveSessionStatusCopyWithImpl<$Res, $Val extends ActiveSessionStatus>
    implements $ActiveSessionStatusCopyWith<$Res> {
  _$ActiveSessionStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActiveSessionStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActiveSessionStatusImplCopyWith<$Res>
    implements $ActiveSessionStatusCopyWith<$Res> {
  factory _$$ActiveSessionStatusImplCopyWith(_$ActiveSessionStatusImpl value,
          $Res Function(_$ActiveSessionStatusImpl) then) =
      __$$ActiveSessionStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label});
}

/// @nodoc
class __$$ActiveSessionStatusImplCopyWithImpl<$Res>
    extends _$ActiveSessionStatusCopyWithImpl<$Res, _$ActiveSessionStatusImpl>
    implements _$$ActiveSessionStatusImplCopyWith<$Res> {
  __$$ActiveSessionStatusImplCopyWithImpl(_$ActiveSessionStatusImpl _value,
      $Res Function(_$ActiveSessionStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of ActiveSessionStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$ActiveSessionStatusImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActiveSessionStatusImpl implements _ActiveSessionStatus {
  const _$ActiveSessionStatusImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label});

  factory _$ActiveSessionStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveSessionStatusImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String value;
  @override
  @JsonKey(name: "label")
  final String label;

  @override
  String toString() {
    return 'ActiveSessionStatus(value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActiveSessionStatusImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label);

  /// Create a copy of ActiveSessionStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveSessionStatusImplCopyWith<_$ActiveSessionStatusImpl> get copyWith =>
      __$$ActiveSessionStatusImplCopyWithImpl<_$ActiveSessionStatusImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveSessionStatusImplToJson(
      this,
    );
  }
}

abstract class _ActiveSessionStatus implements ActiveSessionStatus {
  const factory _ActiveSessionStatus(
          {@JsonKey(name: "value") required final String value,
          @JsonKey(name: "label") required final String label}) =
      _$ActiveSessionStatusImpl;

  factory _ActiveSessionStatus.fromJson(Map<String, dynamic> json) =
      _$ActiveSessionStatusImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String get value;
  @override
  @JsonKey(name: "label")
  String get label;

  /// Create a copy of ActiveSessionStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActiveSessionStatusImplCopyWith<_$ActiveSessionStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Branch _$BranchFromJson(Map<String, dynamic> json) {
  return _Branch.fromJson(json);
}

/// @nodoc
mixin _$Branch {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "is_active")
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this Branch to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BranchCopyWith<Branch> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BranchCopyWith<$Res> {
  factory $BranchCopyWith(Branch value, $Res Function(Branch) then) =
      _$BranchCopyWithImpl<$Res, Branch>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "is_active") bool isActive});
}

/// @nodoc
class _$BranchCopyWithImpl<$Res, $Val extends Branch>
    implements $BranchCopyWith<$Res> {
  _$BranchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BranchImplCopyWith<$Res> implements $BranchCopyWith<$Res> {
  factory _$$BranchImplCopyWith(
          _$BranchImpl value, $Res Function(_$BranchImpl) then) =
      __$$BranchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "is_active") bool isActive});
}

/// @nodoc
class __$$BranchImplCopyWithImpl<$Res>
    extends _$BranchCopyWithImpl<$Res, _$BranchImpl>
    implements _$$BranchImplCopyWith<$Res> {
  __$$BranchImplCopyWithImpl(
      _$BranchImpl _value, $Res Function(_$BranchImpl) _then)
      : super(_value, _then);

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isActive = null,
  }) {
    return _then(_$BranchImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BranchImpl implements _Branch {
  const _$BranchImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "is_active") required this.isActive});

  factory _$BranchImpl.fromJson(Map<String, dynamic> json) =>
      _$$BranchImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "is_active")
  final bool isActive;

  @override
  String toString() {
    return 'Branch(id: $id, name: $name, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BranchImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, isActive);

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BranchImplCopyWith<_$BranchImpl> get copyWith =>
      __$$BranchImplCopyWithImpl<_$BranchImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BranchImplToJson(
      this,
    );
  }
}

abstract class _Branch implements Branch {
  const factory _Branch(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "is_active") required final bool isActive}) = _$BranchImpl;

  factory _Branch.fromJson(Map<String, dynamic> json) = _$BranchImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "is_active")
  bool get isActive;

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BranchImplCopyWith<_$BranchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Currency _$CurrencyFromJson(Map<String, dynamic> json) {
  return _Currency.fromJson(json);
}

/// @nodoc
mixin _$Currency {
  @JsonKey(name: "value")
  String get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String get label => throw _privateConstructorUsedError;
  @JsonKey(name: "symbol")
  String get symbol => throw _privateConstructorUsedError;

  /// Serializes this Currency to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrencyCopyWith<Currency> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrencyCopyWith<$Res> {
  factory $CurrencyCopyWith(Currency value, $Res Function(Currency) then) =
      _$CurrencyCopyWithImpl<$Res, Currency>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label,
      @JsonKey(name: "symbol") String symbol});
}

/// @nodoc
class _$CurrencyCopyWithImpl<$Res, $Val extends Currency>
    implements $CurrencyCopyWith<$Res> {
  _$CurrencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
    Object? symbol = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      symbol: null == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CurrencyImplCopyWith<$Res>
    implements $CurrencyCopyWith<$Res> {
  factory _$$CurrencyImplCopyWith(
          _$CurrencyImpl value, $Res Function(_$CurrencyImpl) then) =
      __$$CurrencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label,
      @JsonKey(name: "symbol") String symbol});
}

/// @nodoc
class __$$CurrencyImplCopyWithImpl<$Res>
    extends _$CurrencyCopyWithImpl<$Res, _$CurrencyImpl>
    implements _$$CurrencyImplCopyWith<$Res> {
  __$$CurrencyImplCopyWithImpl(
      _$CurrencyImpl _value, $Res Function(_$CurrencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
    Object? symbol = null,
  }) {
    return _then(_$CurrencyImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      symbol: null == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrencyImpl implements _Currency {
  const _$CurrencyImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label,
      @JsonKey(name: "symbol") required this.symbol});

  factory _$CurrencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrencyImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String value;
  @override
  @JsonKey(name: "label")
  final String label;
  @override
  @JsonKey(name: "symbol")
  final String symbol;

  @override
  String toString() {
    return 'Currency(value: $value, label: $label, symbol: $symbol)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrencyImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.symbol, symbol) || other.symbol == symbol));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label, symbol);

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      __$$CurrencyImplCopyWithImpl<_$CurrencyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrencyImplToJson(
      this,
    );
  }
}

abstract class _Currency implements Currency {
  const factory _Currency(
      {@JsonKey(name: "value") required final String value,
      @JsonKey(name: "label") required final String label,
      @JsonKey(name: "symbol") required final String symbol}) = _$CurrencyImpl;

  factory _Currency.fromJson(Map<String, dynamic> json) =
      _$CurrencyImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String get value;
  @override
  @JsonKey(name: "label")
  String get label;
  @override
  @JsonKey(name: "symbol")
  String get symbol;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Type _$TypeFromJson(Map<String, dynamic> json) {
  return _Type.fromJson(json);
}

/// @nodoc
mixin _$Type {
  @JsonKey(name: "value")
  String get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String get label => throw _privateConstructorUsedError;

  /// Serializes this Type to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TypeCopyWith<Type> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeCopyWith<$Res> {
  factory $TypeCopyWith(Type value, $Res Function(Type) then) =
      _$TypeCopyWithImpl<$Res, Type>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label});
}

/// @nodoc
class _$TypeCopyWithImpl<$Res, $Val extends Type>
    implements $TypeCopyWith<$Res> {
  _$TypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TypeImplCopyWith<$Res> implements $TypeCopyWith<$Res> {
  factory _$$TypeImplCopyWith(
          _$TypeImpl value, $Res Function(_$TypeImpl) then) =
      __$$TypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label});
}

/// @nodoc
class __$$TypeImplCopyWithImpl<$Res>
    extends _$TypeCopyWithImpl<$Res, _$TypeImpl>
    implements _$$TypeImplCopyWith<$Res> {
  __$$TypeImplCopyWithImpl(_$TypeImpl _value, $Res Function(_$TypeImpl) _then)
      : super(_value, _then);

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$TypeImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeImpl implements _Type {
  const _$TypeImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label});

  factory _$TypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String value;
  @override
  @JsonKey(name: "label")
  final String label;

  @override
  String toString() {
    return 'Type(value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label);

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeImplCopyWith<_$TypeImpl> get copyWith =>
      __$$TypeImplCopyWithImpl<_$TypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeImplToJson(
      this,
    );
  }
}

abstract class _Type implements Type {
  const factory _Type(
      {@JsonKey(name: "value") required final String value,
      @JsonKey(name: "label") required final String label}) = _$TypeImpl;

  factory _Type.fromJson(Map<String, dynamic> json) = _$TypeImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String get value;
  @override
  @JsonKey(name: "label")
  String get label;

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TypeImplCopyWith<_$TypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Meta _$MetaFromJson(Map<String, dynamic> json) {
  return _Meta.fromJson(json);
}

/// @nodoc
mixin _$Meta {
  @JsonKey(name: "searchableColumns")
  List<String> get searchableColumns => throw _privateConstructorUsedError;
  @JsonKey(name: "sortableColumns")
  List<String> get sortableColumns => throw _privateConstructorUsedError;
  @JsonKey(name: "filters")
  dynamic get filters => throw _privateConstructorUsedError;
  @JsonKey(name: "availableFilters")
  List<AvailableFilter> get availableFilters =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "exportables")
  List<dynamic> get exportables => throw _privateConstructorUsedError;
  @JsonKey(name: "aggregations")
  dynamic get aggregations => throw _privateConstructorUsedError;
  @JsonKey(name: "scoutEnabled")
  bool get scoutEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: "current_page")
  int get currentPage => throw _privateConstructorUsedError;
  @JsonKey(name: "last_page")
  int get lastPage => throw _privateConstructorUsedError;
  @JsonKey(name: "total")
  int get total => throw _privateConstructorUsedError;
  @JsonKey(name: "per_page")
  int get perPage => throw _privateConstructorUsedError;
  @JsonKey(name: "from")
  int? get from => throw _privateConstructorUsedError;
  @JsonKey(name: "to")
  int? get to => throw _privateConstructorUsedError;
  @JsonKey(name: "total_pages")
  int get totalPages => throw _privateConstructorUsedError;
  @JsonKey(name: "per_page_options")
  List<int> get perPageOptions => throw _privateConstructorUsedError;
  @JsonKey(name: "prefix")
  String get prefix => throw _privateConstructorUsedError;
  @JsonKey(name: "debounceDelay")
  int get debounceDelay => throw _privateConstructorUsedError;

  /// Serializes this Meta to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetaCopyWith<Meta> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaCopyWith<$Res> {
  factory $MetaCopyWith(Meta value, $Res Function(Meta) then) =
      _$MetaCopyWithImpl<$Res, Meta>;
  @useResult
  $Res call(
      {@JsonKey(name: "searchableColumns") List<String> searchableColumns,
      @JsonKey(name: "sortableColumns") List<String> sortableColumns,
      @JsonKey(name: "filters") dynamic filters,
      @JsonKey(name: "availableFilters") List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") List<dynamic> exportables,
      @JsonKey(name: "aggregations") dynamic aggregations,
      @JsonKey(name: "scoutEnabled") bool scoutEnabled,
      @JsonKey(name: "current_page") int currentPage,
      @JsonKey(name: "last_page") int lastPage,
      @JsonKey(name: "total") int total,
      @JsonKey(name: "per_page") int perPage,
      @JsonKey(name: "from") int? from,
      @JsonKey(name: "to") int? to,
      @JsonKey(name: "total_pages") int totalPages,
      @JsonKey(name: "per_page_options") List<int> perPageOptions,
      @JsonKey(name: "prefix") String prefix,
      @JsonKey(name: "debounceDelay") int debounceDelay});
}

/// @nodoc
class _$MetaCopyWithImpl<$Res, $Val extends Meta>
    implements $MetaCopyWith<$Res> {
  _$MetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchableColumns = null,
    Object? sortableColumns = null,
    Object? filters = freezed,
    Object? availableFilters = null,
    Object? exportables = null,
    Object? aggregations = freezed,
    Object? scoutEnabled = null,
    Object? currentPage = null,
    Object? lastPage = null,
    Object? total = null,
    Object? perPage = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? totalPages = null,
    Object? perPageOptions = null,
    Object? prefix = null,
    Object? debounceDelay = null,
  }) {
    return _then(_value.copyWith(
      searchableColumns: null == searchableColumns
          ? _value.searchableColumns
          : searchableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sortableColumns: null == sortableColumns
          ? _value.sortableColumns
          : sortableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      filters: freezed == filters
          ? _value.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as dynamic,
      availableFilters: null == availableFilters
          ? _value.availableFilters
          : availableFilters // ignore: cast_nullable_to_non_nullable
              as List<AvailableFilter>,
      exportables: null == exportables
          ? _value.exportables
          : exportables // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      aggregations: freezed == aggregations
          ? _value.aggregations
          : aggregations // ignore: cast_nullable_to_non_nullable
              as dynamic,
      scoutEnabled: null == scoutEnabled
          ? _value.scoutEnabled
          : scoutEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as int?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      perPageOptions: null == perPageOptions
          ? _value.perPageOptions
          : perPageOptions // ignore: cast_nullable_to_non_nullable
              as List<int>,
      prefix: null == prefix
          ? _value.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String,
      debounceDelay: null == debounceDelay
          ? _value.debounceDelay
          : debounceDelay // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetaImplCopyWith<$Res> implements $MetaCopyWith<$Res> {
  factory _$$MetaImplCopyWith(
          _$MetaImpl value, $Res Function(_$MetaImpl) then) =
      __$$MetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "searchableColumns") List<String> searchableColumns,
      @JsonKey(name: "sortableColumns") List<String> sortableColumns,
      @JsonKey(name: "filters") dynamic filters,
      @JsonKey(name: "availableFilters") List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") List<dynamic> exportables,
      @JsonKey(name: "aggregations") dynamic aggregations,
      @JsonKey(name: "scoutEnabled") bool scoutEnabled,
      @JsonKey(name: "current_page") int currentPage,
      @JsonKey(name: "last_page") int lastPage,
      @JsonKey(name: "total") int total,
      @JsonKey(name: "per_page") int perPage,
      @JsonKey(name: "from") int? from,
      @JsonKey(name: "to") int? to,
      @JsonKey(name: "total_pages") int totalPages,
      @JsonKey(name: "per_page_options") List<int> perPageOptions,
      @JsonKey(name: "prefix") String prefix,
      @JsonKey(name: "debounceDelay") int debounceDelay});
}

/// @nodoc
class __$$MetaImplCopyWithImpl<$Res>
    extends _$MetaCopyWithImpl<$Res, _$MetaImpl>
    implements _$$MetaImplCopyWith<$Res> {
  __$$MetaImplCopyWithImpl(_$MetaImpl _value, $Res Function(_$MetaImpl) _then)
      : super(_value, _then);

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchableColumns = null,
    Object? sortableColumns = null,
    Object? filters = freezed,
    Object? availableFilters = null,
    Object? exportables = null,
    Object? aggregations = freezed,
    Object? scoutEnabled = null,
    Object? currentPage = null,
    Object? lastPage = null,
    Object? total = null,
    Object? perPage = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? totalPages = null,
    Object? perPageOptions = null,
    Object? prefix = null,
    Object? debounceDelay = null,
  }) {
    return _then(_$MetaImpl(
      searchableColumns: null == searchableColumns
          ? _value._searchableColumns
          : searchableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sortableColumns: null == sortableColumns
          ? _value._sortableColumns
          : sortableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      filters: freezed == filters
          ? _value.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as dynamic,
      availableFilters: null == availableFilters
          ? _value._availableFilters
          : availableFilters // ignore: cast_nullable_to_non_nullable
              as List<AvailableFilter>,
      exportables: null == exportables
          ? _value._exportables
          : exportables // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      aggregations: freezed == aggregations
          ? _value.aggregations
          : aggregations // ignore: cast_nullable_to_non_nullable
              as dynamic,
      scoutEnabled: null == scoutEnabled
          ? _value.scoutEnabled
          : scoutEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as int?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      perPageOptions: null == perPageOptions
          ? _value._perPageOptions
          : perPageOptions // ignore: cast_nullable_to_non_nullable
              as List<int>,
      prefix: null == prefix
          ? _value.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String,
      debounceDelay: null == debounceDelay
          ? _value.debounceDelay
          : debounceDelay // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MetaImpl implements _Meta {
  const _$MetaImpl(
      {@JsonKey(name: "searchableColumns")
      required final List<String> searchableColumns,
      @JsonKey(name: "sortableColumns")
      required final List<String> sortableColumns,
      @JsonKey(name: "filters") required this.filters,
      @JsonKey(name: "availableFilters")
      required final List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") required final List<dynamic> exportables,
      @JsonKey(name: "aggregations") required this.aggregations,
      @JsonKey(name: "scoutEnabled") required this.scoutEnabled,
      @JsonKey(name: "current_page") required this.currentPage,
      @JsonKey(name: "last_page") required this.lastPage,
      @JsonKey(name: "total") required this.total,
      @JsonKey(name: "per_page") required this.perPage,
      @JsonKey(name: "from") this.from,
      @JsonKey(name: "to") this.to,
      @JsonKey(name: "total_pages") required this.totalPages,
      @JsonKey(name: "per_page_options")
      required final List<int> perPageOptions,
      @JsonKey(name: "prefix") required this.prefix,
      @JsonKey(name: "debounceDelay") required this.debounceDelay})
      : _searchableColumns = searchableColumns,
        _sortableColumns = sortableColumns,
        _availableFilters = availableFilters,
        _exportables = exportables,
        _perPageOptions = perPageOptions;

  factory _$MetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetaImplFromJson(json);

  final List<String> _searchableColumns;
  @override
  @JsonKey(name: "searchableColumns")
  List<String> get searchableColumns {
    if (_searchableColumns is EqualUnmodifiableListView)
      return _searchableColumns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchableColumns);
  }

  final List<String> _sortableColumns;
  @override
  @JsonKey(name: "sortableColumns")
  List<String> get sortableColumns {
    if (_sortableColumns is EqualUnmodifiableListView) return _sortableColumns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sortableColumns);
  }

  @override
  @JsonKey(name: "filters")
  final dynamic filters;
  final List<AvailableFilter> _availableFilters;
  @override
  @JsonKey(name: "availableFilters")
  List<AvailableFilter> get availableFilters {
    if (_availableFilters is EqualUnmodifiableListView)
      return _availableFilters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableFilters);
  }

  final List<dynamic> _exportables;
  @override
  @JsonKey(name: "exportables")
  List<dynamic> get exportables {
    if (_exportables is EqualUnmodifiableListView) return _exportables;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exportables);
  }

  @override
  @JsonKey(name: "aggregations")
  final dynamic aggregations;
  @override
  @JsonKey(name: "scoutEnabled")
  final bool scoutEnabled;
  @override
  @JsonKey(name: "current_page")
  final int currentPage;
  @override
  @JsonKey(name: "last_page")
  final int lastPage;
  @override
  @JsonKey(name: "total")
  final int total;
  @override
  @JsonKey(name: "per_page")
  final int perPage;
  @override
  @JsonKey(name: "from")
  final int? from;
  @override
  @JsonKey(name: "to")
  final int? to;
  @override
  @JsonKey(name: "total_pages")
  final int totalPages;
  final List<int> _perPageOptions;
  @override
  @JsonKey(name: "per_page_options")
  List<int> get perPageOptions {
    if (_perPageOptions is EqualUnmodifiableListView) return _perPageOptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_perPageOptions);
  }

  @override
  @JsonKey(name: "prefix")
  final String prefix;
  @override
  @JsonKey(name: "debounceDelay")
  final int debounceDelay;

  @override
  String toString() {
    return 'Meta(searchableColumns: $searchableColumns, sortableColumns: $sortableColumns, filters: $filters, availableFilters: $availableFilters, exportables: $exportables, aggregations: $aggregations, scoutEnabled: $scoutEnabled, currentPage: $currentPage, lastPage: $lastPage, total: $total, perPage: $perPage, from: $from, to: $to, totalPages: $totalPages, perPageOptions: $perPageOptions, prefix: $prefix, debounceDelay: $debounceDelay)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetaImpl &&
            const DeepCollectionEquality()
                .equals(other._searchableColumns, _searchableColumns) &&
            const DeepCollectionEquality()
                .equals(other._sortableColumns, _sortableColumns) &&
            const DeepCollectionEquality().equals(other.filters, filters) &&
            const DeepCollectionEquality()
                .equals(other._availableFilters, _availableFilters) &&
            const DeepCollectionEquality()
                .equals(other._exportables, _exportables) &&
            const DeepCollectionEquality()
                .equals(other.aggregations, aggregations) &&
            (identical(other.scoutEnabled, scoutEnabled) ||
                other.scoutEnabled == scoutEnabled) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.perPage, perPage) || other.perPage == perPage) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            const DeepCollectionEquality()
                .equals(other._perPageOptions, _perPageOptions) &&
            (identical(other.prefix, prefix) || other.prefix == prefix) &&
            (identical(other.debounceDelay, debounceDelay) ||
                other.debounceDelay == debounceDelay));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_searchableColumns),
      const DeepCollectionEquality().hash(_sortableColumns),
      const DeepCollectionEquality().hash(filters),
      const DeepCollectionEquality().hash(_availableFilters),
      const DeepCollectionEquality().hash(_exportables),
      const DeepCollectionEquality().hash(aggregations),
      scoutEnabled,
      currentPage,
      lastPage,
      total,
      perPage,
      from,
      to,
      totalPages,
      const DeepCollectionEquality().hash(_perPageOptions),
      prefix,
      debounceDelay);

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetaImplCopyWith<_$MetaImpl> get copyWith =>
      __$$MetaImplCopyWithImpl<_$MetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetaImplToJson(
      this,
    );
  }
}

abstract class _Meta implements Meta {
  const factory _Meta(
      {@JsonKey(name: "searchableColumns")
      required final List<String> searchableColumns,
      @JsonKey(name: "sortableColumns")
      required final List<String> sortableColumns,
      @JsonKey(name: "filters") required final dynamic filters,
      @JsonKey(name: "availableFilters")
      required final List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") required final List<dynamic> exportables,
      @JsonKey(name: "aggregations") required final dynamic aggregations,
      @JsonKey(name: "scoutEnabled") required final bool scoutEnabled,
      @JsonKey(name: "current_page") required final int currentPage,
      @JsonKey(name: "last_page") required final int lastPage,
      @JsonKey(name: "total") required final int total,
      @JsonKey(name: "per_page") required final int perPage,
      @JsonKey(name: "from") final int? from,
      @JsonKey(name: "to") final int? to,
      @JsonKey(name: "total_pages") required final int totalPages,
      @JsonKey(name: "per_page_options")
      required final List<int> perPageOptions,
      @JsonKey(name: "prefix") required final String prefix,
      @JsonKey(name: "debounceDelay")
      required final int debounceDelay}) = _$MetaImpl;

  factory _Meta.fromJson(Map<String, dynamic> json) = _$MetaImpl.fromJson;

  @override
  @JsonKey(name: "searchableColumns")
  List<String> get searchableColumns;
  @override
  @JsonKey(name: "sortableColumns")
  List<String> get sortableColumns;
  @override
  @JsonKey(name: "filters")
  dynamic get filters;
  @override
  @JsonKey(name: "availableFilters")
  List<AvailableFilter> get availableFilters;
  @override
  @JsonKey(name: "exportables")
  List<dynamic> get exportables;
  @override
  @JsonKey(name: "aggregations")
  dynamic get aggregations;
  @override
  @JsonKey(name: "scoutEnabled")
  bool get scoutEnabled;
  @override
  @JsonKey(name: "current_page")
  int get currentPage;
  @override
  @JsonKey(name: "last_page")
  int get lastPage;
  @override
  @JsonKey(name: "total")
  int get total;
  @override
  @JsonKey(name: "per_page")
  int get perPage;
  @override
  @JsonKey(name: "from")
  int? get from;
  @override
  @JsonKey(name: "to")
  int? get to;
  @override
  @JsonKey(name: "total_pages")
  int get totalPages;
  @override
  @JsonKey(name: "per_page_options")
  List<int> get perPageOptions;
  @override
  @JsonKey(name: "prefix")
  String get prefix;
  @override
  @JsonKey(name: "debounceDelay")
  int get debounceDelay;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetaImplCopyWith<_$MetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AvailableFilter _$AvailableFilterFromJson(Map<String, dynamic> json) {
  return _AvailableFilter.fromJson(json);
}

/// @nodoc
mixin _$AvailableFilter {
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "column")
  String get column => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String get label => throw _privateConstructorUsedError;
  @JsonKey(name: "options")
  List<Type> get options => throw _privateConstructorUsedError;
  @JsonKey(name: "default")
  dynamic get availableFilterDefault => throw _privateConstructorUsedError;
  @JsonKey(name: "multiple")
  bool get multiple => throw _privateConstructorUsedError;
  @JsonKey(name: "placeholder")
  String get placeholder => throw _privateConstructorUsedError;
  @JsonKey(name: "selectedValue")
  dynamic get selectedValue => throw _privateConstructorUsedError;

  /// Serializes this AvailableFilter to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AvailableFilterCopyWith<AvailableFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AvailableFilterCopyWith<$Res> {
  factory $AvailableFilterCopyWith(
          AvailableFilter value, $Res Function(AvailableFilter) then) =
      _$AvailableFilterCopyWithImpl<$Res, AvailableFilter>;
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type,
      @JsonKey(name: "column") String column,
      @JsonKey(name: "label") String label,
      @JsonKey(name: "options") List<Type> options,
      @JsonKey(name: "default") dynamic availableFilterDefault,
      @JsonKey(name: "multiple") bool multiple,
      @JsonKey(name: "placeholder") String placeholder,
      @JsonKey(name: "selectedValue") dynamic selectedValue});
}

/// @nodoc
class _$AvailableFilterCopyWithImpl<$Res, $Val extends AvailableFilter>
    implements $AvailableFilterCopyWith<$Res> {
  _$AvailableFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? column = null,
    Object? label = null,
    Object? options = null,
    Object? availableFilterDefault = freezed,
    Object? multiple = null,
    Object? placeholder = null,
    Object? selectedValue = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      column: null == column
          ? _value.column
          : column // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as List<Type>,
      availableFilterDefault: freezed == availableFilterDefault
          ? _value.availableFilterDefault
          : availableFilterDefault // ignore: cast_nullable_to_non_nullable
              as dynamic,
      multiple: null == multiple
          ? _value.multiple
          : multiple // ignore: cast_nullable_to_non_nullable
              as bool,
      placeholder: null == placeholder
          ? _value.placeholder
          : placeholder // ignore: cast_nullable_to_non_nullable
              as String,
      selectedValue: freezed == selectedValue
          ? _value.selectedValue
          : selectedValue // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AvailableFilterImplCopyWith<$Res>
    implements $AvailableFilterCopyWith<$Res> {
  factory _$$AvailableFilterImplCopyWith(_$AvailableFilterImpl value,
          $Res Function(_$AvailableFilterImpl) then) =
      __$$AvailableFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type,
      @JsonKey(name: "column") String column,
      @JsonKey(name: "label") String label,
      @JsonKey(name: "options") List<Type> options,
      @JsonKey(name: "default") dynamic availableFilterDefault,
      @JsonKey(name: "multiple") bool multiple,
      @JsonKey(name: "placeholder") String placeholder,
      @JsonKey(name: "selectedValue") dynamic selectedValue});
}

/// @nodoc
class __$$AvailableFilterImplCopyWithImpl<$Res>
    extends _$AvailableFilterCopyWithImpl<$Res, _$AvailableFilterImpl>
    implements _$$AvailableFilterImplCopyWith<$Res> {
  __$$AvailableFilterImplCopyWithImpl(
      _$AvailableFilterImpl _value, $Res Function(_$AvailableFilterImpl) _then)
      : super(_value, _then);

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? column = null,
    Object? label = null,
    Object? options = null,
    Object? availableFilterDefault = freezed,
    Object? multiple = null,
    Object? placeholder = null,
    Object? selectedValue = freezed,
  }) {
    return _then(_$AvailableFilterImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      column: null == column
          ? _value.column
          : column // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value._options
          : options // ignore: cast_nullable_to_non_nullable
              as List<Type>,
      availableFilterDefault: freezed == availableFilterDefault
          ? _value.availableFilterDefault
          : availableFilterDefault // ignore: cast_nullable_to_non_nullable
              as dynamic,
      multiple: null == multiple
          ? _value.multiple
          : multiple // ignore: cast_nullable_to_non_nullable
              as bool,
      placeholder: null == placeholder
          ? _value.placeholder
          : placeholder // ignore: cast_nullable_to_non_nullable
              as String,
      selectedValue: freezed == selectedValue
          ? _value.selectedValue
          : selectedValue // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AvailableFilterImpl implements _AvailableFilter {
  const _$AvailableFilterImpl(
      {@JsonKey(name: "type") required this.type,
      @JsonKey(name: "column") required this.column,
      @JsonKey(name: "label") required this.label,
      @JsonKey(name: "options") required final List<Type> options,
      @JsonKey(name: "default") required this.availableFilterDefault,
      @JsonKey(name: "multiple") required this.multiple,
      @JsonKey(name: "placeholder") required this.placeholder,
      @JsonKey(name: "selectedValue") required this.selectedValue})
      : _options = options;

  factory _$AvailableFilterImpl.fromJson(Map<String, dynamic> json) =>
      _$$AvailableFilterImplFromJson(json);

  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "column")
  final String column;
  @override
  @JsonKey(name: "label")
  final String label;
  final List<Type> _options;
  @override
  @JsonKey(name: "options")
  List<Type> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  @JsonKey(name: "default")
  final dynamic availableFilterDefault;
  @override
  @JsonKey(name: "multiple")
  final bool multiple;
  @override
  @JsonKey(name: "placeholder")
  final String placeholder;
  @override
  @JsonKey(name: "selectedValue")
  final dynamic selectedValue;

  @override
  String toString() {
    return 'AvailableFilter(type: $type, column: $column, label: $label, options: $options, availableFilterDefault: $availableFilterDefault, multiple: $multiple, placeholder: $placeholder, selectedValue: $selectedValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AvailableFilterImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.column, column) || other.column == column) &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            const DeepCollectionEquality()
                .equals(other.availableFilterDefault, availableFilterDefault) &&
            (identical(other.multiple, multiple) ||
                other.multiple == multiple) &&
            (identical(other.placeholder, placeholder) ||
                other.placeholder == placeholder) &&
            const DeepCollectionEquality()
                .equals(other.selectedValue, selectedValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      column,
      label,
      const DeepCollectionEquality().hash(_options),
      const DeepCollectionEquality().hash(availableFilterDefault),
      multiple,
      placeholder,
      const DeepCollectionEquality().hash(selectedValue));

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AvailableFilterImplCopyWith<_$AvailableFilterImpl> get copyWith =>
      __$$AvailableFilterImplCopyWithImpl<_$AvailableFilterImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AvailableFilterImplToJson(
      this,
    );
  }
}

abstract class _AvailableFilter implements AvailableFilter {
  const factory _AvailableFilter(
      {@JsonKey(name: "type") required final String type,
      @JsonKey(name: "column") required final String column,
      @JsonKey(name: "label") required final String label,
      @JsonKey(name: "options") required final List<Type> options,
      @JsonKey(name: "default") required final dynamic availableFilterDefault,
      @JsonKey(name: "multiple") required final bool multiple,
      @JsonKey(name: "placeholder") required final String placeholder,
      @JsonKey(name: "selectedValue")
      required final dynamic selectedValue}) = _$AvailableFilterImpl;

  factory _AvailableFilter.fromJson(Map<String, dynamic> json) =
      _$AvailableFilterImpl.fromJson;

  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "column")
  String get column;
  @override
  @JsonKey(name: "label")
  String get label;
  @override
  @JsonKey(name: "options")
  List<Type> get options;
  @override
  @JsonKey(name: "default")
  dynamic get availableFilterDefault;
  @override
  @JsonKey(name: "multiple")
  bool get multiple;
  @override
  @JsonKey(name: "placeholder")
  String get placeholder;
  @override
  @JsonKey(name: "selectedValue")
  dynamic get selectedValue;

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AvailableFilterImplCopyWith<_$AvailableFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
