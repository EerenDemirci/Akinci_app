import 'package:json_annotation/json_annotation.dart';

part 'list_websocket_response.g.dart';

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
class ListWebsocketResponse {
  final String id;
  final String name;
  final String createdAt;
  final String? deleted_at;
  final String? done_at;
  final dynamic isActive;
  final dynamic itemCount;
  final dynamic itemsBought;
  final dynamic progress;
  final Auth creator;
  final Auth? lastUpdater;
  final List<Auth> guest_users;

  ListWebsocketResponse({
    required this.id,
    required this.name,
    required this.createdAt,
    this.deleted_at,
    this.done_at,
    required this.isActive,
    required this.itemCount,
    required this.itemsBought,
    required this.progress,
    required this.creator,
    this.lastUpdater,
    required this.guest_users,
  });

  // Helper methods to get parsed dates when needed
  DateTime get createdAtParsed => DateHelper.parseDate(createdAt) ?? DateTime.now();
  DateTime? get deletedAt => DateHelper.parseDate(deleted_at);
  DateTime? get doneAt => DateHelper.parseDate(done_at);
  
  // Safe getters for dynamic fields
  bool get isActiveBool => isActive is bool ? isActive : (isActive == 'true' || isActive == true);
  int get itemCountInt => itemCount is int ? itemCount : (itemCount is String ? int.tryParse(itemCount) ?? 0 : 0);
  int get itemsBoughtInt => itemsBought is int ? itemsBought : (itemsBought is String ? int.tryParse(itemsBought) ?? 0 : 0);
  double get progressDouble => progress is double ? progress : (progress is int ? progress.toDouble() : (progress is String ? double.tryParse(progress) ?? 0.0 : 0.0));

  factory ListWebsocketResponse.fromJson(Map<String, dynamic> json) => _$ListWebsocketResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ListWebsocketResponseToJson(this);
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
