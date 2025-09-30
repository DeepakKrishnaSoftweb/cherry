import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:record/record.dart';

import '../theme/app_colors.dart';
import '../utils/constants/app_constant_ui/universal_text.dart';

class HomeController extends GetxController {
  var scaffoldKey = GlobalKey<ScaffoldState>();


  final List<BankInfo> bankList = [
    BankInfo(
      invoiceDate: "09-09-25",
      invoiceNumber: "BN-101",
      amount: "200000",
      paymentStatus: "InReview",
    ),
    BankInfo(
      invoiceDate: "12-09-25",
      invoiceNumber: "BN-102",
      amount: "150000",
      paymentStatus: "Unpaid",
    ),
    BankInfo(
      invoiceDate: "15-09-25",
      invoiceNumber: "BN-103",
      amount: "350000",
      paymentStatus: "Paid",
    ),
  ];


}

class BankInfo {
  final String invoiceDate;
  final String invoiceNumber;
  final String amount;
  final String paymentStatus;

  BankInfo({
    required this.invoiceDate,
    required this.invoiceNumber,
    required this.amount,
    required this.paymentStatus,
  });
}
