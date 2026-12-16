/// كل الـ endpoints في مكان واحد.
class ApiEndpoints {
  ApiEndpoints._();

  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refresh = '/auth/refresh';
  static const String profile = '/user/profile';

  static String userById(int id) => '/users/$id';
}
