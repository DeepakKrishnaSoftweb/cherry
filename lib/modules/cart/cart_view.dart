import 'dart:ui';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cherry/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:slide_to_act/slide_to_act.dart';

import '../../controllers/cart_controller.dart';
import '../../models/cart_model.dart';
import '../../theme/app_colors.dart';
import '../../utils/api/api_base_path.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_color.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constant_ui/universal_textfield.dart';
import '../../utils/constants/app_constants/app_strings.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(
      init: CartController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorPalette.greenish,
          appBar: CustomLeadingAppBar(appBarTitle: "Cart"),
          body: Obx(
            () => RefreshIndicator(
              onRefresh: controller.pullToRefresh,
              backgroundColor: ColorPalette.secondaryColor,
              color: ColorPalette.whiteColor,
              child: Stack(
                children: [
                  controller.carts.isNotEmpty
                      ? Column(
                          children: [
                            Row(
                              children: [
                                !controller
                                            .addressController
                                            .addressList
                                            .isNotEmpty &&
                                        box.read("userRole") == "broker"
                                    ? const SizedBox()
                                    : Expanded(
                                        child: RadioListTile<DeliveryMode>(
                                          title: const Text(
                                            "SELF",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          value: DeliveryMode.self,
                                          groupValue:
                                              controller.selectedMode.value,
                                          onChanged: (value) {
                                            controller.selectedMode.value =
                                                value!;
                                          },
                                          activeColor: Colors.green,
                                        ),
                                      ),
                                Expanded(
                                  child: RadioListTile<DeliveryMode>(
                                    title: const Text(
                                      "TRANSPORT",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    value: DeliveryMode.transport,
                                    groupValue: controller.selectedMode.value,
                                    onChanged: (value) {
                                      controller.selectedMode.value = value!;
                                    },
                                    activeColor: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            controller.selectedMode.value ==
                                        DeliveryMode.self &&
                                    !(box.read("userRole") == "broker" &&
                                        controller
                                            .addressController
                                            .addressList
                                            .isEmpty)
                                ? Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(16),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: ColorPalette.secondaryColor,
                                        width: 2,
                                      ),
                                    ),
                                    child: controller.defaultAddress.value == ""
                                        ? GestureDetector(
                                            onTap: () async {
                                              bool result = await Get.toNamed(
                                                AppRoutes.addresses,
                                              );

                                              if (result == true) {
                                                controller.cart();
                                              }
                                            },
                                            child: Text(
                                              'Add address',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color:
                                                    ColorPalette.secondaryColor,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                            ),
                                          )
                                        : Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  UniversalText(
                                                    text: "Default Address",
                                                    fontSize: 16,
                                                    color: ColorPalette
                                                        .primaryColor,
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      addressBottomSheet(
                                                        controller: controller,
                                                        context: context,
                                                      );
                                                    },
                                                    child: Container(
                                                      padding: EdgeInsets.all(
                                                        1,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              5,
                                                            ),
                                                        border: Border.all(
                                                          color: ColorPalette
                                                              .primaryColor,
                                                          width: 2,
                                                        ),
                                                      ),
                                                      child: Icon(
                                                        Icons.edit,
                                                        color: ColorPalette
                                                            .primaryColor,
                                                        size: 20,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 6),
                                              UniversalText(
                                                text: controller
                                                    .defaultAddress
                                                    .value,
                                                fontSize: 15,
                                                color:
                                                    ColorPalette.secondaryColor,
                                              ),
                                            ],
                                          ),
                                  )
                                : Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: UniversalTextFormField(
                                      controller:
                                          controller.transportController,
                                      hintText: "Enter transport address",
                                      keyboardType: TextInputType.multiline,
                                      minLines: 3,
                                      maxLines: null,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Transport field cannot be empty";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                            Expanded(
                              child: ListView.builder(
                                padding: const EdgeInsets.all(10.0),
                                itemCount: controller.carts.length,
                                itemBuilder: (context, index) {
                                  final item = controller.carts[index];
                                  return CartItemCard(
                                    item: item,
                                    controller: controller,
                                  );
                                },
                              ),
                            ),
                          ],
                        )
                      : Center(
                          child: UniversalText(
                            text: controller.isLoading.value
                                ? ""
                                : "Your cart is empty",
                            fontSize: 22,
                            color: ColorPalette.primaryColor,
                          ),
                        ),
                  if (controller.isLoading.value == true)
                    UiConstants.appLoader(),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Obx(
            () => controller.carts.isNotEmpty
                ? Container(
                    width: Get.width,
                    height: Get.height * 0.125,
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      color: ColorPalette.whiteColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 9,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     UniversalText(
                        //       text: "Cart Total :",
                        //       fontSize: 18,
                        //       color: ColorPalette.secondaryColor,
                        //     ),
                        //     UniversalText(
                        //       text:
                        //           "\u20B9${controller.cartTotal.value.toString()}",
                        //       fontSize: 20,
                        //       color: ColorPalette.primaryColor,
                        //     ),
                        //   ],
                        // ),
                        //
                        // SizedBox(height: Get.height * 0.01),
                        // UniversalButton(
                        //   onPressed: () {
                        //     orderDialog(
                        //       context: context,
                        //       controller: controller,
                        //     );
                        //   },
                        //   text: "Place Order",
                        // ),
                        SlideAction(
                          borderRadius: 15,
                          elevation: 2,
                          height: Get.height * 0.075,
                          innerColor: ColorPalette.greenish,
                          outerColor: ColorPalette.secondaryColor,
                          sliderRotate: false,
                          text:
                              "Place order of \u20B9${controller.cartTotal.value.toString()}",
                          sliderButtonIconSize: 20,
                          textStyle: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
                                fontSize: 19,
                                color: ColorPalette.whiteColor,
                              ),
                          onSubmit: () {
                            return orderDialog(
                              context: context,
                              controller: controller,
                            );
                          },
                        ),
                      ],
                    ),
                  )
                : const SizedBox(),
          ),
        );
      },
    );
  }

  addressBottomSheet({
    required BuildContext context,
    required CartController controller,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.4,
          minChildSize: 0.25,
          maxChildSize: 0.5,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: Get.height * 0.01),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UniversalText(
                        text: "Change Address",
                        fontSize: 20,
                        color: ColorPalette.primaryColor,
                      ),
                      box.read("userRole") == "party"
                          ? Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(
                                    AppRoutes.addAddress,
                                    arguments: {"isEdit": "0"},
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: AppGradients.universalButtonColor,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: UniversalText(
                                    text: "Add New",
                                    fontSize: 14,
                                    color: ColorPalette.whiteColor,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox(),
                    ],
                  ),
                ),
                SizedBox(height: Get.height * 0.01),
                Expanded(
                  child: Obx(
                    () => Scrollbar(
                      thumbVisibility: true,
                      radius: const Radius.circular(10),
                      thickness: 6,
                      interactive: true,
                      controller: scrollController,
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount:
                            controller.addressController.addressList.length,
                        itemBuilder: (context, index) {
                          final item =
                              controller.addressController.addressList[index];
                          return GestureDetector(
                            onTap: () {
                              controller.setDefaultAddress(item.id.toString());
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 5,
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 10,
                                left: 10,
                                right: 10,
                              ),
                              decoration: BoxDecoration(
                                color: item.isDefault == true
                                    ? ColorPalette.greenish
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: ColorPalette.secondaryColor,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    item.addressType == "self"
                                        ? Icons.home_outlined
                                        : Icons.emoji_transportation_outlined,
                                    color: ColorPalette.primaryColor,
                                  ),
                                  SizedBox(width: Get.width * 0.02),
                                  Expanded(
                                    child: UniversalText(
                                      text: item.addressType == "self"
                                          ? "${item.addressOne}, ${item.addressTwo}, ${item.city}, ${item.state}, ${item.country}, ${item.pincode}."
                                          : " ${item.addressOne}",
                                      fontSize: 15,
                                      color: ColorPalette.secondaryColor,
                                    ),
                                  ),
                                  SizedBox(width: Get.width * 0.01),
                                  Icon(
                                    Icons.arrow_circle_right_sharp,
                                    color: ColorPalette.primaryColor,
                                    size: 30,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<dynamic> orderDialog({
    required BuildContext context,
    required CartController controller,
  }) {
    return AwesomeDialog(
      context: context,
      dialogType: DialogType.question,
      animType: AnimType.bottomSlide,
      headerAnimationLoop: true,
      title: 'Order',
      desc: "Are you sure to want to place orders?",
      btnOkText: "Order",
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
        controller.placeOrder();
      },
      btnCancelOnPress: () {
        // Get.back();
      },
    ).show();
  }
}

class CartItemCard extends StatelessWidget {
  Cart item;
  CartController controller;

  CartItemCard({super.key, required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              child: Image.network(
                BaseUrl.imageBaseUrl(item.product!.productImage.toString()),
                width: 80,
                height: 80,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(width: Get.width * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UniversalText(
                    text:
                        "${item.product!.productName.toString()} ${item.kattatype.toString()}",
                    fontSize: 16,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    color: ColorPalette.primaryColor,
                  ),
                  SizedBox(height: Get.height * 0.005),
                  UniversalText(
                    text: "\u{20B9}${item.price.toString()}",
                    fontSize: 14,
                    color: ColorPalette.primaryColor,
                  ),
                  SizedBox(height: Get.height * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UniversalText(
                        text:
                            '\u20B9${item.quantity! * (double.tryParse(item.price!) ?? 0.0)}',
                        fontSize: 16,
                        color: ColorPalette.secondaryColor,
                      ),
                      QuantitySelector(
                        item: item, // Pass the reactive model object
                        controller: controller, // Pass the controller
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuantitySelector extends StatelessWidget {
  final Cart item;
  final CartController controller;

  const QuantitySelector({
    super.key,
    required this.item,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildActionButton(
            icon: Icons.remove,
            onPressed: () {
              controller.cartUpdate(
                productId: item.product!.id.toString(),
                kattaTypeId: item.kattatypeId.toString(),
                action: "decrement",
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: UniversalText(
              text: '${item.noOfKatta}',
              fontSize: 18,
              color: ColorPalette.primaryColor,
            ),
          ),
          _buildActionButton(
            icon: Icons.add,
            onPressed: () {
              controller.cartUpdate(
                productId: item.product!.id.toString(),
                kattaTypeId: item.kattatypeId.toString(),
                action: "increment",
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: icon == Icons.add
              ? ColorPalette.secondaryColor
              : ColorPalette.greenish,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Icon(
          icon,
          color: icon == Icons.add ? Colors.white : Colors.black54,
        ),
      ),
    );
  }
}
