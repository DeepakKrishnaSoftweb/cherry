import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/bill_model.dart';
import '../models/message_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class HomeController extends GetxController {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  RxBool isLoading = false.obs;
  RxList<Bill> paidBills = <Bill>[].obs;
  RxList<Bill> unPaidBills = <Bill>[].obs;
  final List<BankInfo> bankList = [
    BankInfo(
      invoiceDate: "12-09-25",
      invoiceNumber: "BN-101",
      amount: "150000",
      paymentStatus: "Unpaid",
      color: Colors.red,
      isChat: false,
    ),
    BankInfo(
      invoiceDate: "15-09-25",
      invoiceNumber: "BN-102",
      amount: "200000",
      paymentStatus: "Unpaid",
      color: Colors.red,
      isChat: false,
    ),
    BankInfo(
      invoiceDate: "17-09-25",
      invoiceNumber: "BN-104",
      amount: "250000",
      paymentStatus: "Unpaid",
      color: Colors.red,
      isChat: false,
    ),
  ];

  final List<BankInfo> bankListUnpaid = [
    BankInfo(
      invoiceDate: "12-09-25",
      invoiceNumber: "BN-101",
      amount: "150000",
      paymentStatus: "Unpaid",
      color: Colors.red,
      isChat: false,
    ),
    BankInfo(
      invoiceDate: "15-09-25",
      invoiceNumber: "BN-102",
      amount: "200000",
      paymentStatus: "Unpaid",
      color: Colors.red,
      isChat: false,
    ),
    BankInfo(
      invoiceDate: "17-09-25",
      invoiceNumber: "BN-104",
      amount: "250000",
      paymentStatus: "Unpaid",
      color: Colors.red,
      isChat: false,
    ),
  ];

  final List<BankInfo> bankListPaid = [
    BankInfo(
      invoiceDate: "10-09-25",
      invoiceNumber: "BN-103",
      amount: "200000",
      paymentStatus: "Paid",
      color: Colors.green,
      isChat: true,
    ),
  ];
  final List<BankInfo> bankListPending = [
    BankInfo(
      invoiceDate: "11-09-25",
      invoiceNumber: "BN-105",
      amount: "200000",
      paymentStatus: "InReview",
      color: Colors.orange,
      isChat: true,
    ),
    BankInfo(
      invoiceDate: "12-09-25",
      invoiceNumber: "BN-106",
      amount: "100000",
      paymentStatus: "InReview",
      color: Colors.orange,
      isChat: false,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    log("Token : ${box.read("Token")}");
    if (box.read("userRole") == "party") {
      bill();
    } else {
      billsByPartyId();
    }
  }

  // Make phone call
  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (!await launchUrl(launchUri)) {
      Get.snackbar("Error", "Could not launch call to $phoneNumber");
    }
  }

  /// Bill
  Future<void> bill() async {
    isLoading.value = true;
    final Result<BillData, MessageModel> data = await ApiClient.billList();
    unPaidBills.clear();
    paidBills.clear();
    data.when(
      (data) {
        if (data.data != null) {
          for (int i = 0; i < data.data!.length; i++) {
            if (data.data![i].billStatus == "unpaid") {
              unPaidBills.add(data.data![i]);
            } else {
              paidBills.add(data.data![i]);
            }
          }
        }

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

  /// Bills by Party Id
  Future<void> billsByPartyId() async {
    isLoading.value = true;
    final Result<BillData, MessageModel> data = await ApiClient.billsByPartyId(
      box.read('partyId'),
    );
    unPaidBills.clear();
    paidBills.clear();
    data.when(
      (data) {
        if (data.data != null) {
          for (int i = 0; i < data.data!.length; i++) {
            if (data.data![i].billStatus == "unpaid") {
              unPaidBills.add(data.data![i]);
            } else {
              paidBills.add(data.data![i]);
            }
          }
        }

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

  /// Refresh
  Future pullToRefresh() async {
    if (box.read("userRole") == "party") {
      bill();
    } else {
      billsByPartyId();
    }
  }
}

class BankInfo {
  final String invoiceDate;
  final String invoiceNumber;
  final String amount;
  final String paymentStatus;
  final Color color;
  final bool isChat;

  BankInfo({
    required this.invoiceDate,
    required this.invoiceNumber,
    required this.amount,
    required this.paymentStatus,
    required this.color,
    required this.isChat,
  });
}
