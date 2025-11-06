import 'package:cherry/routes/app_routes.dart';
import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/home_controller.dart';
import '../../models/bill_model.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';

import '../../utils/constants/app_constant_ui/universal_color.dart';

import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';

import '../../utils/constants/app_constant_ui/universal_widget.dart';
import '../../utils/constants/app_constants/app_images.dart';
import '../../utils/constants/app_constants/app_strings.dart';
import '../../utils/core/date_format.dart';
import '../../utils/core/network_overlay.dart';
import '../drawer/drawer_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return NetworkOverlay(
      child: Scaffold(
        backgroundColor: ColorPalette.greenish,
        key: controller.scaffoldKey,
        drawer: const DrawerScreen(),
        appBar: CustomAppBar(
          appBarTitle: "Bills",
          leading: IconButton(
            onPressed: () => controller.scaffoldKey.currentState!.openDrawer(),
            icon: Icon(Icons.menu, color: ColorPalette.whiteColor, size: 30),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            controller.makePhoneCall("9876543210");
          },
          backgroundColor: ColorPalette.secondaryColor,
          child: const Icon(Icons.call, size: 25),
        ),
        body: GetBuilder<HomeController>(
          init: HomeController(),
          builder: (controller) {
            return Stack(
              children: [
                DefaultTabController(
                  length: 2,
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
                                Tab(text: 'UNPAID'),
                                Tab(text: 'PAID'),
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
                                list: controller.unPaidBills,
                                status: "Unpaid",
                                requestTap: () {},
                              ),
                              listview(
                                list: controller.paidBills,
                                status: "Paid",
                                transactionTap: () {},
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
      ),
    );
  }

  listview({
    required List<Bill> list,
    required String status,
    Function? requestTap,
    Function? transactionTap,
    Function? chatTap,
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
                    storage.billId(item.id.toString());
                    Get.toNamed(
                      AppRoutes.bill,
                      arguments: {"invoiceNumber": item.billNo},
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
                                  text: "Invoice No : ${item.billNo}",
                                  fontSize: 17,
                                  color: ColorPalette.secondaryColor,
                                ),
                                SizedBox(height: Get.height * 0.005),
                                UiConstantsWidget().richText(
                                  context: context,
                                  title: "Date : ",
                                  value: StringDateTimeFormat()
                                      .stringDateFormat(
                                        item.billDate.toString(),
                                      ),
                                  isChangeColor: false,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                item.billStatus == "unpaid"
                                    ? UiConstantsWidget().customButton(
                                        title: "Send Request",
                                        onTap: () {
                                          Get.toNamed(
                                            AppRoutes.addComment,
                                            arguments: {
                                              "invoiceNumber": item.billNo,
                                              "invoiceId": item.id,
                                            },
                                          );
                                        },
                                      )
                                    : const SizedBox(),
                                // : UiConstantsWidget().customButton(
                                //     title: "Transactions",
                                //     onTap: () {
                                //       storage.billId(item.id.toString());
                                //       Get.toNamed(
                                //         AppRoutes.transaction,
                                //         arguments: {
                                //           "invoiceNumber": item.billNo,
                                //           "grandTotal":
                                //               item.grandTotalAmount,
                                //           "dueAmount": item.dueAmount,
                                //         },
                                //       );
                                //     },
                                //   ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: Get.height * 0.005),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                UiConstantsWidget().richText(
                                  context: context,
                                  title: "Total Amount : ",
                                  value: "\u{20B9}${item.grandTotalAmount}",
                                  isChangeColor: false,
                                ),
                                UiConstantsWidget().richText(
                                  context: context,
                                  title: "Due Amount : ",
                                  value: "\u{20B9}${item.dueAmount}",
                                  isChangeColor: true,
                                ),
                              ],
                            ),
                            SizedBox(width: Get.width * 0.005),
                            item.grandTotalAmount != item.dueAmount
                                ? Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          storage.billId(item.id.toString());
                                          Get.toNamed(
                                            AppRoutes.transaction,
                                            arguments: {
                                              "invoiceNumber": item.billNo,
                                              "grandTotal":
                                                  item.grandTotalAmount,
                                              "dueAmount": item.dueAmount,
                                            },
                                          );
                                        },
                                        child: Container(
                                          height: 45,
                                          width: 45,
                                          padding: EdgeInsets.all(5),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(
                                                  0.2,
                                                ),
                                                spreadRadius: 1,
                                                blurRadius: 6,
                                                offset: const Offset(2, 3),
                                              ),
                                            ],
                                          ),
                                          child: Image.asset(
                                            AppImages.transaction,
                                            height: 25,
                                            width: 25,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: Get.width * 0.02),
                                      GestureDetector(
                                        onTap: () {
                                          storage.billId(item.id.toString());
                                          storage.brokerId(
                                            item.brokerId.toString(),
                                          );
                                          Get.toNamed(
                                            AppRoutes.chat,
                                            arguments: {
                                              "invoiceNumber": item.billNo,
                                              "grandTotal":
                                                  item.grandTotalAmount,
                                              "dueAmount": item.dueAmount,
                                            },
                                          );
                                        },
                                        child: Container(
                                          height: 45,
                                          width: 45,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(
                                                  0.2,
                                                ),
                                                spreadRadius: 1,
                                                blurRadius: 6,
                                                offset: const Offset(2, 3),
                                              ),
                                            ],
                                          ),
                                          child: Image.asset(AppImages.chat),
                                        ),
                                      ),
                                    ],
                                  )
                                : const SizedBox(),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          : Center(
              child: UniversalText(
                text: controller.isLoading.value ? "" : "Your bill is empty",
                fontSize: 22,
                color: ColorPalette.primaryColor,
              ),
            ),
    );
  }
}
