import 'package:csc_picker_plus/csc_picker_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../controllers/address_controller.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_button.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constant_ui/universal_textfield.dart';
import '../../utils/core/network_overlay.dart';

class AddAddressView extends StatelessWidget {
  const AddAddressView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      appBar: CustomLeadingAppBar(
        appBarTitle: args["isEdit"] == "0" ? "Add Address" : "Edit Address",
      ),
      body: GetBuilder<AddressController>(
        init: AddressController(),
        builder: (controller) {
          return Stack(
            children: [
              args["isEdit"] == "2"
                  ? SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          children: [
                            SizedBox(height: Get.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.address1Controller,
                              hintText: "Enter transport address",
                              keyboardType: TextInputType.multiline,
                              minLines: 3,
                              maxLines: null,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Transport field cannot be empty";
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: Get.height * 0.04),
                            UniversalButton(
                              onPressed: () {
                                if (args["isEdit"] == "0") {
                                  controller.addAddress();
                                } else if (args["isEdit"] == "1") {
                                  controller.updateAddress();
                                }else {
                                  controller.transportUpdateAddress();
                                }
                              },
                              text: "SUBMIT",
                            ),
                          ],
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          children: [
                            SizedBox(height: Get.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.address1Controller,
                              labelText: 'Address',
                              hintText: 'Enter address',
                              prefixIcon: Icons.apartment,
                              keyboardType: TextInputType.text,
                            ),
                            SizedBox(height: Get.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.address2Controller,
                              labelText: 'Landmark & Area',
                              hintText: 'Enter Landmark & Area',
                              prefixIcon: Icons.landscape,
                              keyboardType: TextInputType.text,
                            ),
                            SizedBox(height: Get.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.pinCodeController,
                              labelText: 'Pincode',
                              hintText: 'Enter your pincode',
                              prefixIcon: Icons.pinch_outlined,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(6),
                              ],
                            ),
                            SizedBox(height: Get.height * 0.02),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: ColorPalette.primaryColor,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 45,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      border: Border.all(
                                        color: Colors.green.shade200,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: Obx(
                                        () => DropdownButton(
                                          isExpanded: true,
                                          value:
                                              controller
                                                  .selectedState
                                                  .value
                                                  .isEmpty
                                              ? null
                                              : controller.selectedState.value,
                                          hint: const UniversalText(
                                            text: "Select State",
                                            fontSize: 17,
                                            color: ColorPalette.primaryColor,
                                          ),
                                          items: controller.statesList
                                              .map(
                                                (state) => DropdownMenuItem(
                                                  value: state.stateName
                                                      .toString(),
                                                  child: Text(
                                                    state.stateName.toString(),
                                                    style: const TextStyle(
                                                      fontSize: 17,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                          onChanged: (value) {
                                            controller.selectedState.value =
                                                value.toString();
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: Get.height * 0.01),
                                  Container(
                                    height: 45,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      border: Border.all(
                                        color: Colors.green.shade200,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: TextFormField(
                                      controller: controller.cityController,
                                      cursorColor: ColorPalette.primaryColor,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Select City",
                                        hintStyle: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: Get.height * 0.01),
                                  Container(
                                    height: 45,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      border: Border.all(
                                        color: Colors.green.shade200,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        const Text(
                                          "🇮🇳 ",
                                          style: TextStyle(fontSize: 22),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: TextFormField(
                                            enabled: false,
                                            decoration: const InputDecoration(
                                              border: InputBorder.none,
                                              hintText: "India",
                                              hintStyle: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                        ),
                                        //const Icon(Icons.arrow_drop_down, color: Colors.black54),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: Get.height * 0.005),
                            Obx(
                              () => CheckboxListTile(
                                title: const Text("Set as Default"),
                                value: controller.isDefault.value,
                                contentPadding: EdgeInsets.zero,
                                onChanged: controller.toggleDefault,
                                activeColor: ColorPalette.primaryColor,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),
                            ),
                            SizedBox(height: Get.height * 0.04),
                            UniversalButton(
                              onPressed: () {
                                if (args["isEdit"] == "0") {
                                  controller.addAddress();
                                } else {
                                  controller.updateAddress();
                                }
                              },
                              text: "SUBMIT",
                            ),
                          ],
                        ),
                      ),
                    ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          );
        },
      ),
    );
  }
}
