import 'package:get_storage/get_storage.dart';

class Storage {
  final box = GetStorage();

  void setToken(String value) {
    box.write('Token', value);
  }

  void userId(String value) {
    box.write('userId', value);
  }

  void userName(String value) {
    box.write('userName', value);
  }

  void userNumber(String value) {
    box.write('userNumber', value);
  }

  void userEmail(String value) {
    box.write('userEmail', value);
  }

  void userRole(String value) {
    box.write('userRole', value);
  }

  void userProfile(String value) {
    box.write('userProfile', value);
  }

  void setDeviceToken(String value) => box.write('deviceToken', value);
}
