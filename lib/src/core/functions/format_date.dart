import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/src/core/network/config.dart';

Future<String> formatDate(String timestamp, {bool day = false}) async {
  try {
    final language = await getLanguage();
    DateTime date;
    if (timestamp.contains('T')) {
      // Handle ISO 8601 format (e.g., "2025-04-04T08:43:29.395Z")
      date = DateTime.parse(timestamp);
    } else {
      // Handle millisecond timestamp
      date = DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
    }
    return day ? DateFormat('dd', language).format(date) : DateFormat('dd MMM, HH:mm', language).format(date);
  } catch (e) {
    return timestamp;
  }
}

Future<String> getLanguage() async {
  final language = await Config.storage.read(key: 'accept-language') ?? 'en';
  return language;
}
