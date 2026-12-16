import 'package:flutter/material.dart';

extension ContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get text => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Size get size => MediaQuery.sizeOf(this);
  double get width => size.width;
  double get height => size.height;
  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;

  void hideKeyboard() => FocusScope.of(this).unfocus();

  void showSnack(String message, {bool error = false}) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: error ? Colors.red.shade600 : null,
      ));
  }
}

extension StringX on String? {
  bool get isNullOrEmpty => this == null || this!.trim().isEmpty;
  String get orEmpty => this ?? '';

  String get capitalize =>
      orEmpty.isEmpty ? '' : '${this![0].toUpperCase()}${this!.substring(1)}';

  /// تحويل الأرقام العربية إلى إنجليزية.
  String get toEnglishDigits {
    const ar = '٠١٢٣٤٥٦٧٨٩';
    var s = orEmpty;
    for (var i = 0; i < ar.length; i++) {
      s = s.replaceAll(ar[i], '$i');
    }
    return s;
  }
}

extension DateTimeX on DateTime {
  String get ymd =>
      '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
  String get hm =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  bool get isToday {
    final n = DateTime.now();
    return n.year == year && n.month == month && n.day == day;
  }
}

extension NumX on num {
  SizedBox get h => SizedBox(height: toDouble());
  SizedBox get w => SizedBox(width: toDouble());
}

extension ListX<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
  T? firstWhereOrNull(bool Function(T) test) {
    for (final e in this) {
      if (test(e)) return e;
    }
    return null;
  }
}
