class TransactionData {
  bool? status;
  String? message;
  List<Transaction>? transaction;

  TransactionData({this.status, this.message, this.transaction});

  TransactionData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      transaction = <Transaction>[];
      json['data'].forEach((v) {
        transaction!.add(Transaction.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (transaction != null) {
      data['data'] = transaction!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Transaction {
  int? paymentId;
  int? billId;
  String? billNo;
  String? paidAmount;
  String? paymentDate;
  String? remarks;
  String? paymentStatus;
  String? createdAt;
  String? receiptNo;

  Transaction(
      {this.paymentId,
        this.billId,
        this.billNo,
        this.paidAmount,
        this.paymentDate,
        this.remarks,
        this.receiptNo,
        this.paymentStatus,
        this.createdAt});

  Transaction.fromJson(Map<String, dynamic> json) {
    paymentId = json['payment_id'];
    billId = json['bill_id'];
    billNo = json['bill_no'];
    paidAmount = json['paid_amount'];
    paymentDate = json['payment_date'];
    remarks = json['remarks'];
    paymentStatus = json['payment_status'];
    receiptNo = json['receipt_no'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['payment_id'] = paymentId;
    data['bill_id'] = billId;
    data['bill_no'] = billNo;
    data['paid_amount'] = paidAmount;
    data['payment_date'] = paymentDate;
    data['remarks'] = remarks;
    data['payment_status'] = paymentStatus;
    data['receipt_no'] = receiptNo;
    data['created_at'] = createdAt;
    return data;
  }
}