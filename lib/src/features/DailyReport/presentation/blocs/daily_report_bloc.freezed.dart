// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_report_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DailyReportEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(int? branchId) filterByBranch,
    required TResult Function(int? cashBoxId) filterByCashBox,
    required TResult Function(TimeRange timeRange) filterByTimeRange,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(int? branchId)? filterByBranch,
    TResult? Function(int? cashBoxId)? filterByCashBox,
    TResult? Function(TimeRange timeRange)? filterByTimeRange,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(int? branchId)? filterByBranch,
    TResult Function(int? cashBoxId)? filterByCashBox,
    TResult Function(TimeRange timeRange)? filterByTimeRange,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDataEvent value) loadData,
    required TResult Function(FilterByBranchEvent value) filterByBranch,
    required TResult Function(FilterByCashBoxEvent value) filterByCashBox,
    required TResult Function(FilterByTimeRangeEvent value) filterByTimeRange,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDataEvent value)? loadData,
    TResult? Function(FilterByBranchEvent value)? filterByBranch,
    TResult? Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult? Function(FilterByTimeRangeEvent value)? filterByTimeRange,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDataEvent value)? loadData,
    TResult Function(FilterByBranchEvent value)? filterByBranch,
    TResult Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult Function(FilterByTimeRangeEvent value)? filterByTimeRange,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyReportEventCopyWith<$Res> {
  factory $DailyReportEventCopyWith(
          DailyReportEvent value, $Res Function(DailyReportEvent) then) =
      _$DailyReportEventCopyWithImpl<$Res, DailyReportEvent>;
}

/// @nodoc
class _$DailyReportEventCopyWithImpl<$Res, $Val extends DailyReportEvent>
    implements $DailyReportEventCopyWith<$Res> {
  _$DailyReportEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadDataEventImplCopyWith<$Res> {
  factory _$$LoadDataEventImplCopyWith(
          _$LoadDataEventImpl value, $Res Function(_$LoadDataEventImpl) then) =
      __$$LoadDataEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadDataEventImplCopyWithImpl<$Res>
    extends _$DailyReportEventCopyWithImpl<$Res, _$LoadDataEventImpl>
    implements _$$LoadDataEventImplCopyWith<$Res> {
  __$$LoadDataEventImplCopyWithImpl(
      _$LoadDataEventImpl _value, $Res Function(_$LoadDataEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadDataEventImpl
    with DiagnosticableTreeMixin
    implements LoadDataEvent {
  const _$LoadDataEventImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailyReportEvent.loadData()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'DailyReportEvent.loadData'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadDataEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(int? branchId) filterByBranch,
    required TResult Function(int? cashBoxId) filterByCashBox,
    required TResult Function(TimeRange timeRange) filterByTimeRange,
  }) {
    return loadData();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(int? branchId)? filterByBranch,
    TResult? Function(int? cashBoxId)? filterByCashBox,
    TResult? Function(TimeRange timeRange)? filterByTimeRange,
  }) {
    return loadData?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(int? branchId)? filterByBranch,
    TResult Function(int? cashBoxId)? filterByCashBox,
    TResult Function(TimeRange timeRange)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (loadData != null) {
      return loadData();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDataEvent value) loadData,
    required TResult Function(FilterByBranchEvent value) filterByBranch,
    required TResult Function(FilterByCashBoxEvent value) filterByCashBox,
    required TResult Function(FilterByTimeRangeEvent value) filterByTimeRange,
  }) {
    return loadData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDataEvent value)? loadData,
    TResult? Function(FilterByBranchEvent value)? filterByBranch,
    TResult? Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult? Function(FilterByTimeRangeEvent value)? filterByTimeRange,
  }) {
    return loadData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDataEvent value)? loadData,
    TResult Function(FilterByBranchEvent value)? filterByBranch,
    TResult Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult Function(FilterByTimeRangeEvent value)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (loadData != null) {
      return loadData(this);
    }
    return orElse();
  }
}

abstract class LoadDataEvent implements DailyReportEvent {
  const factory LoadDataEvent() = _$LoadDataEventImpl;
}

/// @nodoc
abstract class _$$FilterByBranchEventImplCopyWith<$Res> {
  factory _$$FilterByBranchEventImplCopyWith(_$FilterByBranchEventImpl value,
          $Res Function(_$FilterByBranchEventImpl) then) =
      __$$FilterByBranchEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? branchId});
}

