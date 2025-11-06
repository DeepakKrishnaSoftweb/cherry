import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cherry/utils/constants/app_constant_ui/universal_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/order_controller.dart';
import '../../../models/order_model.dart';
import '../../../routes/app_routes.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/constants/app_constant_ui/universal_color.dart';
import '../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../utils/constants/app_constant_ui/universal_widget.dart';
import '../../../utils/constants/app_constants/app_strings.dart';
import '../../../utils/core/date_format.dart';

class BrokerOrderView extends StatelessWidget {
  const BrokerOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    //final args = Get.arguments as Map<String, dynamic>;
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      //appBar: CustomLeadingAppBar(appBarTitle: "Orders (${args["partyName"]})"),
      appBar: CustomLeadingAppBar(appBarTitle: "Orders"),
      body: GetBuilder<OrderController>(
        init: OrderController(),
        builder: (controller) {
          return Stack(
            children: [
              DefaultTabController(
                length: 3,
                child: Column(
                  children: [
                    SizedBox(height: Get.height * 0.01),
                    PreferredSize(
                      preferredSize: const Size.fromHeight(40),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        child: Container(
                          height: 40,
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(10),
                            ),
                            color: ColorPalette.whiteColor,
                          ),
                          child: TabBar(
                            indicatorSize: TabBarIndicatorSize.tab,
                            dividerColor: Colors.transparent,
                            indicator: BoxDecoration(
                              //color: Colors.green,
                              gradient: AppGradients.universalColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                            labelColor: Colors.white,
                            labelStyle: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                            unselectedLabelColor: ColorPalette.blackColor,
                            tabs: [
                              Tab(text: 'PENDING'),
                              Tab(text: 'APPROVED'),
                              Tab(text: 'REJECTED'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Get.height * 0.02),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: 10,
                        ),
                        child: TabBarView(
                          children: [
                            listview(
                              list: controller.pendingOrders,
                              status: "pending",
                              controller: controller,
                            ),
                            listview(
                              list: controller.approvedOrders,
                              status: "approved",
                              controller: controller,
                            ),
                            listview(
                              list: controller.rejectedOrders,
                              status: "rejected",
                              controller: controller,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          );
        },
      ),
    );
  }

  listview({
    required List<Order> list,
    required String status,
    required OrderController controller,
  }) {
    return RefreshIndicator(
      onRefresh: controller.pullToRefresh,
      backgroundColor: ColorPalette.secondaryColor,
      color: ColorPalette.whiteColor,
      child: list.isNotEmpty
          ? ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final item = list[index];
                return GestureDetector(
                  onTap: () {
                    storage.orderId(item.id.toString());
                    Get.toNamed(
                      AppRoutes.orderDetails,
                      arguments: {"orderNo": item.orderNo},
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                UniversalText(
                                  text: "Order No : ${item.orderNo}",
                                  fontSize: 17,
                                  color: ColorPalette.secondaryColor,
                                ),
                                SizedBox(height: Get.height * 0.005),
                                UiConstantsWidget().richText(
                                  context: context,
                                  title: "Date : ",
                                  value: StringDateTimeFormat()
                                      .stringDateFormat(
                                        item.orderDate.toString(),
                                      ),
                                  isChangeColor: false,
                                ),
                              ],
                            ),
                            statusUI(StringCasingExtension(item.brokerApproveStatus.toString()).capitalize()),
                          ],
                        ),
                        UiConstantsWidget().richText(
                          context: context,
                          title: "Total Amount : ",
                          value: "\u{20B9}${item.grandTotalAmount}",
                          isChangeColor: false,
                        ),
                        SizedBox(height: Get.height * 0.01),
                        item.brokerApproveStatus == "pending"
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  UiConstantsWidget().customButton(
                                    title: "Approve Order",
                                    onTap: () {
                                      statusOrderDialog(
                                        context: context,
                                        id: item.id!,
                                        controller: controller,
                                        approveStatus: true,
                                      );
                                    },
                                  ),
                                  SizedBox(width: Get.width * 0.02),
                                  UiConstantsWidget().cancelCustomButton(
                                    title: "Reject Order",
                                    onTap: () {
                                      statusOrderDialog(
                                        context: context,
                                        id: item.id!,
                                        controller: controller,
                                        approveStatus: false,
                                      );
                                    },
                                  ),
                                ],
                              )
                            : const SizedBox(),
                      ],
                    ),
                  ),
                );
              },
            )
          : Center(
              child: UniversalText(
                text: controller.isLoading.value ? "" : "Your order is empty",
                fontSize: 22,
                color: ColorPalette.primaryColor,
              ),
            ),
    );
  }

  Widget statusUI(String status) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: status == "Pending"
            ? Colors.orange.shade100
            : status == "Approved"
            ? Colors.green.shade100
            : Colors.red.shade100,

        borderRadius: BorderRadius.circular(10),
      ),
      child: UniversalText(
        text: status,
        fontSize: 14,
        color: status == "Pending"
            ? Colors.orange
            : status == "Approved"
            ? Colors.green
            : Colors.red,
      ),
    );
  }

  Future<dynamic> statusOrderDialog({
    required BuildContext context,
    required OrderController controller,
    required int id,
    required bool approveStatus,
  }) {
    return AwesomeDialog(
      context: context,
      dialogType: DialogType.question,
      animType: AnimType.bottomSlide,
      headerAnimationLoop: true,
      title: 'Order',
      desc: approveStatus == true
          ? "Are you sure want to approve the order?"
          : "Are you sure want to reject the order?",
      btnOkText: approveStatus == true ? "Approve Order" : "Reject Order",
      btnCancelText: "Cancel",
      titleTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: Theme.of(context).colorScheme.primaryContainer,
        fontSize: 20,
      ),
      buttonsTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: Theme.of(context).colorScheme.primary,
        fontSize: 16,
      ),
      descTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: Theme.of(context).colorScheme.primaryContainer,
        fontSize: 16,
      ),
      btnOkColor: ColorPalette.secondaryColor,
      btnOkOnPress: () {
        if (approveStatus == true) {
          controller.orderStatusUpdate(id: id, status: "approved");
        } else {
          controller.orderStatusUpdate(id: id, status: "rejected");
        }
      },
      btnCancelOnPress: () {
        // Get.back();
      },
    ).show();
  }
}
