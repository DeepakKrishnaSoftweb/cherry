import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/bill_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../utils/core/date_format.dart';

class BillView extends StatelessWidget {
  const BillView({super.key});

  @override
  Widget build(BuildContext context) {
    //final args = Get.arguments as Map<String, dynamic>;

    return GetBuilder<BillController>(
      init: BillController(),
      builder: (controller) {
        return Scaffold(
          appBar: CustomLeadingAppBar(
            appBarTitle: "Bill Details",
            actionWidget1: TextButton(
              onPressed: () {
                controller.downloadPdf();
              },
              child: UniversalText(
                text: "Download PDF",
                fontSize: 14,
                color: ColorPalette.whiteColor,
              ),
            ),
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: UniversalText(
                                  text: "Party Name :",
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Expanded(
                                child: UniversalText(
                                  text: controller.billDetails.buyerName != null
                                      ? controller.billDetails.buyerName
                                            .toString()
                                      : "N/A",
                                  fontSize: 16,
                                  color: ColorPalette.secondaryColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: Get.height * 0.005),
                          Row(
                            children: [
                              Expanded(
                                child: UniversalText(
                                  text: "Broker Name :",
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Expanded(
                                child: UniversalText(
                                  text:
                                      controller.billDetails.brokerName != null
                                      ? controller.billDetails.brokerName
                                            .toString()
                                      : "N/A",
                                  fontSize: 16,
                                  color: ColorPalette.secondaryColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: Get.height * 0.005),
                          Row(
                            children: [
                              Expanded(
                                child: UniversalText(
                                  text: "Invoice Date :",
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Expanded(
                                child: UniversalText(
                                  text: controller.billDetails.billDate != null
                                      ? StringDateTimeFormat().stringDateFormat(
                                          controller.billDetails.billDate
                                              .toString(),
                                        )
                                      : "N/A",
                                  fontSize: 16,
                                  color: ColorPalette.secondaryColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: Get.height * 0.02),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(3),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                        3: FlexColumnWidth(2),
                      },
                      border: TableBorder.all(color: Colors.grey, width: 0.5),
                      children: [
                        TableRow(
                          decoration: BoxDecoration(color: Colors.black12),
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: UniversalText(
                                text: 'Name of Items',
                                fontSize: 16,
                                color: ColorPalette.primaryColor,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: UniversalText(
                                text: 'Quantity',
                                fontSize: 16,
                                color: ColorPalette.primaryColor,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: UniversalText(
                                text: 'Rate per.',
                                fontSize: 16,
                                color: ColorPalette.primaryColor,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: UniversalText(
                                text: 'Amount',
                                fontSize: 16,
                                color: ColorPalette.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        ...controller.products.map((item) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: UniversalText(
                                  text: item.productname.toString(),
                                  fontSize: 14,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    UniversalText(
                                      text:
                                          "${double.tryParse(item.quantity!)!.toStringAsFixed(2)} kg",
                                      fontSize: 14,
                                      color: ColorPalette.primaryColor,
                                    ),
                                    UniversalText(
                                      text: "(${item.noOfKatta} Katta)",
                                      fontSize: 14,
                                      color: ColorPalette.primaryColor,
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: UniversalText(
                                  text: "${item.rate}/kg",
                                  fontSize: 14,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: UniversalText(
                                  text:
                                      "\u{20B9}${double.tryParse(item.amount!)!.toStringAsFixed(0)}",
                                  fontSize: 14,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                    SizedBox(height: Get.height * 0.02),
                    const Divider(thickness: 1, color: Colors.black),
                    row(title: "Sub Total: ",value: "${controller.subTotalAmount}"),
                    row(title: "Other Charges: ",value: "${controller.totalOtherCharge}"),
                    row(title: "Discount: ",value: "${controller.discountAmount}"),
                    row(title: "Total Paid: ",value: "${controller.receivedAmount}"),
                    row(title: "Due Amount: ",value: "${controller.dueAmount}"),
                    SizedBox(height: Get.height * 0.03),
                  ],
                ),
              ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          ),

          bottomNavigationBar: Obx(
            () => Container(
              width: Get.width,
              padding: EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: <Color>[
                    ColorPalette.primaryColor,
                    ColorPalette.secondaryColor,
                    ColorPalette.lightSecondaryColor,
                  ],
                ),
              ),
              child: Table(
                columnWidths: const {
                  0: FlexColumnWidth(3),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(2),
                  3: FlexColumnWidth(2),
                },
                //border: TableBorder.all(color: Colors.grey, width: 0.5),
                children: [
                  TableRow(
                    //decoration: const BoxDecoration(color: Colors.black12),
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: UniversalText(
                          text: "OVERALL\nTOTAL",
                          fontSize: 16,
                          textAlign: TextAlign.justify,
                          color: ColorPalette.whiteColor,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: UniversalText(
                          text:
                              "${controller.totalQuantity.toStringAsFixed(2)} kg",
                          fontSize: 16,
                          textAlign: TextAlign.center,
                          color: ColorPalette.whiteColor,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(""),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: UniversalText(
                          text:
                              "\u{20B9}${(controller.totalAmount).toStringAsFixed(0)}",
                          fontSize: 16,
                          color: ColorPalette.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget row({required String title, required String value}){
    return  Padding(
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UniversalText(
            text: title,
            fontSize: 16,
            color: ColorPalette.primaryColor,
          ),
          const SizedBox(width: 0),
          UniversalText(
            text:
            "\u{20B9}$value",
            fontSize: 16,
            color: ColorPalette.primaryColor,
          ),
        ],
      ),
    );
  }
}
