
import 'package:get/get.dart';

class ProductController extends GetxController{
  final List<Product> productList = [
    Product(
      name: "Masoor Dal",
      image:"assets/images/offline_image/masoor-Dal.png",
      price: "1400/10 katta",
      cartNumber: 0,
      rating: 4.5,
    ),
    Product(
      name: "Moong Dal",
      image:"assets/images/offline_image/mung-dal.png",
      price: "1200/10 katta",
      cartNumber: 0,
      rating: 3.0,
    ),
    Product(
      name: "Toor Dal",
      image:"assets/images/offline_image/toor_dal.webp",
      price: "1050/10 katta",
      cartNumber: 0,
      rating: 5.0,
    ),
    Product(
      name: "Masoor Dal",
      image:"assets/images/offline_image/masoor-Dal.png",
      price: "1400/10 katta",
      cartNumber: 0,
      rating: 4.0,
    ),
    Product(
      name: "Moong Dal",
      image:"assets/images/offline_image/mung-dal.png",
      price: "1200/10 katta",
      cartNumber: 0,
      rating: 2.5,
    ),
    Product(
      name: "Toor Dal",
      image:"assets/images/offline_image/toor_dal.webp",
      price: "1050/10 katta",
      cartNumber: 0,
      rating: 4.0,
    ),
    Product(
      name: "Masoor Dal",
      image:"assets/images/offline_image/masoor-Dal.png",
      price: "1400/10 katta",
      cartNumber: 0,
      rating: 2.0,
    ),
    Product(
      name: "Moong Dal",
      image:"assets/images/offline_image/mung-dal.png",
      price: "1200/10 katta",
      cartNumber: 0,
      rating: 2.5,
    ),
    Product(
      name: "Toor Dal",
      image:"assets/images/offline_image/toor_dal.webp",
      price: "1050/10 katta",
      cartNumber: 0,
      rating: 1.0,
    ),
  ];

}
class Product {
  final String name;
  final String image;
  final String price;
  final int cartNumber;
  final double rating;

  Product({
    required this.name,
    required this.image,
    required this.price,
    required this.cartNumber,
    required this.rating,
  });
}
