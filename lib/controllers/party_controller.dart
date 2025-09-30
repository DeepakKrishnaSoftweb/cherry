import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartyController extends GetxController {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  final List<Party> parties = [
    Party(
      partyName: "Deepak Traders",
      brokerName: "Rakesh Yadav",
      phoneNumber: "8905424047",
      email: "deepak.sharma@gmail.com",
    ),
    Party(
      partyName: "Pati & Sons",
      brokerName: "Manoj Sharma",
      phoneNumber: "8954789651",
      email: "pati.shree@gmail.com",
    ),
    Party(
      partyName: "Shree Enterprises",
      brokerName: "Raman Raghav",
      phoneNumber: "8905421546",
      email: "s.enterprises@gmail.com",
    ),
    Party(
      partyName: "Shree Enterprises",
      brokerName: "Raman Raghav",
      phoneNumber: "8905421546",
      email: "s.enterprises@gmail.com",
    ),
    Party(
      partyName: "Deepak Traders",
      brokerName: "Rakesh Yadav",
      phoneNumber: "8905424047",
      email: "deepak.sharma@gmail.com",
    ),
    Party(
      partyName: "Pati & Sons",
      brokerName: "Manoj Sharma",
      phoneNumber: "8954789651",
      email: "pati.shree@gmail.com",
    ),
    Party(
      partyName: "Shree Enterprises",
      brokerName: "Raman Raghav",
      phoneNumber: "8905421546",
      email: "s.enterprises@gmail.com",
    ),
    Party(
      partyName: "Shree Enterprises",
      brokerName: "Raman Raghav",
      phoneNumber: "8905421546",
      email: "s.enterprises@gmail.com",
    ),
    Party(
      partyName: "Pati & Sons",
      brokerName: "Manoj Sharma",
      phoneNumber: "8954789651",
      email: "pati.shree@gmail.com",
    ),
    Party(
      partyName: "Shree Enterprises",
      brokerName: "Raman Raghav",
      phoneNumber: "8905421546",
      email: "s.enterprises@gmail.com",
    ),
    Party(
      partyName: "Pati & Sons",
      brokerName: "Manoj Sharma",
      phoneNumber: "8954789651",
      email: "pati.shree@gmail.com",
    ),
  ].obs;
}

class Party {
  final String partyName;
  final String brokerName;
  final String phoneNumber;
  final String email;

  Party({
    required this.partyName,
    required this.brokerName,
    required this.phoneNumber,
    required this.email,
  });
}
