import 'dart:developer';

import 'package:cherry/controllers/address_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/address_model.dart';
import '../models/cart_model.dart';
import '../models/message_model.dart';
import '../routes/app_routes.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';
import 'categories_controller.dart';

enum DeliveryMode { self, transport }

class CartController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<Cart> carts = <Cart>[].obs;
  RxDouble cartTotal = 0.0.obs;

  //ProductController productController = Get.put(ProductController());
  CategoriesController categoriesController = Get.put(CategoriesController());
  AddressController addressController = Get.put(AddressController());
  Rx<DeliveryMode> selectedMode = DeliveryMode.self.obs;
  RxString defaultAddress = "".obs;
  final transportController = TextEditingController();
  RxList<Address> addressList = <Address>[].obs;

  @override
  void onInit() {
    super.onInit();
    cart();
    addressController.addresses().then((_) {
      selectedModeChange();
    });
  }

  selectedModeChange() {
    if (addressController.addressList.isEmpty &&
        box.read("userRole") == "broker") {
      selectedMode.value = DeliveryMode.transport;
    }

    update();
  }

  /// Cart
  Future<void> cart() async {
    isLoading.value = true;

    final Result<CartData, MessageModel> data;
    if (box.read("userRole") == "party") {
      data = await ApiClient.cartList();
    } else {
      data = await ApiClient.cartListByPartyId(box.read("partyId"));
    }

    data.when(
      (data) {
        carts.value = data.cart!;
        if (carts.isNotEmpty && data.defaultAddress != null) {
          if (data.defaultAddress!.addressType == "transport") {
            defaultAddress.value = "${data.defaultAddress!.addressOne}.";
          } else {
            defaultAddress.value =
                "${data.defaultAddress!.addressOne}, ${data.defaultAddress!.addressTwo}, ${data.defaultAddress!.city}, ${data.defaultAddress!.state}, ${data.defaultAddress!.country}, ${data.defaultAddress!.pincode}.";
          }
        }

        double total = carts.fold(0.0, (sum, item) {
          final price = double.tryParse(item.price.toString()) ?? 0.0;
          final quantity = item.noOfKatta ?? 0;
          final kattaSize = item.kattatypeValue ?? 0;
          return sum + (price * quantity * kattaSize);
        });

        cartTotal.value = total;
        if (categoriesController.selectedCategory.value == "") {
          categoriesController.recommendedProduct();
        } else {
          categoriesController.product();
        }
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

  /// Cart Without loading
  Future<void> cartNoLoading() async {
    // isLoading.value = true;
    final Result<CartData, MessageModel> data;
    if (box.read("userRole") == "party") {
      data = await ApiClient.cartList();
    } else {
      data = await ApiClient.cartListByPartyId(box.read("partyId"));
    }

    data.when(
      (data) {
        carts.value = data.cart!;
        double total = carts.fold(0.0, (sum, item) {
          final price = double.tryParse(item.price.toString()) ?? 0.0;
          final quantity = item.noOfKatta ?? 0;
          final kattaSize = item.kattatypeValue ?? 0;
          return sum + (price * quantity * kattaSize);
        });

        cartTotal.value = total;
        if (categoriesController.selectedCategory.value == "") {
          categoriesController.recommendedProduct();
        } else {
          categoriesController.product();
        }
        // isLoading.value = false;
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

  /// Cart update
  Future<void> cartUpdate({
    required int productId,
    required String kattaTypeId,
    required String action,
  }) async {
    final index = carts.indexWhere((p) => p.productId == productId);
    if (index == -1) return;

    final product = carts[index];
    final int oldQty = product.noOfKatta ?? 0;

    Cart? removedProduct;

    /// local update
    if (action == "increment") {
      product.noOfKatta = oldQty + 1;
      product.quantity = product.noOfKatta! * product.kattatypeValue!;
    } else {
      if (oldQty == 0) return;
      product.noOfKatta = oldQty - 1;
      product.quantity = product.noOfKatta! * product.kattatypeValue!;

      /// Remove item from cart when qty = 0
      if (product.noOfKatta == 0) {
        removedProduct = product;
        carts.removeAt(index);
      }
    }
    cartTotal.value = carts.fold(0.0, (sum, item) {
      final price = double.tryParse(item.price.toString()) ?? 0.0;
      final quantity = item.noOfKatta ?? 0;
      final kattaSize = item.kattatypeValue ?? 0;
      return sum + (price * quantity * kattaSize);
    });
    update();

    /// Fire API call
    final payload = {
      "product_id": productId.toString(),
      "kattatype_id": kattaTypeId,
      "action": action,
      if (box.read("userRole") != "party") "party_id": box.read("partyId"),
    };

    final result = await ApiClient.cartUpdate(payload);

    /// Handle API response
    result.when(
      (success) {
        if (categoriesController.selectedCategory.value == "") {
          categoriesController.recommendedProduct();
        } else {
          categoriesController.product();
        }

        // Do nothing
        // Cart already reflects correct state
      },
      (error) {
        if (removedProduct != null) {
          carts.insert(index, removedProduct);
          removedProduct.noOfKatta = oldQty;
        } else {
          product.noOfKatta = oldQty;
        }

        update();

        UiConstants.errorSnackBar(
          title: 'Error',
          message: error.message.toString(),
        );
      },
    );
  }

  // /// Cart update
  // Future<void> cartUpdate({
  //   required String productId,
  //   required String kattaTypeId,
  //   required String action,
  // }) async {
  //   update();
  //   final Map<String, dynamic> payload;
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
  //       cartNoLoading();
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

  /// Place Order
  Future<void> placeOrder() async {
    if (selectedMode.value == DeliveryMode.transport) {
      if (!transportValidate()) return;
    }

    isLoading.value = true;
    update();
    final Map<String, dynamic> payload;
    if (box.read("userRole") == "party") {
      payload = {
        "address_type": selectedMode.value == DeliveryMode.self
            ? "self"
            : "transport",
        "order_address": selectedMode.value == DeliveryMode.self
            ? ""
            : transportController.text,
      };
    } else {
      payload = {
        "address_type": selectedMode.value == DeliveryMode.self
            ? "self"
            : "transport",
        "order_address": selectedMode.value == DeliveryMode.self
            ? ""
            : transportController.text,
        "party_id": box.read("partyId"),
      };
    }
    final Result<bool, MessageModel> data = await ApiClient.placeOrder(payload);
    data.when(
      (data) async {
        isLoading.value = false;
        update();
        final Map<String, dynamic> payload;
        if (selectedMode.value == DeliveryMode.transport) {
          if (box.read("userRole") == "party") {
            payload = {
              "address_one": transportController.text,
              "address_type": "transport",
              "is_default": "no",
            };
          } else {
            payload = {
              "address_one": transportController.text,
              "address_type": "transport",
              "is_default": "no",
              "party_id": box.read("partyId"),
            };
          }

          log('Payload : $payload');
          await ApiClient.addAddress(payload);
        }

        if (box.read("userRole") == "party") {
          Get.offAllNamed(
            AppRoutes.orders,
            predicate: (route) {
              return route.settings.name == AppRoutes.home;
            },
          );
        } else {
          Get.offAllNamed(
            AppRoutes.brokerOrdersView,
            predicate: (route) {
              return route.settings.name == AppRoutes.parties;
            },
          );
        }

        // Get.offNamedUntil(AppRoutes.home, (route) => false);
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

  /// Set Default
  Future<void> setDefaultAddress(String id) async {
    isLoading.value = true;

    final Map<String, dynamic> payload;
    if (box.read("userRole") == "party") {
      payload = {"address_id": id, "is_default": "yes"};
    } else {
      payload = {
        "address_id": id,
        "is_default": "yes",
        "party_id": box.read("partyId"),
      };
    }

    final Result<bool, MessageModel> data = await ApiClient.setDefault(payload);
    data.when(
      (data) {
        Get.back();
        cart();
        addressController.addresses();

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

  /// Refresh
  Future pullToRefresh() async {
    cart();
  }

  bool transportValidate() {
    if (transportController.text.isEmpty) {
      UiConstants.snackBar(
        title: 'Alert!',
        message: 'Please enter transport address',
      );
      return false;
    }
    return true;
  }
}