/// @nodoc
class __$$FilterByBranchEventImplCopyWithImpl<$Res>
    extends _$DailyReportEventCopyWithImpl<$Res, _$FilterByBranchEventImpl>
    implements _$$FilterByBranchEventImplCopyWith<$Res> {
  __$$FilterByBranchEventImplCopyWithImpl(_$FilterByBranchEventImpl _value,
      $Res Function(_$FilterByBranchEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? branchId = freezed,
  }) {
    return _then(_$FilterByBranchEventImpl(
      freezed == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$FilterByBranchEventImpl
    with DiagnosticableTreeMixin
    implements FilterByBranchEvent {
  const _$FilterByBranchEventImpl(this.branchId);

  @override
  final int? branchId;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailyReportEvent.filterByBranch(branchId: $branchId)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DailyReportEvent.filterByBranch'))
      ..add(DiagnosticsProperty('branchId', branchId));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterByBranchEventImpl &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, branchId);

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterByBranchEventImplCopyWith<_$FilterByBranchEventImpl> get copyWith =>
      __$$FilterByBranchEventImplCopyWithImpl<_$FilterByBranchEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(int? branchId) filterByBranch,
    required TResult Function(int? cashBoxId) filterByCashBox,
    required TResult Function(TimeRange timeRange) filterByTimeRange,
  }) {
    return filterByBranch(branchId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(int? branchId)? filterByBranch,
    TResult? Function(int? cashBoxId)? filterByCashBox,
    TResult? Function(TimeRange timeRange)? filterByTimeRange,
  }) {
    return filterByBranch?.call(branchId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(int? branchId)? filterByBranch,
    TResult Function(int? cashBoxId)? filterByCashBox,
    TResult Function(TimeRange timeRange)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (filterByBranch != null) {
      return filterByBranch(branchId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDataEvent value) loadData,
    required TResult Function(FilterByBranchEvent value) filterByBranch,
    required TResult Function(FilterByCashBoxEvent value) filterByCashBox,
    required TResult Function(FilterByTimeRangeEvent value) filterByTimeRange,
  }) {
    return filterByBranch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDataEvent value)? loadData,
    TResult? Function(FilterByBranchEvent value)? filterByBranch,
    TResult? Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult? Function(FilterByTimeRangeEvent value)? filterByTimeRange,
  }) {
    return filterByBranch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDataEvent value)? loadData,
    TResult Function(FilterByBranchEvent value)? filterByBranch,
    TResult Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult Function(FilterByTimeRangeEvent value)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (filterByBranch != null) {
      return filterByBranch(this);
    }
    return orElse();
  }
}

abstract class FilterByBranchEvent implements DailyReportEvent {
  const factory FilterByBranchEvent(final int? branchId) =
      _$FilterByBranchEventImpl;

  int? get branchId;

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterByBranchEventImplCopyWith<_$FilterByBranchEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FilterByCashBoxEventImplCopyWith<$Res> {
  factory _$$FilterByCashBoxEventImplCopyWith(_$FilterByCashBoxEventImpl value,
          $Res Function(_$FilterByCashBoxEventImpl) then) =
      __$$FilterByCashBoxEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? cashBoxId});
}

