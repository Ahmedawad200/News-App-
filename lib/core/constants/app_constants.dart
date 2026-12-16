/// ثوابت عامة للمشروع.
class AppConstants {
  AppConstants._();

  static const String appName = 'My App';
  static const String baseUrl = 'https://api.example.com/v1';

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 20);

  static const int pageSize = 20;
  static const String defaultLocale = 'ar';

  // مفاتيح التخزين
  static const String tokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String localeKey = 'locale';
  static const String onboardingKey = 'onboarding_done';
}
