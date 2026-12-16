import '../constants/app_strings.dart';

/// Validators جاهزة لـ TextFormField.
/// TextFormField(validator: Validators.email)
class Validators {
  Validators._();

  static String? required(String? v, [String? message]) =>
      (v == null || v.trim().isEmpty) ? (message ?? AppStrings.requiredField) : null;

  static String? email(String? v) {
    if (required(v) != null) return AppStrings.requiredField;
    final ok = RegExp(r'^[\w.+\-]+@[\w\-]+\.[\w.\-]{2,}$').hasMatch(v!.trim());
    return ok ? null : AppStrings.invalidEmail;
  }

  /// أرقام مصرية: 01XXXXXXXXX. عدّل الـ regex لدولتك.
  static String? phone(String? v) {
    if (required(v) != null) return AppStrings.requiredField;
    final ok = RegExp(r'^01[0125][0-9]{8}$').hasMatch(v!.trim());
    return ok ? null : AppStrings.invalidPhone;
  }

  static String? password(String? v) {
    if (required(v) != null) return AppStrings.requiredField;
    final ok = v!.length >= 8 && RegExp(r'[A-Za-z]').hasMatch(v) && RegExp(r'\d').hasMatch(v);
    return ok ? null : AppStrings.weakPassword;
  }

  static String? Function(String?) confirmPassword(String Function() original) =>
      (v) => v == original() ? null : AppStrings.passwordsNotMatch;

  static String? Function(String?) minLength(int n) =>
      (v) => (v ?? '').trim().length >= n ? null : 'الحد الأدنى $n أحرف';
}
