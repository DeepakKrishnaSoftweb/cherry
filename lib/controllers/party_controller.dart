import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
import '../models/parties_model.dart';
import '../routes/app_routes.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constant_ui/universal_text.dart';
import '../utils/constants/app_constants/app_strings.dart';

class PartyController extends GetxController {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  RxBool isLoading = false.obs;
  RxList<Party> partyList = <Party>[].obs;

  @override
  void onInit() {
    super.onInit();
    log("Token : ${box.read("Token")}");
    parties();
  }

  /// Parties List
  Future<void> parties() async {
    isLoading.value = true;
    final Result<PartyData, MessageModel> data = await ApiClient.partyList();
    data.when(
      (data) {
        partyList.value = data.parties!;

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

  void showActions(context, id, name) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              _bottomSheetOption(
                icon: Icons.ac_unit_outlined,
                text: "Orders",
                onTap: () async {
                  Get.back();
                  storage.partyId(id.toString());
                  Get.toNamed(
                    AppRoutes.brokerOrdersView,
                    arguments: {"partyName": name.toString()},
                  );
                },
              ),
              //SizedBox(height: Get.height * 0.01),
              _bottomSheetOption(
                icon: Icons.file_present,
                text: "Bills",
                onTap: () async {
                  Get.back();

                  storage.partyId(id.toString());
                  Get.toNamed(
                    AppRoutes.partyBillView,
                    arguments: {"partyName": name.toString()},
                  );
                },
              ),
              _bottomSheetOption(
                icon: Icons.file_present,
                text: "Place order for ${name.toString()}",
                onTap: () async {
                  Get.back();
                  storage.partyId(id.toString());
                  Get.toNamed(AppRoutes.categories);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bottomSheetOption({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Icon(icon, color: ColorPalette.primaryColor),
              const SizedBox(width: 10),
              UniversalText(text: text, fontSize: 18),
            ],
          ),
        ),
      ),
    );
  }

  /// Refresh
  Future pullToRefresh() async {
    parties();
  }
}
