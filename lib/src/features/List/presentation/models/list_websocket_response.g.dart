// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_websocket_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListWebsocketResponse _$ListWebsocketResponseFromJson(
        Map<String, dynamic> json) =>
    ListWebsocketResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      createdAt: json['createdAt'] as String,
      deleted_at: json['deleted_at'] as String?,
      done_at: json['done_at'] as String?,
      isActive: json['isActive'],
      itemCount: json['itemCount'],
      itemsBought: json['itemsBought'],
      progress: json['progress'],
      creator: Auth.fromJson(json['creator'] as Map<String, dynamic>),
      lastUpdater: json['lastUpdater'] == null
          ? null
          : Auth.fromJson(json['lastUpdater'] as Map<String, dynamic>),
      guest_users: (json['guest_users'] as List<dynamic>)
          .map((e) => Auth.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListWebsocketResponseToJson(
        ListWebsocketResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt,
      'deleted_at': instance.deleted_at,
      'done_at': instance.done_at,
      'isActive': instance.isActive,
      'itemCount': instance.itemCount,
      'itemsBought': instance.itemsBought,
      'progress': instance.progress,
      'creator': instance.creator,
      'lastUpdater': instance.lastUpdater,
      'guest_users': instance.guest_users,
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
