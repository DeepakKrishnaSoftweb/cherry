import 'dart:developer';

import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class ProductController extends GetxController {
  // RxBool isLoading = false.obs;
  // RxList<Products> products = <Products>[].obs;
  // RxList<KattaTypes> kattaTypes = <KattaTypes>[].obs;
  // RxInt cartCount = 0.obs;
  // List<Map<String, dynamic>> types = [
  //   {"id": 1, "name": "10 kg"},
  //   {"id": 2, "name": "30 kg"},
  //   {"id": 3, "name": "50 kg"},
  // ];
  //
  // Map<String, dynamic>? selectedType;
  //
  // changeDropdown(Map<String, dynamic>? value) {
  //   selectedType = value;
  //   update();
  // }
  //
  // @override
  // void onInit() {
  //   super.onInit();
  //   product();
  // }
  //
  // /// Product
  // Future<void> product() async {
  //   isLoading.value = true;
  //   final Result<ProductData, MessageModel> data;
  //   if (box.read("userRole") == "party") {
  //     data = await ApiClient.productList();
  //   } else {
  //     data = await ApiClient.productListByPartyId(box.read("partyId"));
  //   }
  //
  //   data.when(
  //     (data) {
  //       products.value = data.data!.products!;
  //       kattaTypes.value = data.data!.kattaTypes!;
  //       cartCount.value = data.data!.cartCount!;
  //       isLoading.value = false;
  //       update();
  //     },
  //     (error) {
  //       UiConstants.errorSnackBar(
  //         title: 'Error!',
  //         message: error.message.toString(),
  //       );
  //     },
  //   );
  // }
  //
  // /// kattatype update
  // Future<void> kattaTypeUpdate({
  //   required String productId,
  //   required String kattaTypeId,
  // }) async {
  //   //isLoading.value = true;
  //   update();
  //   final Map<String, dynamic> payload;
  //   if (box.read("userRole") == "party") {
  //     payload = {"product_id": productId, "kattatype_id": kattaTypeId};
  //   } else {
  //     payload = {
  //       "product_id": productId,
  //       "kattatype_id": kattaTypeId,
  //       "party_id": box.read("partyId"),
  //     };
  //   }
  //
  //   log('Payload : $payload');
  //   final Result<bool, MessageModel> data = await ApiClient.cartUpdateKattaType(
  //     payload,
  //   );
  //   data.when(
  //     (data) {
  //       //isLoading.value = false;
  //       product();
  //       //update();
  //     },
  //     (error) {
  //       UiConstants.errorSnackBar(
  //         title: 'Error!',
  //         message: error.message.toString(),
  //       );
  //       isLoading.value = false;
  //       update();
  //     },
  //   );
  // }
  //
  // /// Cart update
  // Future<void> cartUpdate({
  //   required String productId,
  //   required String kattaTypeId,
  //   required String action,
  // }) async {
  //   //isLoading.value = true;
  //   final Map<String, dynamic> payload;
  //   update();
  //   if (box.read("userRole") == "party") {
  //     payload = {
  //       "product_id": productId,
  //       "kattatype_id": kattaTypeId,
  //       "action": action,
  //     };
  //   } else {
  //     payload = {
  //       "product_id": productId,
  //       "kattatype_id": kattaTypeId,
  //       "action": action,
  //       "party_id": box.read("partyId"),
  //     };
  //   }
  //
  //   log('Payload : $payload');
  //   final Result<bool, MessageModel> data = await ApiClient.cartUpdate(payload);
  //   data.when(
  //     (data) {
  //       //isLoading.value = false;
  //       product();
  //       //update();
  //     },
  //     (error) {
  //       UiConstants.errorSnackBar(
  //         title: 'Error!',
  //         message: error.message.toString(),
  //       );
  //       isLoading.value = false;
  //       update();
  //     },
  //   );
  // }
  //
  // /// Refresh
  // Future pullToRefresh() async {
  //   product();
  // }
}
