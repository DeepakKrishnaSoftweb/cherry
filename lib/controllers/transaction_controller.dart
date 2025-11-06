import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
import '../models/transaction_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class TransactionController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<Transaction> transaction = <Transaction>[].obs;

  @override
  void onInit() {
    super.onInit();
    transactions();
  }

  /// Transactions
  Future<void> transactions() async {
    isLoading.value = true;
    final Result<TransactionData, MessageModel> data =
        await ApiClient.transaction(box.read('billId'));

    data.when(
      (data) {
        transaction.value = data.transaction!;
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
