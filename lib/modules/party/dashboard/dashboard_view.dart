import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cherry/routes/app_routes.dart';
import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/home_controller.dart';
import '../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../utils/constants/app_constant_ui/universal_textfield.dart';
import '../../../utils/constants/app_constants/app_strings.dart';
import '../../broker/party/party_list_view.dart';
import '../../drawer/drawer_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      key: controller.scaffoldKey,
      drawer: const DrawerScreen(),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 5,
        leading: IconButton(
          onPressed: () => controller.scaffoldKey.currentState!.openDrawer(),
          icon: Icon(Icons.menu, color: ColorPalette.whiteColor, size: 30),
        ),
        title: UniversalText(
         // text: "Hi, ${box.read("userName")}",
          text: "Transactions",
          fontSize: 22,
          color: ColorPalette.whiteColor,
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
      body: GetBuilder<HomeController>(
        init: HomeController(),
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(
                  ColorPalette.secondaryColor,
                ),
                dataRowColor: MaterialStateProperty.all(
                  ColorPalette.whiteColor,
                ),
                columnSpacing: 24,
                border: TableBorder.all(
                  color: ColorPalette.greyColor,
                  width: 1,
                ),
                columns: [
                  DataColumn(
                    label: UiConstants.tableHeaderText(title: "Invoice Date"),
                  ),
                  DataColumn(
                    label: UiConstants.tableHeaderText(title: "Invoice Number"),
                  ),
                  DataColumn(
                    label: UiConstants.tableHeaderText(title: "Amount"),
                  ),
                  DataColumn(
                    label: UiConstants.tableHeaderText(title: "Payment Status"),
                  ),
                  DataColumn(
                    label: UiConstants.tableHeaderText(title: "Add Comment"),
                  ),
                ],
                rows: controller.bankList.map((bank) {
                  return DataRow(
                    onLongPress: () {
                      Get.toNamed(
                        "/bill",
                        arguments: {
                          "invoiceNumber": bank.invoiceNumber,
                          "invoiceDate": bank.invoiceDate,
                        },
                      );
                    },
                    cells: [
                      DataCell(
                        InkWell(
                          onTap: () {
                            Get.toNamed(
                              "/bill",
                              arguments: {
                                "invoiceNumber": bank.invoiceNumber,
                                "invoiceDate": bank.invoiceDate,
                              },
                            );
                          },
                          child: UiConstants.tableRowText(
                            title: bank.invoiceDate,
                          ),
                        ),
                      ),
                      DataCell(
                        UiConstants.tableRowText(title: bank.invoiceNumber),
                      ),
                      DataCell(
                        UiConstants.tableRowText(
                          title: "\u{20B9}${bank.amount}",
                        ),
                      ),
                      DataCell(
                        UiConstants.tableRowText(title: bank.paymentStatus),
                      ),
                      DataCell(
                        Center(
                          child: GestureDetector(
                            // onTap: () => dialog(
                            //   context: context,
                            //   controller: controller,
                            // ),
                            onTap: () => Get.toNamed(AppRoutes.addComment),
                            child: Container(
                              margin: EdgeInsets.all(5),
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.orange,
                              ),
                              child: Icon(
                                Icons.comment,
                                color: ColorPalette.whiteColor,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}

// dialog({required BuildContext context, required HomeController controller}) {
//   return AwesomeDialog(
//     context: context,
//     dialogType: DialogType.info,
//     animType: AnimType.bottomSlide,
//     dismissOnTouchOutside: false,
//     body: Obx(
//       () => SizedBox(
//         width: double.infinity,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             UniversalText(
//               text: "Add Comment",
//               fontSize: 22,
//               color: ColorPalette.primaryColor,
//             ),
//             SizedBox(height: Get.height * 0.02),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 10),
//               child: UniversalTextFormField(
//                 controller: controller.dialogController,
//                 hintText: "Enter your comment...",
//                 keyboardType: TextInputType.multiline,
//                 minLines: 4,
//                 maxLines: null,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Comment field cannot be empty";
//                   }
//                   return null;
//                 },
//               ),
//             ),
//             Align(
//               alignment: Alignment.centerRight,
//               child: TextButton(
//                 onPressed: () {
//                   controller.pickFiles();
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Icon(Icons.add, color: ColorPalette.primaryColor),
//                     SizedBox(height: Get.width * 0.02),
//                     UniversalText(
//                       text: "Attachment",
//                       fontSize: 16,
//                       color: ColorPalette.primaryColor,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             // SizedBox(height: Get.height * 0.02),
//             controller.selectedFile.value == null
//                 ? UniversalText(
//                     text: "No file selected",
//                     fontSize: 14,
//                     color: ColorPalette.primaryColor,
//                   )
//                 : controller.filePreview(controller.selectedFile.value!),
//             SizedBox(height: Get.height * 0.02),
//           ],
//         ),
//       ),
//     ),
//     btnOkOnPress: () {},
//     btnOkColor: ColorPalette.secondaryColor,
//     btnCancelOnPress: controller.clearSelected,
//     width: MediaQuery.of(context).size.width,
//     dialogBackgroundColor: Colors.white,
//     dialogBorderRadius: BorderRadius.circular(10),
//     isDense: true, // remove rounded corners
//   ).show();
// }