/// @nodoc
class __$$FilterByCashBoxEventImplCopyWithImpl<$Res>
    extends _$DailyReportEventCopyWithImpl<$Res, _$FilterByCashBoxEventImpl>
    implements _$$FilterByCashBoxEventImplCopyWith<$Res> {
  __$$FilterByCashBoxEventImplCopyWithImpl(_$FilterByCashBoxEventImpl _value,
      $Res Function(_$FilterByCashBoxEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cashBoxId = freezed,
  }) {
    return _then(_$FilterByCashBoxEventImpl(
      freezed == cashBoxId
          ? _value.cashBoxId
          : cashBoxId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$FilterByCashBoxEventImpl
    with DiagnosticableTreeMixin
    implements FilterByCashBoxEvent {
  const _$FilterByCashBoxEventImpl(this.cashBoxId);

  @override
  final int? cashBoxId;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailyReportEvent.filterByCashBox(cashBoxId: $cashBoxId)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DailyReportEvent.filterByCashBox'))
      ..add(DiagnosticsProperty('cashBoxId', cashBoxId));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterByCashBoxEventImpl &&
            (identical(other.cashBoxId, cashBoxId) ||
                other.cashBoxId == cashBoxId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, cashBoxId);

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterByCashBoxEventImplCopyWith<_$FilterByCashBoxEventImpl>
      get copyWith =>
          __$$FilterByCashBoxEventImplCopyWithImpl<_$FilterByCashBoxEventImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(int? branchId) filterByBranch,
    required TResult Function(int? cashBoxId) filterByCashBox,
    required TResult Function(TimeRange timeRange) filterByTimeRange,
  }) {
    return filterByCashBox(cashBoxId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(int? branchId)? filterByBranch,
    TResult? Function(int? cashBoxId)? filterByCashBox,
    TResult? Function(TimeRange timeRange)? filterByTimeRange,
  }) {
    return filterByCashBox?.call(cashBoxId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(int? branchId)? filterByBranch,
    TResult Function(int? cashBoxId)? filterByCashBox,
    TResult Function(TimeRange timeRange)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (filterByCashBox != null) {
      return filterByCashBox(cashBoxId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDataEvent value) loadData,
    required TResult Function(FilterByBranchEvent value) filterByBranch,
    required TResult Function(FilterByCashBoxEvent value) filterByCashBox,
    required TResult Function(FilterByTimeRangeEvent value) filterByTimeRange,
  }) {
    return filterByCashBox(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDataEvent value)? loadData,
    TResult? Function(FilterByBranchEvent value)? filterByBranch,
    TResult? Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult? Function(FilterByTimeRangeEvent value)? filterByTimeRange,
  }) {
    return filterByCashBox?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDataEvent value)? loadData,
    TResult Function(FilterByBranchEvent value)? filterByBranch,
    TResult Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult Function(FilterByTimeRangeEvent value)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (filterByCashBox != null) {
      return filterByCashBox(this);
    }
    return orElse();
  }
}

abstract class FilterByCashBoxEvent implements DailyReportEvent {
  const factory FilterByCashBoxEvent(final int? cashBoxId) =
      _$FilterByCashBoxEventImpl;

  int? get cashBoxId;

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterByCashBoxEventImplCopyWith<_$FilterByCashBoxEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FilterByTimeRangeEventImplCopyWith<$Res> {
  factory _$$FilterByTimeRangeEventImplCopyWith(
          _$FilterByTimeRangeEventImpl value,
          $Res Function(_$FilterByTimeRangeEventImpl) then) =
      __$$FilterByTimeRangeEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TimeRange timeRange});
}

/// @nodoc
class __$$FilterByTimeRangeEventImplCopyWithImpl<$Res>
    extends _$DailyReportEventCopyWithImpl<$Res, _$FilterByTimeRangeEventImpl>
    implements _$$FilterByTimeRangeEventImplCopyWith<$Res> {
  __$$FilterByTimeRangeEventImplCopyWithImpl(
      _$FilterByTimeRangeEventImpl _value,
      $Res Function(_$FilterByTimeRangeEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timeRange = null,
  }) {
    return _then(_$FilterByTimeRangeEventImpl(
      null == timeRange
          ? _value.timeRange
          : timeRange // ignore: cast_nullable_to_non_nullable
              as TimeRange,
    ));
  }
}

/// @nodoc

class _$FilterByTimeRangeEventImpl
    with DiagnosticableTreeMixin
    implements FilterByTimeRangeEvent {
  const _$FilterByTimeRangeEventImpl(this.timeRange);

  @override
  final TimeRange timeRange;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailyReportEvent.filterByTimeRange(timeRange: $timeRange)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DailyReportEvent.filterByTimeRange'))
      ..add(DiagnosticsProperty('timeRange', timeRange));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterByTimeRangeEventImpl &&
            (identical(other.timeRange, timeRange) ||
                other.timeRange == timeRange));
  }

  @override
  int get hashCode => Object.hash(runtimeType, timeRange);

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterByTimeRangeEventImplCopyWith<_$FilterByTimeRangeEventImpl>
      get copyWith => __$$FilterByTimeRangeEventImplCopyWithImpl<
          _$FilterByTimeRangeEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(int? branchId) filterByBranch,
    required TResult Function(int? cashBoxId) filterByCashBox,
    required TResult Function(TimeRange timeRange) filterByTimeRange,
  }) {
    return filterByTimeRange(timeRange);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(int? branchId)? filterByBranch,
    TResult? Function(int? cashBoxId)? filterByCashBox,
    TResult? Function(TimeRange timeRange)? filterByTimeRange,
  }) {
    return filterByTimeRange?.call(timeRange);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(int? branchId)? filterByBranch,
    TResult Function(int? cashBoxId)? filterByCashBox,
    TResult Function(TimeRange timeRange)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (filterByTimeRange != null) {
      return filterByTimeRange(timeRange);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDataEvent value) loadData,
    required TResult Function(FilterByBranchEvent value) filterByBranch,
    required TResult Function(FilterByCashBoxEvent value) filterByCashBox,
    required TResult Function(FilterByTimeRangeEvent value) filterByTimeRange,
  }) {
    return filterByTimeRange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDataEvent value)? loadData,
    TResult? Function(FilterByBranchEvent value)? filterByBranch,
    TResult? Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult? Function(FilterByTimeRangeEvent value)? filterByTimeRange,
  }) {
    return filterByTimeRange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDataEvent value)? loadData,
    TResult Function(FilterByBranchEvent value)? filterByBranch,
    TResult Function(FilterByCashBoxEvent value)? filterByCashBox,
    TResult Function(FilterByTimeRangeEvent value)? filterByTimeRange,
    required TResult orElse(),
  }) {
    if (filterByTimeRange != null) {
      return filterByTimeRange(this);
    }
    return orElse();
  }
}

