// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BranchModelImpl _$$BranchModelImplFromJson(Map<String, dynamic> json) =>
    _$BranchModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      address: json['address'],
      city: json['city'],
      district: json['district'],
      postalCode: json['postal_code'],
      phone: json['phone'],
      email: json['email'],
      taxOffice: json['tax_office'],
      taxNumber: json['tax_number'],
      isDefault: json['is_default'] as bool,
      isRetail: json['is_retail'] as bool,
      isActive: json['is_active'] as bool,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$$BranchModelImplToJson(_$BranchModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'city': instance.city,
      'district': instance.district,
      'postal_code': instance.postalCode,
      'phone': instance.phone,
      'email': instance.email,
      'tax_office': instance.taxOffice,
      'tax_number': instance.taxNumber,
      'is_default': instance.isDefault,
      'is_retail': instance.isRetail,
      'is_active': instance.isActive,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
