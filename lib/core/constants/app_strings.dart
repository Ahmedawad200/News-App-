/// نصوص ثابتة. لو المشروع بلغتين استخدم easy_localization أو intl بدل الملف ده.
class AppStrings {
  AppStrings._();

  static const String retry = 'إعادة المحاولة';
  static const String loading = 'جاري التحميل...';
  static const String noData = 'لا توجد بيانات';
  static const String somethingWrong = 'حدث خطأ ما';

  // Validation
  static const String requiredField = 'هذا الحقل مطلوب';
  static const String invalidEmail = 'البريد الإلكتروني غير صحيح';
  static const String invalidPhone = 'رقم الهاتف غير صحيح';
  static const String weakPassword = 'كلمة المرور يجب ألا تقل عن 8 أحرف وتحتوي على حرف ورقم';
  static const String passwordsNotMatch = 'كلمتا المرور غير متطابقتين';

  // Network
  static const String noInternet = 'لا يوجد اتصال بالإنترنت';
  static const String timeout = 'انتهت مهلة الاتصال، حاول مرة أخرى';
  static const String serverError = 'خطأ في السيرفر، حاول لاحقًا';
  static const String unauthorized = 'انتهت الجلسة، سجّل الدخول مرة أخرى';
}
