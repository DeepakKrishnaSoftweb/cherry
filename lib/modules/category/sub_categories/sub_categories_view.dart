import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/categories_controller.dart';
import '../../../models/product_model.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/api/api_base_path.dart';
import '../../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../utils/constants/app_constants/app_strings.dart';
import '../../cart/cart_view.dart';

class SubCategoriesView extends StatelessWidget {
  const SubCategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoriesController>(
      init: CategoriesController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorPalette.greenish,
          appBar: CustomLeadingAppBar(
            appBarTitle: "Quick Shop",
            actionWidget1: Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  onPressed: () {
                    Get.to(CartView());
                  },
                  icon: Icon(
                    Icons.shopping_cart,
                    color: ColorPalette.whiteColor,
                    size: 30,
                  ),
                ),
                if (controller.cartCount.value > 0)
                  Positioned(
                    right: 4,
                    top: -2,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 20,
                        minHeight: 20,
                      ),
                      child: Center(
                        child: Text(
                          '${controller.cartCount.value}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          body: RefreshIndicator(
            onRefresh: controller.pullToRefresh,
            backgroundColor: ColorPalette.secondaryColor,
            color: ColorPalette.whiteColor,
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: Get.width,
                      margin: EdgeInsets.symmetric(
                        horizontal: Get.width * 0.02,
                        vertical: Get.height * 0.01,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: Get.width * 0.02,
                        vertical: Get.height * 0.015,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 3, right: 10),
                            child: UniversalText(
                              text: "SUB CATEGORY",
                              fontSize: 18,
                            ),
                          ),
                          Container(
                            height: Get.height * 0.04,
                            width: Get.width * 0.5,
                            //margin: EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Container(
                              alignment: Alignment.centerLeft,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: ColorPalette.primaryColor,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Obx(
                                () => DropdownButton(
                                  borderRadius: BorderRadius.circular(15),
                                  padding: const EdgeInsets.only(left: 5),
                                  icon: const Icon(Icons.keyboard_arrow_down),
                                  isExpanded: true,
                                  underline: const SizedBox(),
                                  value:
                                      controller.selectedCategory.value.isEmpty
                                      ? null
                                      : controller.selectedCategory.value,
                                  hint: UniversalText(
                                    text: "Select Category",
                                    fontSize: 14,
                                    color: ColorPalette.primaryColor,
                                  ),
                                  items: controller.subCategoriesList
                                      .map(
                                        (element) => DropdownMenuItem(
                                          value: element.id.toString(),
                                          child: UniversalText(
                                            text: element.name.toString(),
                                            fontSize: 12,
                                            color: ColorPalette.primaryColor,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    controller.selectedCategory.value = value
                                        .toString();
                                    storage.subCategoryId(value.toString());
                                    controller.product();
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // controller.selectedCategory.value == ""
                    //     ? Center(
                    //         child: UniversalText(
                    //           text: "Select Sub Category",
                    //           fontSize: 22,
                    //           color: ColorPalette.primaryColor,
                    //         ),
                    //       )
                    //     :
                    Padding(
                      padding: EdgeInsets.only(left: Get.width * 0.03),
                      child: UniversalText(
                                  text: controller.selectedCategory.value == "" ? "Recommended Products" : "Products",
                                  fontSize: 20,
                                  color: ColorPalette.primaryColor,
                                ),
                    ),
                    controller.products.isNotEmpty
                        ? Expanded(
                            child: Obx(
                              () => GridView.builder(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2, // 2 items per row
                                      // crossAxisSpacing: 12,
                                      // mainAxisSpacing: 12,
                                      childAspectRatio:
                                          0.75, // controls card height
                                    ),
                                itemCount: controller.products.length,
                                itemBuilder: (context, index) {
                                  return ProductCard(
                                    product: controller.products[index],
                                    controller: controller,
                                  );
                                },
                              ),
                            ),
                          )
                        : Center(
                            child: UniversalText(
                              text: controller.isLoading.value ? "" : "No Product Found",
                              fontSize: 22,
                              color: ColorPalette.primaryColor,
                            ),
                          ),
                  ],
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

class ProductCard extends StatelessWidget {
  Products product;
  CategoriesController controller;

  ProductCard({super.key, required this.product, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: 2,
            offset: Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(
                  product.productImage.toString(),
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),
              Positioned(
                bottom: -12,
                left: 0,
                right: 5,
                child: product.noOfKatta == 0
                    ? Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: ColorPalette.secondaryColor,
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
                          child: GestureDetector(
                            onTap: () {
                              if (product.kattatypeId == 0) {
                                UiConstants.snackBarDark(
                                  title: 'Info!',
                                  message: "Please select katta size first...",
                                );
                              } else {
                                controller.cartUpdate(
                                  productId: product.id!,
                                  kattaTypeId: product.kattatypeId.toString(),
                                  action: "increment",
                                );
                              }
                            },
                            child: UniversalText(
                              text: "Add to Cart",
                              fontSize: 15,
                              color: ColorPalette.whiteColor,
                            ),
                          ),
                        ),
                      )
                    : Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 2),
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
                                    productId: product.id!,
                                    kattaTypeId: product.kattatypeId.toString(),
                                    action: "decrement",
                                  );
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Text(
                                  product.noOfKatta.toString(),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                              _buildActionButton(
                                icon: Icons.add,
                                onPressed: () {
                                  controller.cartUpdate(
                                    productId: product.id!,
                                    kattaTypeId: product.kattatypeId.toString(),
                                    action: "increment",
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Get.height * 0.01),
                UniversalText(
                  text: product.productName.toString(),
                  fontSize: 16,
                  color: ColorPalette.primaryColor,
                ),
                SizedBox(height: Get.height * 0.01),
                Container(
                  height: Get.height * 0.04,
                  width: Get.width * 0.3,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorPalette.primaryColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: DropdownButton(
                      borderRadius: BorderRadius.circular(15),
                      padding: const EdgeInsets.only(left: 5),
                      icon: const Icon(Icons.keyboard_arrow_down),
                      isExpanded: true,
                      underline: const SizedBox(),
                      value: product.kattatypeId != 0
                          ? product.kattatypeId
                          : null,
                      hint: UniversalText(
                        text: "Select Type",
                        fontSize: 12,
                        color: ColorPalette.primaryColor,
                      ),
                      items: controller.kattaTypes
                          .map(
                            (element) => DropdownMenuItem(
                              value: element.id,
                              child: UniversalText(
                                text: element.kattaType.toString(),
                                fontSize: 12,
                                color: ColorPalette.primaryColor,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          product.kattatypeId = value;
                          controller.kattaTypeUpdate(
                            productId: product.id.toString(),
                            kattaTypeId: product.kattatypeId.toString(),
                          );
                        }
                        //controller.changeDropdown(value);
                      },
                    ),
                  ),
                ),
              ],
            ),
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
