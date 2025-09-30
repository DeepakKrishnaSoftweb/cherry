import 'package:get/get.dart';

class CartController extends GetxController {
  // Reactive list to hold the cart items
  final RxList<CartItemModel> cartItems = <CartItemModel>[
    CartItemModel(
      id: "1",
      name: "Masoor Dal",
      image: "assets/images/offline_image/masoor-Dal.png",
      price: "1400",
      pricePerKatta : "1400/10 katta",
      cartNumber: 1,
    ),
    CartItemModel(
      id: "2",
      name: "Moong Dal",
      image: "assets/images/offline_image/mung-dal.png",
      price: "1200",
      pricePerKatta : "1200/10 katta",
      cartNumber: 1,
    ),
    CartItemModel(
      id: "3",
      name: "Toor Dal",
      image: "assets/images/offline_image/toor_dal.webp",
      price: "1050",
      pricePerKatta : "1050/10 katta",
      cartNumber: 1,
    ),
  ].obs;

  RxDouble get subtotal => cartItems.fold(0.0.obs, (sum, item) {
    final price = double.tryParse(item.price) ?? 0.0;
    return (sum.value + (price * item.cartNumber)).obs;
  });

  RxInt get totalItems {
    int total = cartItems.fold(0, (sum, item) => sum + item.cartNumber);
    return total.obs;
  }

  // Business logic to update quantity
  void updateItemQuantity(String itemId, int newQuantity) {
    final item = cartItems.firstWhereOrNull((i) => i.id == itemId);
    if (item != null && newQuantity >= 1) {
      item.cartNumber = newQuantity;
      cartItems.refresh();
    }
  }

  void incrementQuantity(CartItemModel item) {
    item.cartNumber++;
    cartItems.refresh();
  }

  void decrementQuantity(CartItemModel item) {
    if (item.cartNumber > 1) {
      item.cartNumber--;
      cartItems.refresh();
    }
  }
}

class CartItemModel {
   String id;
   String name;
   String image;
   String price;
   String pricePerKatta;
   int cartNumber;

  CartItemModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.cartNumber,
    required this.pricePerKatta,
  });
}
