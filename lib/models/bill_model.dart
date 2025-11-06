class BillData {
  bool? status;
  String? message;
  List<Bill>? data;

  BillData({this.status, this.message, this.data});

  BillData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Bill>[];
      json['data'].forEach((v) {
        data!.add(Bill.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Bill {
  int? id;
  int? brokerId;
  String? billNo;
  String? billDate;
  String? grandTotalAmount;
  String? dueAmount;
  String? billStatus;

  Bill({
    this.id,
    this.billNo,
    this.brokerId,
    this.billDate,
    this.grandTotalAmount,
    this.dueAmount,
    this.billStatus,
  });

  Bill.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    brokerId = json['broker_id'];
    billNo = json['bill_no'];
    billDate = json['bill_date'];
    grandTotalAmount = json['grand_total_amount'];
    dueAmount = json['due_amount'];
    billStatus = json['bill_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['broker_id'] = brokerId;
    data['bill_no'] = billNo;
    data['bill_date'] = billDate;
    data['grand_total_amount'] = grandTotalAmount;
    data['due_amount'] = dueAmount;
    data['bill_status'] = billStatus;
    return data;
  }
}