abstract class FilterByTimeRangeEvent implements DailyReportEvent {
  const factory FilterByTimeRangeEvent(final TimeRange timeRange) =
      _$FilterByTimeRangeEventImpl;

  TimeRange get timeRange;

  /// Create a copy of DailyReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterByTimeRangeEventImplCopyWith<_$FilterByTimeRangeEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DailyReportState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)
        loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyReportStateCopyWith<$Res> {
  factory $DailyReportStateCopyWith(
          DailyReportState value, $Res Function(DailyReportState) then) =
      _$DailyReportStateCopyWithImpl<$Res, DailyReportState>;
}

/// @nodoc
class _$DailyReportStateCopyWithImpl<$Res, $Val extends DailyReportState>
    implements $DailyReportStateCopyWith<$Res> {
  _$DailyReportStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$DailyReportStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl with DiagnosticableTreeMixin implements _Loading {
  const _$LoadingImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailyReportState.loading()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'DailyReportState.loading'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements DailyReportState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<BranchModel> branches,
      List<ListCashBoxesModel> cashBoxes,
      List<ListActiveEodModel> eodSessions,
      DailyReportData reportData,
      int? selectedBranchId,
      int? selectedCashBoxId,
      TimeRange selectedTimeRange});
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$DailyReportStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? branches = null,
    Object? cashBoxes = null,
    Object? eodSessions = null,
    Object? reportData = null,
    Object? selectedBranchId = freezed,
    Object? selectedCashBoxId = freezed,
    Object? selectedTimeRange = null,
  }) {
    return _then(_$LoadedImpl(
      branches: null == branches
          ? _value._branches
          : branches // ignore: cast_nullable_to_non_nullable
              as List<BranchModel>,
      cashBoxes: null == cashBoxes
          ? _value._cashBoxes
          : cashBoxes // ignore: cast_nullable_to_non_nullable
              as List<ListCashBoxesModel>,
      eodSessions: null == eodSessions
          ? _value._eodSessions
          : eodSessions // ignore: cast_nullable_to_non_nullable
              as List<ListActiveEodModel>,
      reportData: null == reportData
          ? _value.reportData
          : reportData // ignore: cast_nullable_to_non_nullable
              as DailyReportData,
      selectedBranchId: freezed == selectedBranchId
          ? _value.selectedBranchId
          : selectedBranchId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedCashBoxId: freezed == selectedCashBoxId
          ? _value.selectedCashBoxId
          : selectedCashBoxId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedTimeRange: null == selectedTimeRange
          ? _value.selectedTimeRange
          : selectedTimeRange // ignore: cast_nullable_to_non_nullable
              as TimeRange,
    ));
  }
}

/// @nodoc

class _$LoadedImpl with DiagnosticableTreeMixin implements _Loaded {
  const _$LoadedImpl(
      {required final List<BranchModel> branches,
      required final List<ListCashBoxesModel> cashBoxes,
      required final List<ListActiveEodModel> eodSessions,
      required this.reportData,
      this.selectedBranchId,
      this.selectedCashBoxId,
      this.selectedTimeRange = TimeRange.year})
      : _branches = branches,
        _cashBoxes = cashBoxes,
        _eodSessions = eodSessions;

