import 'package:get/get.dart';

import '../controllers/product_controller.dart';
import '../controllers/splash_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController());
  }
}