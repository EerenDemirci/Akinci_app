// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_customers_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListCustomersModelImpl _$$ListCustomersModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ListCustomersModelImpl(
      id: (json['id'] as num).toInt(),
      fullName: json['full_name'] as String,
      balance:
          CustomerBalance.fromJson(json['balance'] as Map<String, dynamic>),
      type: json['type'] as String?,
      typeLabel: json['type_label'] as String?,
    );

Map<String, dynamic> _$$ListCustomersModelImplToJson(
        _$ListCustomersModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'balance': instance.balance,
      'type': instance.type,
      'type_label': instance.typeLabel,
    };

_$CustomerBalanceImpl _$$CustomerBalanceImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomerBalanceImpl(
      balance: json['balance'],
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$$CustomerBalanceImplToJson(
        _$CustomerBalanceImpl instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'currency': instance.currency,
    };
