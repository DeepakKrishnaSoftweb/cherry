import 'package:cherry/modules/broker/party/party_transaction_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/party_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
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
        appBar: AppBar(
          elevation: 5,
          automaticallyImplyLeading: false,
          title: UniversalText(
            text: "Parties (${controller.parties.length})",
            fontSize: 22,
            color: ColorPalette.whiteColor,
          ),
          leading: IconButton(
            onPressed: () => controller.scaffoldKey.currentState!.openDrawer(),
            icon: Icon(Icons.menu, color: ColorPalette.whiteColor, size: 30),
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                colors: <Color>[
                  ColorPalette.lightSecondaryColor,
                  ColorPalette.secondaryColor,
                  ColorPalette.primaryColor,
                ],
              ),
            ),
          ),
        ),
        body: ListView.builder(
          itemCount: controller.parties.length,
          itemBuilder: (context, index) {
            final party = controller.parties[index];
            return GestureDetector(
              onTap: () {
                Get.to(
                  PartyTransactionView(),
                  arguments: {"partyName": party.partyName},
                );
              },
              child: Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF00cc69), Color(0xFF00331a)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          backgroundColor: ColorPalette.whiteColor,
                          child: UniversalText(
                            text: party.partyName[0],
                            fontSize: 20,
                            color: ColorPalette.primaryColor,
                          ),
                        ),
                        SizedBox(width: Get.width * 0.05),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UniversalText(
                                text: party.partyName,
                                fontSize: 18,
                                color: ColorPalette.whiteColor,
                              ),
                              UniversalText(
                                text: "${party.phoneNumber}\n${party.email}",
                                fontSize: 16,
                                color: ColorPalette.whiteColor,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_circle_right_rounded,
                          size: 30,
                          color: ColorPalette.whiteColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
