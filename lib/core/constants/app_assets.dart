/// مسارات الصور والأيقونات والأنيميشن.
/// لا تنسى تضيف الفولدرات في pubspec.yaml تحت assets.
class AppAssets {
  AppAssets._();

  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';
  static const String _lottie = 'assets/lottie';

  static const String logo = '$_images/logo.png';
  static const String placeholder = '$_images/placeholder.png';
  static const String onboarding1 = '$_images/onboarding_1.png';

  static const String iconHome = '$_icons/home.svg';

  static const String loadingAnim = '$_lottie/loading.json';
}
