import 'dart:io';

import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;
import '../models/bill_details_model.dart';
import '../models/message_model.dart';
import '../services/api_service.dart';
import '../utils/api/api_base_path.dart';
import '../utils/api/api_end_path.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class BillController extends GetxController {
  RxBool isLoading = false.obs;
  DeTails billDetails = DeTails();
  RxList<Products> products = <Products>[].obs;
  var isDownloading = false.obs;
  Directory directory = Directory("");
  RxDouble totalKatta = 0.0.obs,
      totalQuantity = 0.0.obs,
      totalAmount = 0.0.obs,
      subTotalAmount = 0.0.obs,
      totalOtherCharge = 0.0.obs,
      discountAmount = 0.0.obs,
      receivedAmount = 0.0.obs,
      dueAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    // calculateTotal();
    billDetail();
  }

  /// Bill Details
  Future<void> billDetail() async {
    isLoading.value = true;
    final Result<BillDetailsData, MessageModel> data =
        await ApiClient.billDetails(box.read('billId'));

    data.when(
      (data) {
        billDetails = data.data!;
        products.value = data.data!.products!;
        totalOtherCharge.value = double.parse(
          billDetails.otherCharges.toString(),
        );
        subTotalAmount.value = double.parse(
          billDetails.subtotalAmount.toString(),
        );
        totalAmount.value = double.parse(
          billDetails.grandTotalAmount.toString(),
        );
        discountAmount.value = double.parse(
          billDetails.discountAmount.toString(),
        );
        receivedAmount.value = double.parse(
          billDetails.receivedAmount.toString(),
        );
        dueAmount.value = double.parse(billDetails.dueAmount.toString());
        totalQuantity.value = products
            .fold<num>(
              0.0,
              (sum, Products item) => sum + double.parse(item.quantity!),
            )
            .toDouble();
        // totalAmount.value = products
        //     .fold<num>(
        //   0.0,
        //       (sum, Products item) => sum + double.parse(item.amount!),
        // )
        //     .toDouble();
        // totalKatta.value = products
        //     .fold<num>(
        //       0.0,
        //       (sum, Products item) =>
        //           sum + int.parse(item.noOfKatta.toString()),
        //     )
        //     .toDouble();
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

  Future<void> downloadPdf() async {
    try {
      isDownloading.value = true;
      // UiConstants.snackBarDark(
      //   title: 'Downloading',
      //   message: 'Please wait...',
      //   duration: Duration(days: 1),
      // );
      if (Platform.isAndroid) {
        var permission = await Permission.manageExternalStorage.status;
        if (!permission.isGranted) {
          permission = await Permission.manageExternalStorage.request();
          if (!permission.isGranted) {
            UiConstants.errorSnackBar(
              title: 'Permission Denied!',
              message: 'Storage permission required',
            );
            isDownloading.value = false;
            return;
          }
        }
      }

      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory =
              await getExternalStorageDirectory() ?? Directory.systemTemp;
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      final filePath = '${directory.path}/Bill-${box.read('billId')}.pdf';
      final response = await http.get(
        Uri.parse(BaseUrl.baseUrl + ApiEndPoint.billPdf(box.read('billId'))),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer ${box.read('Token')}',
        },
      );

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final file = File(filePath);
        await file.writeAsBytes(bytes, flush: true);
        isDownloading.value = false;
        // Get.closeCurrentSnackbar();
        UiConstants.snackBarDark(
          title: 'Download Complete',
          message: 'Saved to: $filePath (Tap to open)',
          onTap: (_) async {
            await OpenFilex.open(filePath);
          },
        );
      } else {
        throw 'Server returned status code ${response.statusCode}';
      }
    } catch (error) {
      isDownloading.value = false;
      UiConstants.errorSnackBar(title: 'Error!', message: 'Download failed');
    }
  }
}
