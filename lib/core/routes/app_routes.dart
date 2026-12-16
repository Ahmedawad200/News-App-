import 'package:flutter/material.dart';

/// أسماء المسارات + مولّد Routes بدون أي package.
/// لو المشروع كبير استبدله بـ go_router وخلي الأسماء هي هي.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String settings = '/settings';

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// ضيف الشاشات هنا.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case splash:
      //   return _page(const SplashScreen(), settings);
      default:
        return _page(
          Scaffold(body: Center(child: Text('Route not found: ${settings.name}'))),
          settings,
        );
    }
  }

  static MaterialPageRoute _page(Widget child, RouteSettings settings) =>
      MaterialPageRoute(builder: (_) => child, settings: settings);
}

/// Navigation من غير context (مفيد في الـ interceptors والـ services).
class AppNavigator {
  AppNavigator._();

  static NavigatorState get _nav => AppRoutes.navigatorKey.currentState!;

  static Future<T?> push<T>(String route, {Object? args}) =>
      _nav.pushNamed<T>(route, arguments: args);

  static Future<T?> pushReplacement<T>(String route, {Object? args}) =>
      _nav.pushReplacementNamed<T, dynamic>(route, arguments: args);

  static Future<T?> pushAndClear<T>(String route, {Object? args}) =>
      _nav.pushNamedAndRemoveUntil<T>(route, (_) => false, arguments: args);

  static void pop<T>([T? result]) => _nav.pop<T>(result);
}
