// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_cash_boxes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListCashBoxesModelImpl _$$ListCashBoxesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ListCashBoxesModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      type: Type.fromJson(json['type'] as Map<String, dynamic>),
      currency: Currency.fromJson(json['currency'] as Map<String, dynamic>),
      branchId: (json['branch_id'] as num).toInt(),
      color: json['color'] as String,
      iban: json['iban'],
      isActive: json['is_active'] as bool,
      balance: (json['balance'] as num).toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      branch: Branch.fromJson(json['branch'] as Map<String, dynamic>),
      hasActiveSession: json['has_active_session'] as bool,
      activeSession: json['active_session'] == null
          ? null
          : ActiveSession.fromJson(
              json['active_session'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ListCashBoxesModelImplToJson(
        _$ListCashBoxesModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'currency': instance.currency,
      'branch_id': instance.branchId,
      'color': instance.color,
      'iban': instance.iban,
      'is_active': instance.isActive,
      'balance': instance.balance,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'branch': instance.branch,
      'has_active_session': instance.hasActiveSession,
      'active_session': instance.activeSession,
    };

_$ActiveSessionImpl _$$ActiveSessionImplFromJson(Map<String, dynamic> json) =>
    _$ActiveSessionImpl(
      id: (json['id'] as num).toInt(),
      sessionDate: DateTime.parse(json['session_date'] as String),
      openedAt: DateTime.parse(json['opened_at'] as String),
      status:
          ActiveSessionStatus.fromJson(json['status'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ActiveSessionImplToJson(_$ActiveSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session_date': instance.sessionDate.toIso8601String(),
      'opened_at': instance.openedAt.toIso8601String(),
      'status': instance.status,
    };

_$ActiveSessionStatusImpl _$$ActiveSessionStatusImplFromJson(
        Map<String, dynamic> json) =>
    _$ActiveSessionStatusImpl(
      value: json['value'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$$ActiveSessionStatusImplToJson(
        _$ActiveSessionStatusImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
    };

_$BranchImpl _$$BranchImplFromJson(Map<String, dynamic> json) => _$BranchImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$BranchImplToJson(_$BranchImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'is_active': instance.isActive,
    };

_$CurrencyImpl _$$CurrencyImplFromJson(Map<String, dynamic> json) =>
    _$CurrencyImpl(
      value: json['value'] as String,
      label: json['label'] as String,
      symbol: json['symbol'] as String,
    );

Map<String, dynamic> _$$CurrencyImplToJson(_$CurrencyImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
      'symbol': instance.symbol,
    };

_$TypeImpl _$$TypeImplFromJson(Map<String, dynamic> json) => _$TypeImpl(
      value: json['value'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$$TypeImplToJson(_$TypeImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
    };

_$MetaImpl _$$MetaImplFromJson(Map<String, dynamic> json) => _$MetaImpl(
      searchableColumns: (json['searchableColumns'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      sortableColumns: (json['sortableColumns'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      filters: json['filters'],
      availableFilters: (json['availableFilters'] as List<dynamic>)
          .map((e) => AvailableFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      exportables: json['exportables'] as List<dynamic>,
      aggregations: json['aggregations'],
      scoutEnabled: json['scoutEnabled'] as bool,
      currentPage: (json['current_page'] as num).toInt(),
      lastPage: (json['last_page'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      perPage: (json['per_page'] as num).toInt(),
      from: (json['from'] as num?)?.toInt(),
      to: (json['to'] as num?)?.toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      perPageOptions: (json['per_page_options'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      prefix: json['prefix'] as String,
      debounceDelay: (json['debounceDelay'] as num).toInt(),
    );

Map<String, dynamic> _$$MetaImplToJson(_$MetaImpl instance) =>
    <String, dynamic>{
      'searchableColumns': instance.searchableColumns,
      'sortableColumns': instance.sortableColumns,
      'filters': instance.filters,
      'availableFilters': instance.availableFilters,
      'exportables': instance.exportables,
      'aggregations': instance.aggregations,
      'scoutEnabled': instance.scoutEnabled,
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'total': instance.total,
      'per_page': instance.perPage,
      'from': instance.from,
      'to': instance.to,
      'total_pages': instance.totalPages,
      'per_page_options': instance.perPageOptions,
      'prefix': instance.prefix,
      'debounceDelay': instance.debounceDelay,
    };

_$AvailableFilterImpl _$$AvailableFilterImplFromJson(
        Map<String, dynamic> json) =>
    _$AvailableFilterImpl(
      type: json['type'] as String,
      column: json['column'] as String,
      label: json['label'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => Type.fromJson(e as Map<String, dynamic>))
          .toList(),
      availableFilterDefault: json['default'],
      multiple: json['multiple'] as bool,
      placeholder: json['placeholder'] as String,
      selectedValue: json['selectedValue'],
    );

Map<String, dynamic> _$$AvailableFilterImplToJson(
        _$AvailableFilterImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'column': instance.column,
      'label': instance.label,
      'options': instance.options,
      'default': instance.availableFilterDefault,
      'multiple': instance.multiple,
      'placeholder': instance.placeholder,
      'selectedValue': instance.selectedValue,
    };
