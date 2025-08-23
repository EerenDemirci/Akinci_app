import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

customToastNotification(BuildContext context, String message, ToastificationType type) {
  toastification.show(
    context: context,
    type: type,
    title: Text(message),
    autoCloseDuration: const Duration(seconds: 5),
  );
}
