import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/order_details_controller.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/core/date_format.dart';
import '../../../utils/constants/app_constants/app_strings.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderDetailsController>(
      init: OrderDetailsController(),
      builder: (controller) {
        return Scaffold(
          appBar: CustomLeadingAppBar(appBarTitle: "Order Details"),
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
                                  text: "Order No :",
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Expanded(
                                child: UniversalText(
                                  text:
                                      controller.orderDetails.orderNo != null
                                      ? controller.orderDetails.orderNo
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
                                  text: "Order Date :",
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Expanded(
                                child: UniversalText(
                                  text: controller.orderDetails.orderDate != null
                                      ? StringDateTimeFormat().stringDateFormat(
                                    controller.orderDetails.orderDate
                                        .toString(),
                                  )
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
                                  text: "Order Status :",
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              Expanded(
                                child: UniversalText(
                                  text:
                                      controller.orderDetails.brokerApproveStatus != null
                                      ? StringCasingExtension(controller.orderDetails.brokerApproveStatus.toString()).capitalize()
                                            .toString()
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
                            text: "\u{20B9}${controller.grandTotalAmount}",
                            fontSize: 16,
                            color: ColorPalette.primaryColor,
                          ),
                        ],
                      ),
                    ),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 5),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       UniversalText(
                    //         text: "Other Charges: ",
                    //         fontSize: 16,
                    //         color: ColorPalette.primaryColor,
                    //       ),
                    //       const SizedBox(width: 0),
                    //       UniversalText(
                    //         text: "\u{20B9}${controller.totalOtherCharge}",
                    //         fontSize: 16,
                    //         color: ColorPalette.primaryColor,
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: Get.height * 0.03),
                  ],
                ),
              ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          ),
        );
      },
    );
  }
}
