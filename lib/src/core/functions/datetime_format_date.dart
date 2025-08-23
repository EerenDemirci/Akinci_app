import 'package:intl/intl.dart';

String formatDateDatetime(DateTime? date) {
  if (date == null) return '';

  final formatter = DateFormat('dd MMMM yyyy', 'tr_TR');
  return formatter.format(date);
}
