class OrderData {
  bool? status;
  String? message;
  List<Order>? order;

  OrderData({this.status, this.message, this.order});

  OrderData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      order = <Order>[];
      json['data'].forEach((v) {
        order!.add(new Order.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (order != null) {
      data['data'] = order!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Order {
  int? id;
  String? orderNo;
  String? orderDate;
  String? grandTotalAmount;
  String? brokerApproveStatus;
  String? adminApproveStatus;

  Order(
      {this.id,
        this.orderNo,
        this.orderDate,
        this.grandTotalAmount,
        this.brokerApproveStatus,
        this.adminApproveStatus});

  Order.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderNo = json['order_no'];
    orderDate = json['order_date'];
    grandTotalAmount = json['grand_total_amount'];
    brokerApproveStatus = json['broker_approve_status'];
    adminApproveStatus = json['admin_approve_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['order_no'] = orderNo;
    data['order_date'] = orderDate;
    data['grand_total_amount'] = grandTotalAmount;
    data['broker_approve_status'] = brokerApproveStatus;
    data['admin_approve_status'] = adminApproveStatus;
    return data;
  }
}