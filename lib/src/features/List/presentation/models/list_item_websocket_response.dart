import 'package:json_annotation/json_annotation.dart';

part 'list_item_websocket_response.g.dart';

// Helper class for date parsing when needed
class DateHelper {
  static DateTime? parseDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;

    try {
      // First try standard ISO format
      return DateTime.parse(dateString);
    } catch (e) {
      // Handle the specific format: "Tue Jul 29 2025 14:03:46 GMT+0000 (Coordinated Universal Time)"
      if (dateString.contains('GMT+0000') || dateString.contains('Coordinated Universal Time')) {
        // Extract the date part and parse it
        final dateMatch = RegExp(r'(\w{3}\s+\w{3}\s+\d{1,2}\s+\d{4}\s+\d{2}:\d{2}:\d{2})').firstMatch(dateString);
        if (dateMatch != null) {
          final dateStr = dateMatch.group(1)!;
          // Parse the date string (e.g., "Tue Jul 29 2025 14:03:46")
          final parts = dateStr.split(' ');
          if (parts.length >= 5) {
            final dayName = parts[0]; // Tue
            final monthName = parts[1]; // Jul
            final day = int.parse(parts[2]); // 29
            final year = int.parse(parts[3]); // 2025
            final timeParts = parts[4].split(':'); // 14:03:46
            final hour = int.parse(timeParts[0]);
            final minute = int.parse(timeParts[1]);
            final second = int.parse(timeParts[2]);

            // Convert month name to number
            final monthMap = {
              'Jan': 1,
              'Feb': 2,
              'Mar': 3,
              'Apr': 4,
              'May': 5,
              'Jun': 6,
              'Jul': 7,
              'Aug': 8,
              'Sep': 9,
              'Oct': 10,
              'Nov': 11,
              'Dec': 12
            };

            final month = monthMap[monthName];
            if (month != null) {
              return DateTime.utc(year, month, day, hour, minute, second);
            }
          }
        }
      }

      // If all else fails, return null
      print('Warning: Unable to parse date: $dateString');
      return null;
    }
  }
}

@JsonSerializable()
class ListItemWebsocketResponse {
  final String id;
  final ItemEntity item;
  final double? purchase_unit_price;
  final String? purchased_at;
  final int quantity;
  final String quantityType;
  final double unitPrice;
  final Auth? purchased_by;
  final bool is_purchased;
  final Auth created_by;
  final String created_at;
  final ListItemAttachmentResponse attachment;
  final bool is_deleted;

  ListItemWebsocketResponse({
    required this.id,
    required this.item,
    this.purchase_unit_price,
    this.purchased_at,
    required this.quantity,
    required this.quantityType,
    required this.unitPrice,
    this.purchased_by,
    required this.is_purchased,
    required this.created_by,
    required this.created_at,
    required this.attachment,
    required this.is_deleted,
  });

  // Helper methods to get parsed dates when needed
  DateTime? get purchasedAt => DateHelper.parseDate(purchased_at);
  DateTime get createdAt => DateHelper.parseDate(created_at) ?? DateTime.now();

  factory ListItemWebsocketResponse.fromJson(Map<String, dynamic> json) => _$ListItemWebsocketResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ListItemWebsocketResponseToJson(this);
}

@JsonSerializable()
class ItemEntity {
  final String id;
  final bool isActive;
  final bool isDefault;
  final String name;
  final String createdAt;
  final String? related_workspace;
  final String updatedAt;
  final String? icon;

  ItemEntity({
    required this.id,
    required this.isActive,
    required this.isDefault,
    required this.name,
    required this.createdAt,
    this.related_workspace,
    required this.updatedAt,
    this.icon,
  });

  // Helper methods to get parsed dates when needed
  DateTime get createdAtParsed => DateHelper.parseDate(createdAt) ?? DateTime.now();
  DateTime get updatedAtParsed => DateHelper.parseDate(updatedAt) ?? DateTime.now();

  factory ItemEntity.fromJson(Map<String, dynamic> json) => _$ItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ItemEntityToJson(this);
}

@JsonSerializable()
class Auth {
  final String? email;
  final String? firstname;
  final String? id;
  final String? lastname;
  final String? avatar;

  Auth({
    required this.email,
    required this.firstname,
    this.id,
    required this.lastname,
    this.avatar,
  });

  factory Auth.fromJson(Map<String, dynamic> json) => _$AuthFromJson(json);

  Map<String, dynamic> toJson() => _$AuthToJson(this);
}

@JsonSerializable()
class ListItemAttachmentResponse {
  final String? description;
  final String? image;

  ListItemAttachmentResponse({
    required this.description,
    required this.image,
  });

  factory ListItemAttachmentResponse.fromJson(Map<String, dynamic> json) => _$ListItemAttachmentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ListItemAttachmentResponseToJson(this);
}
