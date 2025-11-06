enum AppFlavor {
  staging,
  production,
}

class Flavors {
  static const AppFlavor current = AppFlavor.staging;

  static String get name => current.name;

  static String get title {
    switch (current) {
      case AppFlavor.staging:
        return 'MQFM (Staging)';
      case AppFlavor.production:
        return 'MQFM';
    }
  }
}
