
import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
import '../models/order_details_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class OrderDetailsController extends GetxController {
  RxBool isLoading = false.obs;
  OrderDetails orderDetails = OrderDetails();
  RxList<Products> products = <Products>[].obs;
  RxDouble totalAmount = 0.0.obs;
  RxDouble subTotalAmount = 0.0.obs;
  RxDouble grandTotalAmount = 0.0.obs;
  RxDouble totalOtherCharge = 0.0.obs;
  RxDouble totalQuantity = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    orderDetail();
  }

  Future<void> orderDetail() async {
    isLoading.value = true;
    final Result<OrderDetailsData, MessageModel> data =
        await ApiClient.ordersById(box.read('orderId'));

    data.when(
      (data) {
        orderDetails = data.orderDetails!;
        products.value = data.orderDetails!.products!;
        grandTotalAmount.value = double.parse(
          orderDetails.grandTotalAmount.toString(),
        );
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
}
