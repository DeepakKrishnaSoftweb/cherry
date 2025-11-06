import 'dart:developer';

import 'package:cherry/routes/app_routes.dart';
import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart' hide State;
import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/address_model.dart';
import '../models/message_model.dart';
import '../models/state_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constant_ui/universal_text.dart';
import '../utils/constants/app_constants/app_strings.dart';

class AddressController extends GetxController {
  final address1Controller = TextEditingController();
  final address2Controller = TextEditingController();
  final pinCodeController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();
  RxBool isLoading = false.obs;
  RxList<Address> addressList = <Address>[].obs;
  RxList<State> statesList = <State>[].obs;
  RxString defaultAddress = "".obs;
  RxBool isDefault = false.obs;
  RxString selectedState = ''.obs;

  void toggleDefault(bool? value) {
    isDefault.value = value ?? false;
  }

  void stateChange(value) {
    stateController.text = value;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    addresses();
    states();
    clearAddressField();
  }

  /// Add state from dropdown
  addState(value) {
    if (value != null) {
      stateController.text = value;
      update();
    }
  }

  /// Add city from dropdown
  addCity(value) {
    if (value != null) {
      cityController.text = value;
      update();
    }
  }

  /// State List
  Future<void> states() async {
    isLoading.value = true;
    final Result<StateData, MessageModel> data = await ApiClient.states();
    data.when(
      (data) {
        statesList.value = data.state!;
        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Address List
  Future<void> addresses() async {
    isLoading.value = true;
    final Result<AddressData, MessageModel> data;
    if (box.read("userRole") == "party") {
      data = await ApiClient.addressList();
    } else {
      data = await ApiClient.addressListByPartyId(box.read("partyId"));
    }

    data.when(
      (data) {
        addressList.value = data.address!;
        // defaultAddress.value =
        //     "${addressList.first.addressOne}, ${addressList.first.addressTwo}, ${addressList.first.city}, ${addressList.first.state}, ${addressList.first.country}, ${addressList.first.pincode}.";
        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  clearAddressField() {
    address1Controller.clear();
    address2Controller.clear();
    pinCodeController.clear();
    cityController.clear();
    selectedState.value = '';
    isDefault.value = false;
    update();
  }

  /// Address ById
  Future<void> addressById() async {
    isLoading.value = true;
    final Result<AddressesData, MessageModel> data =
        await ApiClient.addressById(box.read("addressId"));
    data.when(
      (data) {
        address1Controller.text = data.address!.addressOne.toString();
        address2Controller.text = data.address!.addressTwo.toString();
        selectedState.value = data.address!.state.toString();
        cityController.text = data.address!.city.toString();
        pinCodeController.text = data.address!.pincode.toString();
        isDefault.value = data.address!.isDefault!;
        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Delete Address
  Future<void> deleteAddress(String id) async {
    isLoading.value = true;
    final Result<bool, MessageModel> data = await ApiClient.deleteAddress(id);
    data.when(
      (data) {
        addresses();

        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Set Default
  Future<void> setDefault(String id) async {
    isLoading.value = true;
    final Map<String, dynamic> payload = {
      "address_id": id,
      "is_default": "yes",
    };
    final Result<bool, MessageModel> data = await ApiClient.setDefault(payload);
    data.when(
      (data) {
        addresses();

        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Add Address
  Future<void> addAddress() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload = {
      "address_one": address1Controller.text,
      "address_two": address2Controller.text,
      "city": cityController.text,
      "state": selectedState.value,
      "country": "India",
      "pincode": pinCodeController.text,
      "phone": box.read('userNumber'),
      "is_default": isDefault.value == false ? "no" : "yes",
    };

    log('Payload : $payload');
    final Result<bool, MessageModel> data = await ApiClient.addAddress(payload);
    data.when(
      (data) {
        isLoading.value = false;
        addresses();
        update();
        clearAddressField();
        Get.back();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  /// Update Address
  Future<void> updateAddress() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload = {
      "address_one": address1Controller.text,
      "address_two": address2Controller.text,
      "city": cityController.text,
      "state": selectedState.value,
      "country": "India",
      "pincode": pinCodeController.text,
      "phone": box.read('userNumber'),
      "is_default": isDefault.value == false ? "no" : "yes",
    };

    log('Payload : $payload');
    final Result<bool, MessageModel> data = await ApiClient.updateAddress(
      payload,
      box.read("addressId"),
    );
    data.when(
      (data) {
        isLoading.value = false;
        addresses();
        clearAddressField();
        update();
        Get.back();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  /// Transport Update Address
  Future<void> transportUpdateAddress() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload = {
      "address_one": address1Controller.text,
    };

    log('Payload : $payload');
    final Result<bool, MessageModel> data = await ApiClient.updateAddress(
      payload,
      box.read("addressId"),
    );
    data.when(
      (data) {
        isLoading.value = false;
        addresses();
        clearAddressField();
        update();
        Get.back();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  void showActions(context, id, type) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              _bottomSheetOption(
                icon: Icons.settings_accessibility_outlined,
                text: "Set As Default",
                onTap: () async {
                  setDefault(id.toString());
                  update();
                  Get.back();
                },
              ),
              //SizedBox(height: Get.height * 0.01),
              _bottomSheetOption(
                icon: Icons.edit,
                text: "Edit",
                onTap: () async {
                  storage.addressId(id.toString());
                  addressById();
                  update();
                  Get.back();
                  Get.toNamed(
                    AppRoutes.addAddress,
                    arguments: {"isEdit": type == "transport" ? "2" : "1"},
                  );
                },
              ),
              //  SizedBox(height: Get.height * 0.01),
              _bottomSheetOption(
                icon: Icons.delete,
                text: "Delete",
                onTap: () async {
                  deleteAddress(id.toString());
                  update();
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bottomSheetOption({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Icon(icon, color: ColorPalette.primaryColor),
              const SizedBox(width: 10),
              UniversalText(text: text, fontSize: 18),
            ],
          ),
        ),
      ),
    );
  }
}