  final List<BranchModel> _branches;
  @override
  List<BranchModel> get branches {
    if (_branches is EqualUnmodifiableListView) return _branches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_branches);
  }

  final List<ListCashBoxesModel> _cashBoxes;
  @override
  List<ListCashBoxesModel> get cashBoxes {
    if (_cashBoxes is EqualUnmodifiableListView) return _cashBoxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cashBoxes);
  }

  final List<ListActiveEodModel> _eodSessions;
  @override
  List<ListActiveEodModel> get eodSessions {
    if (_eodSessions is EqualUnmodifiableListView) return _eodSessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_eodSessions);
  }

  @override
  final DailyReportData reportData;
  @override
  final int? selectedBranchId;
  @override
  final int? selectedCashBoxId;
  @override
  @JsonKey()
  final TimeRange selectedTimeRange;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailyReportState.loaded(branches: $branches, cashBoxes: $cashBoxes, eodSessions: $eodSessions, reportData: $reportData, selectedBranchId: $selectedBranchId, selectedCashBoxId: $selectedCashBoxId, selectedTimeRange: $selectedTimeRange)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DailyReportState.loaded'))
      ..add(DiagnosticsProperty('branches', branches))
      ..add(DiagnosticsProperty('cashBoxes', cashBoxes))
      ..add(DiagnosticsProperty('eodSessions', eodSessions))
      ..add(DiagnosticsProperty('reportData', reportData))
      ..add(DiagnosticsProperty('selectedBranchId', selectedBranchId))
      ..add(DiagnosticsProperty('selectedCashBoxId', selectedCashBoxId))
      ..add(DiagnosticsProperty('selectedTimeRange', selectedTimeRange));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            const DeepCollectionEquality().equals(other._branches, _branches) &&
            const DeepCollectionEquality()
                .equals(other._cashBoxes, _cashBoxes) &&
            const DeepCollectionEquality()
                .equals(other._eodSessions, _eodSessions) &&
            (identical(other.reportData, reportData) ||
                other.reportData == reportData) &&
            (identical(other.selectedBranchId, selectedBranchId) ||
                other.selectedBranchId == selectedBranchId) &&
            (identical(other.selectedCashBoxId, selectedCashBoxId) ||
                other.selectedCashBoxId == selectedCashBoxId) &&
            (identical(other.selectedTimeRange, selectedTimeRange) ||
                other.selectedTimeRange == selectedTimeRange));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_branches),
      const DeepCollectionEquality().hash(_cashBoxes),
      const DeepCollectionEquality().hash(_eodSessions),
      reportData,
      selectedBranchId,
      selectedCashBoxId,
      selectedTimeRange);

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(branches, cashBoxes, eodSessions, reportData,
        selectedBranchId, selectedCashBoxId, selectedTimeRange);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(branches, cashBoxes, eodSessions, reportData,
        selectedBranchId, selectedCashBoxId, selectedTimeRange);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(branches, cashBoxes, eodSessions, reportData,
          selectedBranchId, selectedCashBoxId, selectedTimeRange);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements DailyReportState {
  const factory _Loaded(
      {required final List<BranchModel> branches,
      required final List<ListCashBoxesModel> cashBoxes,
      required final List<ListActiveEodModel> eodSessions,
      required final DailyReportData reportData,
      final int? selectedBranchId,
      final int? selectedCashBoxId,
      final TimeRange selectedTimeRange}) = _$LoadedImpl;

  List<BranchModel> get branches;
  List<ListCashBoxesModel> get cashBoxes;
  List<ListActiveEodModel> get eodSessions;
  DailyReportData get reportData;
  int? get selectedBranchId;
  int? get selectedCashBoxId;
  TimeRange get selectedTimeRange;

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$DailyReportStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ErrorImpl with DiagnosticableTreeMixin implements _Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailyReportState.error(message: $message)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DailyReportState.error'))
      ..add(DiagnosticsProperty('message', message));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)
        loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(
            List<BranchModel> branches,
            List<ListCashBoxesModel> cashBoxes,
            List<ListActiveEodModel> eodSessions,
            DailyReportData reportData,
            int? selectedBranchId,
            int? selectedCashBoxId,
            TimeRange selectedTimeRange)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements DailyReportState {
  const factory _Error(final String message) = _$ErrorImpl;

  String get message;

  /// Create a copy of DailyReportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
