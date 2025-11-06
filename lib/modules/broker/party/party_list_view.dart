import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/party_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/api/api_base_path.dart';
import '../../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../utils/constants/app_constants/app_strings.dart';
import '../../drawer/drawer_view.dart';

class PartyListView extends StatelessWidget {
  PartyListView({super.key});

  final PartyController controller = Get.put(PartyController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        key: controller.scaffoldKey,
        drawer: const DrawerScreen(),
        backgroundColor: ColorPalette.greenish,
        appBar: CustomAppBar(
          appBarTitle: "Parties (${controller.partyList.length})",
          leading: IconButton(
            onPressed: () => controller.scaffoldKey.currentState!.openDrawer(),
            icon: Icon(Icons.menu, color: ColorPalette.whiteColor, size: 30),
          ),
        ),
        body: Stack(
          children: [
            controller.partyList.isNotEmpty
                ? RefreshIndicator(
                    onRefresh: controller.pullToRefresh,
                    backgroundColor: ColorPalette.secondaryColor,
                    color: ColorPalette.whiteColor,
                    child: ListView.builder(
                      itemCount: controller.partyList.length,
                      itemBuilder: (context, index) {
                        final party = controller.partyList[index];
                        return Card(
                          margin: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: ColorPalette.whiteColor,
                              // gradient: LinearGradient(
                              //   colors: [Color(0xFF00cc69), Color(0xFF00331a)],
                              //   begin: Alignment.topLeft,
                              //   end: Alignment.bottomRight,
                              // ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: ColorPalette.primaryColor,
                                    child: UniversalText(
                                      text: party.name![0],
                                      fontSize: 20,
                                      color: ColorPalette.whiteColor,
                                    ),
                                  ),
                                  SizedBox(width: Get.width * 0.05),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        UniversalText(
                                          text: party.name.toString(),
                                          fontSize: 18,
                                          color: ColorPalette.primaryColor,
                                        ),
                                        UniversalText(
                                          text:
                                              "${party.mobile}\n${party.email}",
                                          fontSize: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      controller.showActions(
                                        context,
                                        party.id,
                                        party.name,
                                      );
                                    },
                                    child: Icon(
                                      Icons.more_vert,
                                      size: 30,
                                      color: ColorPalette.primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : Center(
                    child: UniversalText(
                      text: controller.isLoading.value ? "" : "No Party Found",
                      fontSize: 22,
                      color: ColorPalette.primaryColor,
                    ),
                  ),
            if (controller.isLoading.value == true) UiConstants.appLoader(),
          ],
        ),
      ),
    );
  }
}
