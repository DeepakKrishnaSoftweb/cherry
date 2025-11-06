import 'dart:developer';

import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
import '../models/order_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class OrderController extends GetxController {
  RxBool isLoading = false.obs;

  RxList<Order> pendingOrders = <Order>[].obs;
  RxList<Order> approvedOrders = <Order>[].obs;
  RxList<Order> rejectedOrders = <Order>[].obs;

  @override
  void onInit() {
    super.onInit();
    if (box.read("userRole") == "party") {
      orders();
    } else {
      ordersByPartyId();
    }
  }

  /// Orders
  Future<void> orders() async {
    isLoading.value = true;
    update();
    final Result<OrderData, MessageModel> data = await ApiClient.orderList();
    pendingOrders.clear();
    approvedOrders.clear();
    rejectedOrders.clear();
    data.when(
      (data) {
        if (data.order != null) {
          for (int i = 0; i < data.order!.length; i++) {
            if (data.order![i].brokerApproveStatus == "pending") {
              pendingOrders.add(data.order![i]);
            } else if (data.order![i].brokerApproveStatus == "approved") {
              approvedOrders.add(data.order![i]);
            } else {
              rejectedOrders.add(data.order![i]);
            }
          }
        }

        isLoading.value = false;
        update();
      },
      (error) {
        isLoading.value = false;
        update();
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Orders by party id
  Future<void> ordersByPartyId() async {
    isLoading.value = true;
    update();
    final Result<OrderData, MessageModel> data =
        await ApiClient.ordersByPartyId(box.read('partyId'));
    pendingOrders.clear();
    approvedOrders.clear();
    rejectedOrders.clear();
    data.when(
      (data) {
        if (data.order != null) {
          for (int i = 0; i < data.order!.length; i++) {
            if (data.order![i].brokerApproveStatus == "pending") {
              pendingOrders.add(data.order![i]);
            } else if (data.order![i].brokerApproveStatus == "approved") {
              approvedOrders.add(data.order![i]);
            } else {
              rejectedOrders.add(data.order![i]);
            }
          }
        }

        isLoading.value = false;
        update();
      },
      (error) {
        isLoading.value = false;
        update();
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Cancel Order
  Future<void> cancelOrder(String id) async {
    isLoading.value = true;
    update();
    final Result<bool, MessageModel> data = await ApiClient.cancelOrder(id);
    data.when(
      (data) {
        orders();

        isLoading.value = false;
        update();
      },
      (error) {
        isLoading.value = false;
        update();

        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Order Status Update
  Future<void> orderStatusUpdate({required String status,required int id}) async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload = {
      "order_id": id.toString(),
      "broker_approve_status": status,
    };

    log('Payload : $payload');
    final Result<bool, MessageModel> data = await ApiClient.brokerStatusUpdate(
      payload,
    );
    data.when(
      (data) {
        isLoading.value = false;
        ordersByPartyId();
        update();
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

  /// Refresh
  Future pullToRefresh() async {
    if (box.read("userRole") == "party") {
      orders();
    } else {
      ordersByPartyId();
    }
  }
}
