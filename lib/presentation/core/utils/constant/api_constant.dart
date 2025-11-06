import '../../../../flavors.dart';

class ApiConstant {
  static String get baseUrl {
    switch (Flavors.current) {
      case AppFlavor.staging:
        return 'https://angella-nevoid-becalmingly.ngrok-free.dev/api/v1';
      case AppFlavor.production:
        return 'https://api.mqfm.id/api/v1';
    }
  }
}
