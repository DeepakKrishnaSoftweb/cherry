class BillDetailsData {
  bool? status;
  String? message;
  DeTails? data;

  BillDetailsData({this.status, this.message, this.data});

  BillDetailsData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? DeTails.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class DeTails {
  int? id;
  String? billNo;
  String? billDate;
  String? buyerName;
  String? brokerName;
  String? grandTotalAmount;
  String? subtotalAmount;
  String? otherCharges;
  String? billStatus;
  String? discountAmount;
  String? receivedAmount;
  String? dueAmount;
  List<Products>? products;

  DeTails(
      {this.id,
        this.billNo,
        this.billDate,
        this.buyerName,
        this.brokerName,
        this.grandTotalAmount,
        this.subtotalAmount,
        this.otherCharges,
        this.billStatus,
        this.discountAmount,
        this.receivedAmount,
        this.dueAmount,
        this.products});

  DeTails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    billNo = json['bill_no'];
    billDate = json['bill_date'];
    buyerName = json['buyer_name'];
    brokerName = json['broker_name'];
    grandTotalAmount = json['grand_total_amount'];
    subtotalAmount = json['subtotal_amount'];
    otherCharges = json['other_charges'];
    billStatus = json['bill_status'];
    receivedAmount = json['received_amount'];
    discountAmount = json['discount_amount'];
    dueAmount = json['due_amount'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['bill_no'] = billNo;
    data['bill_date'] = billDate;
    data['buyer_name'] = buyerName;
    data['broker_name'] = brokerName;
    data['other_charges'] = otherCharges;
    data['subtotal_amount'] = subtotalAmount;
    data['grand_total_amount'] = grandTotalAmount;
    data['bill_status'] = billStatus;
    data['received_amount'] = receivedAmount;
    data['discount_amount'] = discountAmount;
    data['due_amount'] = dueAmount;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  int? id;
  int? billId;
  int? productId;
  String? productname;
  String? hsnCode;
  int? kattatypeId;
  String? kattatype;
  int? kattatypeValue;
  int? noOfKatta;
  String? quantity;
  String? rate;
  String? amount;
  String? createdAt;
  String? updatedAt;

  Products(
      {this.id,
        this.billId,
        this.productId,
        this.productname,
        this.kattatypeId,
        this.kattatype,
        this.kattatypeValue,
        this.noOfKatta,
        this.hsnCode,
        this.quantity,
        this.rate,
        this.amount,
        this.createdAt,
        this.updatedAt});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    billId = json['bill_id'];
    productId = json['product_id'];
    productname = json['productname'];
    hsnCode = json['hsn_code'];
    quantity = json['quantity'];
    kattatypeId = json['kattatype_id'];
    kattatype = json['kattatype'];
    kattatypeValue = json['kattatype_value'];
    noOfKatta = json['no_of_katta'];
    rate = json['rate'];
    amount = json['amount'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['bill_id'] = billId;
    data['product_id'] = productId;
    data['productname'] = productname;
    data['hsn_code'] = hsnCode;
    data['kattatype_id'] = kattatypeId;
    data['kattatype'] = kattatype;
    data['kattatype_value'] = kattatypeValue;
    data['no_of_katta'] = noOfKatta;
    data['quantity'] = quantity;
    data['rate'] = rate;
    data['amount'] = amount;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

