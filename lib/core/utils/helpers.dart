import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Logger بسيط: بيطبع في الـ debug بس.
class Log {
  Log._();
  static void d(Object? msg, [String tag = 'APP']) {
    if (kDebugMode) debugPrint('[$tag] $msg');
  }

  static void e(Object? msg, [StackTrace? st]) {
    if (kDebugMode) debugPrint('[ERROR] $msg${st != null ? '\n$st' : ''}');
  }
}

/// Debouncer للبحث: بيستنى المستخدم يوقف كتابة.
/// final _d = Debouncer(); onChanged: (v) => _d.run(() => search(v));
class Debouncer {
  final Duration delay;
  Timer? _timer;
  Debouncer({this.delay = const Duration(milliseconds: 500)});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() => _timer?.cancel();
}

/// ديالوج تأكيد: if (await confirmDialog(context, title: 'حذف؟')) ...
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  String? message,
  String confirmText = 'تأكيد',
  String cancelText = 'إلغاء',
}) async {
  final res = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(title),
      content: message == null ? null : Text(message),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(cancelText)),
        TextButton(onPressed: () => Navigator.pop(context, true), child: Text(confirmText)),
      ],
    ),
  );
  return res ?? false;
}
