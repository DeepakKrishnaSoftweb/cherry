import 'package:get/get.dart';

class BillController extends GetxController {
  final List<BillItem> billItems = [
    BillItem(
      name: "Chana Dal Lal Tirupati 30kg",
      quantity: 300,
      unit: "kg",
      rate: 74,
      katta: 10,
    ),
    BillItem(
      name: "Moong Magar Kala Gold 30kg",
      quantity: 300,
      unit: "kg",
      rate: 95,
      katta: 10,
    ),
    BillItem(
      name: "Chana Dal Lal Tirupati 30kg",
      quantity: 300,
      unit: "kg",
      rate: 74,
      katta: 10,
    ),
    BillItem(
      name: "Moong Magar Kala Gold 30kg",
      quantity: 300,
      unit: "kg",
      rate: 95,
      katta: 10,
    ),
    BillItem(
      name: "Chana Dal Lal Tirupati 30kg",
      quantity: 300,
      unit: "kg",
      rate: 74,
      katta: 10,
    ),
    BillItem(
      name: "Moong Magar Kala Gold 30kg",
      quantity: 300,
      unit: "kg",
      rate: 95,
      katta: 10,
    ),
    BillItem(
      name: "Chana Dal Lal Tirupati 30kg",
      quantity: 300,
      unit: "kg",
      rate: 74,
      katta: 10,
    ),
    BillItem(
      name: "Moong Magar Kala Gold 30kg",
      quantity: 300,
      unit: "kg",
      rate: 95,
      katta: 10,
    ),
    BillItem(
      name: "Chana Dal Lal Tirupati 30kg",
      quantity: 300,
      unit: "kg",
      rate: 74,
      katta: 10,
    ),
    BillItem(
      name: "Moong Magar Kala Gold 30kg",
      quantity: 300,
      unit: "kg",
      rate: 95,
      katta: 10,
    ),
    BillItem(
      name: "Chana Dal Lal Tirupati 30kg",
      quantity: 300,
      unit: "kg",
      rate: 74,
      katta: 10,
    ),
    BillItem(
      name: "Moong Magar Kala Gold 30kg",
      quantity: 300,
      unit: "kg",
      rate: 95,
      katta: 10,
    ),
    BillItem(
      name: "Chana Dal Lal Tirupati 30kg",
      quantity: 300,
      unit: "kg",
      rate: 74,
      katta: 10,
    ),
  ];

  RxDouble totalAmount = 0.0.obs;
  RxDouble totalQuantity = 0.0.obs;
  RxDouble totalKatta = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    calculateTotal();
  }

  void calculateTotal() {
    totalAmount.value = billItems.fold<num>(
      0.0,
          (sum, BillItem item) => sum + item.amount,
    ).toDouble();
    totalQuantity.value = billItems.fold<num>(
      0.0,
          (sum, BillItem item) => sum + item.quantity,
    ).toDouble();
    totalKatta.value = billItems.fold<num>(
      0.0,
          (sum, BillItem item) => sum + item.katta,
    ).toDouble();
  }


}

class BillItem {
  final String name;
  final double quantity;
  final String unit;
  final double rate;
  final int katta;

  BillItem({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.rate,
    required this.katta,
  });

  double get amount => quantity * rate;
}
