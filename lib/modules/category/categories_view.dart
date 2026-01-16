import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/categories_controller.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constants/app_strings.dart';
import 'sub_categories/sub_categories_view.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      appBar: CustomLeadingAppBar(appBarTitle: "Quick Shop (Categories)"),
      body: GetBuilder<CategoriesController>(
        init: CategoriesController(),
        builder: (controller) {
          return Stack(
            children: [
              ListView.builder(
                itemBuilder: (BuildContext context, int index) {
                  return _categoryCard(
                    context,
                    title: controller.categoriesList[index].name.toString(),
                    image: controller.categoriesList[index].image.toString(),
                    onTap: () {
                      storage.categoryId(controller.categoriesList[index].id.toString());
                      controller.selectedCategory.value = '';
                      controller.subCategories();
                      controller.recommendedProduct();
                      Get.to(SubCategoriesView());
                    },
                  );
                },
                itemCount: controller.categoriesList.length,
              ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          );
        },
      ),
    );
  }

  Widget _categoryCard(
      BuildContext context, {
        required String title,
        required String image,
        required VoidCallback onTap,
      }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Image.network(
              //  height: MediaQuery.of(context).size.height * 0.2,
                image,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: UniversalText(
                  text: title,
                  fontSize: 40,
                  color: ColorPalette.whiteColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
