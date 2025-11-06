import 'package:cherry/utils/constants/app_constant_ui/universal_appbar.dart';
import 'package:get/get.dart';

import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/app_constants/app_strings.dart';
import '../../../controllers/transaction_controller.dart';
import '../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/core/date_format.dart';

class TransactionView extends StatelessWidget {
  const TransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      appBar: CustomLeadingAppBar(appBarTitle: "Bill Transaction"),
      body: GetBuilder<TransactionController>(
        init: TransactionController(),
        builder: (controller) {
          return Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    children: [
                      SizedBox(height: Get.height * 0.01),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          children: [
                            rowText(
                              title: "Bill No :",
                              value: "${args['invoiceNumber']}",
                            ),
                            SizedBox(height: Get.height * 0.005),
                            rowText(
                              title: "Grand Amount :",
                              value: "\u{20B9}${args['grandTotal']}",
                            ),
                            SizedBox(height: Get.height * 0.005),
                            rowText(
                              title: "Due Amount :",
                              value: "\u{20B9}${args['dueAmount']}",
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: Get.height * 0.02),
                      controller.transaction.isNotEmpty
                          ? Table(
                              columnWidths: const {
                                0: FlexColumnWidth(2.3),
                                1: FlexColumnWidth(2.2),
                                2: FlexColumnWidth(2.5),
                                3: FlexColumnWidth(2),
                              },
                              border: TableBorder.all(
                                color: Colors.grey,
                                width: 0.5,
                              ),
                              children: [
                                TableRow(
                                  decoration: BoxDecoration(
                                    color: Colors.black12,
                                  ),
                                  children: [
                                    tableTitle(title: 'Receipt\nNo'),
                                    tableTitle(title: 'Amount\nPaid'),
                                    tableTitle(title: 'Payment\nDate'),
                                    tableTitle(title: 'Payment\nStatus'),
                                  ],
                                ),
                                ...controller.transaction.map((item) {
                                  return TableRow(
                                    children: [
                                      tableValue(
                                        value: item.receiptNo.toString(),
                                      ),
                                      tableValue(
                                        value:
                                            "\u{20B9}${item.paidAmount.toString()}",
                                      ),
                                      tableValue(
                                        value: StringDateTimeFormat()
                                            .stringDateFormat(
                                              item.paymentDate.toString(),
                                            ),
                                      ),
                                      tableValue(
                                        value: StringCasingExtension(item.paymentStatus.toString()).capitalize(),
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            )
                          : Center(
                              child: UniversalText(
                                text: controller.isLoading.value ? "" : "No Transaction Found",
                                fontSize: 16,
                                textAlign: TextAlign.center,
                                color: ColorPalette.primaryColor,
                              ),
                            ),
                      SizedBox(height: Get.height * 0.01),
                    ],
                  ),
                ),
              ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          );
        },
      ),
    );
  }

  Widget tableTitle({required String title}) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Center(
        child: UniversalText(
          text: title,
          fontSize: 16,
          textAlign: TextAlign.center,
          color: ColorPalette.primaryColor,
        ),
      ),
    );
  }

  Widget tableValue({required String value}) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Center(
        child: UniversalText(
          text: value,
          fontSize: 14,
          textAlign: TextAlign.center,
          color: ColorPalette.primaryColor,
        ),
      ),
    );
  }

  Widget rowText({required String title, required String value}) {
    return Row(
      children: [
        Expanded(
          child: UniversalText(
            text: title,
            fontSize: 16,
            color: ColorPalette.primaryColor,
          ),
        ),
        Expanded(
          child: UniversalText(
            text: value,
            fontSize: 16,
            color: ColorPalette.secondaryColor,
          ),
        ),
      ],
    );
  }
}
