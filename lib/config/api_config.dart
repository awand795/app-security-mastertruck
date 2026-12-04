class ApiConfig {
  /// Diatur saat build via `--dart-define=APP_ENV=dev` (atau default `prod`).
  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'prod',
  );
  static bool get isDev => appEnv.toLowerCase() == 'dev';
  static String get apiPrefix => isDev ? '/kim3' : '/mastertruck';

  // Gateway API Builder (Production /mastertruck/*, Development /kim3/*)
  static const String gatewayBaseUrl = 'http://94.237.69.119:8081/api/data';
  static const String gatewayApiKey = 'KIM3-SECURE-TOKEN-2026-X998A7B6C';

  // Login & logout dilakukan lewat API Gateway di atas agar backend auth bisa
  // diganti/ditambah tanpa mengubah APK. Kunci API DarkoPOS disimpan di gateway.
  static String get securityLoginPath => '$apiPrefix/security/login';
  static String get securityLogoutPath => '$apiPrefix/security/logout';
}
