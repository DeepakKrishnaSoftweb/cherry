class OrderDetailsData {
  bool? status;
  String? message;
  OrderDetails? orderDetails;

  OrderDetailsData({this.status, this.message, this.orderDetails});

  OrderDetailsData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    orderDetails = json['data'] != null ? OrderDetails.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (orderDetails != null) {
      data['data'] = orderDetails!.toJson();
    }
    return data;
  }
}

class OrderDetails {
  int? id;
  String? orderNo;
  String? orderDate;
  String? subtotalAmount;
  String? grandTotalAmount;
  String? brokerApproveStatus;
  String? adminApproveStatus;
  List<Products>? products;

  OrderDetails(
      {this.id,
        this.orderNo,
        this.orderDate,
        this.subtotalAmount,
        this.grandTotalAmount,
        this.brokerApproveStatus,
        this.adminApproveStatus,
        this.products});

  OrderDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderNo = json['order_no'];
    orderDate = json['order_date'];
    subtotalAmount = json['subtotal_amount'];
    grandTotalAmount = json['grand_total_amount'];
    brokerApproveStatus = json['broker_approve_status'];
    adminApproveStatus = json['admin_approve_status'];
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
    data['order_no'] = orderNo;
    data['order_date'] = orderDate;
    data['subtotal_amount'] = subtotalAmount;
    data['grand_total_amount'] = grandTotalAmount;
    data['broker_approve_status'] = brokerApproveStatus;
    data['admin_approve_status'] = adminApproveStatus;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  int? id;
  int? orderId;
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

  Products(
      {this.id,
        this.orderId,
        this.productId,
        this.productname,
        this.hsnCode,
        this.kattatypeId,
        this.kattatype,
        this.kattatypeValue,
        this.noOfKatta,
        this.quantity,
        this.rate,
        this.amount});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    productId = json['product_id'];
    productname = json['productname'];
    hsnCode = json['hsn_code'];
    kattatypeId = json['kattatype_id'];
    kattatype = json['kattatype'];
    kattatypeValue = json['kattatype_value'];
    noOfKatta = json['no_of_katta'];
    quantity = json['quantity'];
    rate = json['rate'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['order_id'] = orderId;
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
    return data;
  }
}