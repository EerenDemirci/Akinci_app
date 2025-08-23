// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_item_websocket_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListItemWebsocketResponse _$ListItemWebsocketResponseFromJson(
        Map<String, dynamic> json) =>
    ListItemWebsocketResponse(
      id: json['id'] as String,
      item: ItemEntity.fromJson(json['item'] as Map<String, dynamic>),
      purchase_unit_price: (json['purchase_unit_price'] as num?)?.toDouble(),
      purchased_at: json['purchased_at'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      quantityType: json['quantityType'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      purchased_by: json['purchased_by'] == null
          ? null
          : Auth.fromJson(json['purchased_by'] as Map<String, dynamic>),
      is_purchased: json['is_purchased'] as bool,
      created_by: Auth.fromJson(json['created_by'] as Map<String, dynamic>),
      created_at: json['created_at'] as String,
      attachment: ListItemAttachmentResponse.fromJson(
          json['attachment'] as Map<String, dynamic>),
      is_deleted: json['is_deleted'] as bool,
    );

Map<String, dynamic> _$ListItemWebsocketResponseToJson(
        ListItemWebsocketResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'item': instance.item,
      'purchase_unit_price': instance.purchase_unit_price,
      'purchased_at': instance.purchased_at,
      'quantity': instance.quantity,
      'quantityType': instance.quantityType,
      'unitPrice': instance.unitPrice,
      'purchased_by': instance.purchased_by,
      'is_purchased': instance.is_purchased,
      'created_by': instance.created_by,
      'created_at': instance.created_at,
      'attachment': instance.attachment,
      'is_deleted': instance.is_deleted,
    };

ItemEntity _$ItemEntityFromJson(Map<String, dynamic> json) => ItemEntity(
      id: json['id'] as String,
      isActive: json['isActive'] as bool,
      isDefault: json['isDefault'] as bool,
      name: json['name'] as String,
      createdAt: json['createdAt'] as String,
      related_workspace: json['related_workspace'] as String?,
      updatedAt: json['updatedAt'] as String,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$ItemEntityToJson(ItemEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'isActive': instance.isActive,
      'isDefault': instance.isDefault,
      'name': instance.name,
      'createdAt': instance.createdAt,
      'related_workspace': instance.related_workspace,
      'updatedAt': instance.updatedAt,
      'icon': instance.icon,
    };

Auth _$AuthFromJson(Map<String, dynamic> json) => Auth(
      email: json['email'] as String?,
      firstname: json['firstname'] as String?,
      id: json['id'] as String?,
      lastname: json['lastname'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$AuthToJson(Auth instance) => <String, dynamic>{
      'email': instance.email,
      'firstname': instance.firstname,
      'id': instance.id,
      'lastname': instance.lastname,
      'avatar': instance.avatar,
    };

ListItemAttachmentResponse _$ListItemAttachmentResponseFromJson(
        Map<String, dynamic> json) =>
    ListItemAttachmentResponse(
      description: json['description'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$ListItemAttachmentResponseToJson(
        ListItemAttachmentResponse instance) =>
    <String, dynamic>{
      'description': instance.description,
      'image': instance.image,
    };
