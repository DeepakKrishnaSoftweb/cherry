import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/bill_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';

class BillView extends StatelessWidget {
  const BillView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;

    return GetBuilder<BillController>(
      init: BillController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            elevation: 5,
            title: UniversalText(
              text: "Bill Transaction (${args['invoiceNumber']})",
              fontSize: 22,
              color: ColorPalette.whiteColor,
            ),
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: <Color>[
                    ColorPalette.lightSecondaryColor,
                    ColorPalette.secondaryColor,
                    ColorPalette.primaryColor,
                  ],
                ),
              ),
            ),
          ),
          body: SingleChildScrollView(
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
                              text: "Aakash Sharma",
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
                              text: "Rakesh Yadav",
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
                              text: "${args['invoiceDate']}",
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
                    ...controller.billItems.map((item) {
                      return TableRow(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: UniversalText(
                              text: item.name,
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
                                      "${item.quantity.toStringAsFixed(2)} ${item.unit}",
                                  fontSize: 14,
                                  color: ColorPalette.primaryColor,
                                ),
                                UniversalText(
                                  text: "(${item.katta} Katta)",
                                  fontSize: 14,
                                  color: ColorPalette.primaryColor,
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: UniversalText(
                              text: "${item.rate}/${item.unit}",
                              fontSize: 14,
                              color: ColorPalette.primaryColor,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: UniversalText(
                              text: "\u{20B9}${item.amount.toStringAsFixed(0)}",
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
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UniversalText(
                        text: "Total: ",
                        fontSize: 16,
                        color: ColorPalette.primaryColor,
                      ),
                      const SizedBox(width: 0),
                      UniversalText(
                        // text: totalAmount.toStringAsFixed(0),
                        text: "\u{20B9}${controller.totalAmount}",
                        fontSize: 16,
                        color: ColorPalette.primaryColor,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UniversalText(
                        text: "Katta Total: ",
                        fontSize: 16,
                        color: ColorPalette.primaryColor,
                      ),
                      const SizedBox(width: 0),
                      UniversalText(
                        text: "\u{20B9}${2 * controller.totalKatta.value}",
                        fontSize: 16,
                        color: ColorPalette.primaryColor,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: Get.height * 0.03),
              ],
            ),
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
                              "\u{20B9}${(controller.totalAmount + (controller.totalKatta * 2)).toStringAsFixed(0)}",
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
}
