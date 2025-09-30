import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../theme/app_colors.dart';
import '../utils/constants/app_constant_ui/universal_appbar.dart';
import '../utils/constants/app_constant_ui/universal_button.dart';
import '../utils/constants/app_constant_ui/universal_text.dart';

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
            () => ListView.builder(
              padding: const EdgeInsets.all(10.0),
              itemCount: controller.cartItems.length,
              itemBuilder: (context, index) {
                final item = controller.cartItems[index];
                return CartItemCard(item: item);
              },
            ),
          ),
          bottomNavigationBar: Obx(
            () => Container(
              width: Get.width,
              height: Get.height * 0.15,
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
              child:  Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UniversalText(
                        text: "Cart Total :",
                        fontSize: 18,
                        color: ColorPalette.secondaryColor,
                      ),
                      UniversalText(
                        text: "\u20B9${controller.subtotal.value.toString()}",
                        fontSize: 20,
                        color: ColorPalette.primaryColor,
                      ),
                    ],
                  ),
                  SizedBox(height: Get.height * 0.01),
                  UniversalButton(
                    onPressed: () {},
                    text: "Place Order",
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

class CartItemCard extends StatelessWidget {
  final CartItemModel item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Get the controller instance
    final CartController controller = Get.find<CartController>();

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
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                item.image,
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
                    text: item.name,
                    fontSize: 16,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    color: ColorPalette.primaryColor,
                  ),
                  SizedBox(height: Get.height * 0.005),
                  UniversalText(
                    text: item.pricePerKatta,
                    fontSize: 14,
                    color: ColorPalette.primaryColor,
                  ),
                  SizedBox(height: Get.height * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UniversalText(
                        text:
                            '\u20B9${item.cartNumber * (double.tryParse(item.price) ?? 0.0)}',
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
  final CartItemModel item;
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
            onPressed: () =>
                controller.decrementQuantity(item), // Calls controller logic
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: UniversalText(
              text: '${item.cartNumber}',
              fontSize: 18,
              color: ColorPalette.primaryColor,
            ),
          ),
          _buildActionButton(
            icon: Icons.add,
            onPressed: () =>
                controller.incrementQuantity(item), // Calls controller logic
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
