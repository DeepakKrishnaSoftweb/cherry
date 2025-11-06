import 'dart:io';

import 'package:cherry/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/address_controller.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_color.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';

class AddressView extends StatelessWidget {
  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddressController>(
      init: AddressController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorPalette.greenish,
          appBar: CustomAppBar(
            appBarTitle: "Addresses",
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              icon: Icon(
                Platform.isAndroid
                    ? Icons.arrow_back
                    : Icons.arrow_back_ios_new_rounded,
                color: ColorPalette.whiteColor,
                size: Platform.isAndroid ? 30 : 25,
              ),
            ),
            actionWidget1: IconButton(
              onPressed: () {
                controller.clearAddressField();
                Get.toNamed(AppRoutes.addAddress, arguments: {"isEdit": "0"});
              },
              icon: Icon(Icons.add, color: ColorPalette.whiteColor, size: 30),
            ),
          ),
          body: Obx(
            () => Stack(
              children: [
                controller.addressList.isNotEmpty
                    ? ListView.builder(
                        padding: const EdgeInsets.all(10.0),
                        itemCount: controller.addressList.length,
                        itemBuilder: (context, index) {
                          final item = controller.addressList[index];
                          return Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            margin: const EdgeInsets.only(bottom: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(
                                                  item.addressType == "self"
                                                      ? Icons.home_outlined
                                                      : Icons
                                                            .emoji_transportation_outlined,
                                                  size: 25,
                                                  color: ColorPalette
                                                      .secondaryColor,
                                                ),
                                                SizedBox(
                                                  width: Get.width * 0.02,
                                                ),
                                                UniversalText(
                                                  text:
                                                      item.addressType == "self"
                                                      ? "SELF"
                                                      : "TRANSPORT",
                                                  fontSize: 18,
                                                  color:
                                                      ColorPalette.primaryColor,
                                                ),
                                              ],
                                            ),
                                            item.isDefault == true
                                                ? Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 2,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      gradient: AppGradients
                                                          .universalButtonColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                    child: UniversalText(
                                                      text: "Default",
                                                      fontSize: 14,
                                                      color: ColorPalette
                                                          .whiteColor,
                                                    ),
                                                  )
                                                : const SizedBox(),
                                          ],
                                        ),
                                        SizedBox(height: Get.height * 0.015),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: UniversalText(
                                                text: item.addressType == "self"
                                                    ? "${item.addressOne}, ${item.addressTwo}, ${item.city}, ${item.state}, ${item.country}, ${item.pincode}."
                                                    : "${item.addressOne}.",
                                                fontSize: 14,
                                                color:
                                                    ColorPalette.secondaryColor,
                                              ),
                                            ),
                                            //SizedBox(width: Get.width * 0.02),
                                            GestureDetector(
                                              onTap: () {
                                                controller.showActions(
                                                  context,
                                                  item.id,
                                                  item.addressType,
                                                );
                                              },
                                              child: Icon(
                                                Icons.more_vert,
                                                size: 25,
                                                color:
                                                    ColorPalette.secondaryColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: Get.width * 0.01),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : Center(
                        child: UniversalText(
                          text: controller.isLoading.value
                              ? ""
                              : "No address added",
                          fontSize: 22,
                          color: ColorPalette.primaryColor,
                        ),
                      ),
                if (controller.isLoading.value == true) UiConstants.appLoader(),
              ],
            ),
          ),
        );
      },
    );
  }
}
