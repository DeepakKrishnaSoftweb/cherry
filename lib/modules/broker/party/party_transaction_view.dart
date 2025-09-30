import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/home_controller.dart';
import '../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../utils/constants/app_constant_ui/universal_textfield.dart';

class PartyTransactionView extends StatelessWidget {
  const PartyTransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      appBar: AppBar(
        elevation: 5,
        title: UniversalText(
          text: "Transactions (${args["partyName"]})",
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

