class Endpoints {
  static const String baseUrl = 'http://localhost:3000';
  static const String apiVersion = '/api/auth';
  static const String signUp = '$apiVersion/signup';
  static const String signIn = '$apiVersion/signin';
  static const String me = '$apiVersion/me';
  static const String update = '$apiVersion/update';
  static const String logout = '$apiVersion/logout';
  static const String refresh = '$apiVersion/refresh';
}
