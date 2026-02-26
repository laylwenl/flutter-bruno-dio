class EnvConfig {
  static const String ENV = String.fromEnvironment('ENV', defaultValue: 'dev');

  static String get baseUrl {
    switch (ENV) {
      case 'prod':
        return 'https://api.production.com';
      case 'staging':
        return 'https://api.staging.com';
      default:
        return 'https://api.dev.com';
    }
  }
}
