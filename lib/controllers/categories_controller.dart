import 'dart:developer';

import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/categories_model.dart';
import '../models/message_model.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class CategoriesController extends GetxController {
  RxBool isLoading = false.obs;

  RxList<Category> categoriesList = <Category>[].obs;
  RxList<Category> subCategoriesList = <Category>[].obs;
  RxString selectedCategory = ''.obs;

  /// Products
  RxList<Products> products = <Products>[].obs;
  RxList<KattaTypes> kattaTypes = <KattaTypes>[].obs;
  RxInt cartCount = 0.obs;
  Map<String, dynamic>? selectedType;

  @override
  void onInit() {
    super.onInit();
    categories();
  }

  /// Categories
  Future<void> categories() async {
    isLoading.value = true;
    update();
    final Result<CategoriesData, MessageModel> data =
        await ApiClient.categoryList();
    categoriesList.clear();

    data.when(
      (data) {
        categoriesList.value = data.category!;

        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Sub Categories
  Future<void> subCategories() async {
    isLoading.value = true;
    update();
    final Result<CategoriesData, MessageModel> data =
        await ApiClient.subCategoriesList(box.read('categoryId'));
    subCategoriesList.clear();

    data.when(
      (data) {
        subCategoriesList.value = data.category!;

        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Product
  Future<void> product({bool? isUpdate = false}) async {
    if (isUpdate == false) {
      isLoading.value = true;
      update();
    }
    final Result<ProductData, MessageModel> data;
    if (box.read("userRole") == "party") {
      data = await ApiClient.productListBySubCategoryId(
        categoryId: box.read("categoryId"),
        subCategoryId: box.read("subCategoryId"),
      );
    } else {
      data = await ApiClient.productListByPartyId(
        partyId: box.read("partyId"),
        categoryId: box.read("categoryId"),
        subCategoryId: box.read("subCategoryId"),
      );
    }

    data.when(
      (data) {
        products.value = data.data!.products!;
        kattaTypes.value = data.data!.kattaTypes!;
        cartCount.value = data.data!.cartCount!;
        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Recommended Product
  Future<void> recommendedProduct({bool? isUpdate = false}) async {
    if (isUpdate == false) {
      isLoading.value = true;
      update();
    }
    final Result<ProductData, MessageModel> data;
    if (box.read("userRole") == "party") {
      data = await ApiClient.productListBySubCategoryId(
        categoryId: box.read("categoryId"),
      );
    } else {
      data = await ApiClient.productListByPartyId(
        partyId: box.read("partyId"),
        categoryId: box.read("categoryId"),
      );
    }

    data.when(
      (data) {
        products.value = data.data!.products!;
        kattaTypes.value = data.data!.kattaTypes!;
        cartCount.value = data.data!.cartCount!;
        isLoading.value = false;
        update();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// kattatype update
  Future<void> kattaTypeUpdate({
    required String productId,
    required String kattaTypeId,
  }) async {
    final productIndex = products.indexWhere(
      (p) => p.id == int.parse(productId),
    );
    if (productIndex == -1) return;

    final product = products[productIndex];
    final int oldQty = product.noOfKatta ?? 0;
    product.noOfKatta = oldQty + 1;
    cartCount = cartCount + 1;
    update();

    final Map<String, dynamic> payload;
    payload = {
      "product_id": productId,
      "kattatype_id": kattaTypeId,
      if (box.read("userRole") != "party") "party_id": box.read("partyId"),
    };

    log('Payload : $payload');
    final result = await ApiClient.cartUpdateKattaType(payload);

    /// Handle only FAILURE
    result.when(
      (success) {
        // DO NOTHING
        // quantity already correct locally
      },
      (error) {
        product.noOfKatta = oldQty;
        update();

        UiConstants.errorSnackBar(
          title: 'Error',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Cart update
  Future<void> cartUpdate({
    required int productId,
    required String kattaTypeId,
    required String action,
  }) async {
    final productIndex = products.indexWhere((p) => p.id == productId);
    if (productIndex == -1) return;

    final product = products[productIndex];
    final int oldQty = product.noOfKatta ?? 0;

    /// local update
    if (action == "increment") {
      product.noOfKatta = oldQty + 1;
    } else {
      if (oldQty == 0) return;
      product.noOfKatta = oldQty - 1;
      if (product.noOfKatta == 0) {
        product.kattatypeId = 0;
        cartCount = cartCount - 1;
      }
    }

    update();

    /// Fire API call (do NOT await UI-wise)
    final payload = {
      "product_id": productId.toString(),
      "kattatype_id": kattaTypeId,
      "action": action,
      if (box.read("userRole") != "party") "party_id": box.read("partyId"),
    };

    final result = await ApiClient.cartUpdate(payload);

    /// Handle only FAILURE
    result.when(
      (success) {
        // DO NOTHING
        // quantity already correct locally
      },
      (error) {
        product.noOfKatta = oldQty;
        update();

        UiConstants.errorSnackBar(
          title: 'Error',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Refresh
  Future pullToRefresh() async {
    if (selectedCategory.value.isNotEmpty) {
      product();
    }
  }
}
