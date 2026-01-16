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

  void userImage(String value) {
    box.write('userImage', value);
  }

  void userProfile(String value) {
    box.write('userProfile', value);
  }

  void billId(String value) {
    box.write('billId', value);
  }

  void chatId(String value) {
    box.write('chatId', value);
  }

  void partyId(String value) {
    box.write('partyId', value);
  }

  void orderId(String value) {
    box.write('orderId', value);
  }

  void addressId(String value) {
    box.write('addressId', value);
  }

  void brokerId(String value) {
    box.write('brokerId', value);
  }

  void categoryId(String value) {
    box.write('categoryId', value);
  }

  void subCategoryId(String value) {
    box.write('subCategoryId', value);
  }

  void setDeviceToken(String value) => box.write('deviceToken', value);
}
