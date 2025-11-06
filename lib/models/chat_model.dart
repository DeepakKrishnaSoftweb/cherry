class ChatData {
  bool? status;
  String? message;
  List<Chat>? chat;

  ChatData({this.status, this.message, this.chat});

  ChatData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      chat = <Chat>[];
      json['data'].forEach((v) {
        chat!.add(Chat.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (chat != null) {
      data['data'] = chat!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Chat {
  int? id;
  int? billId;
  String? sender;
  String? receiver;
  String? message;
  List<String>? attachments;
  bool? isRead;
  bool? isSelf;
  String? chatDate;
  String? chatTime;

  Chat(
      {this.id,
        this.billId,
        this.sender,
        this.receiver,
        this.message,
        this.attachments,
        this.isRead,
        this.isSelf,
        this.chatDate,
        this.chatTime});

  Chat.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    billId = json['bill_id'];
    sender = json['sender'];
    receiver = json['receiver'];
    message = json['message'];
    attachments = json['attachments'].cast<String>();
    isRead = json['is_read'];
    isSelf = json['is_self'];
    chatDate = json['chat_date'];
    chatTime = json['chat_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['bill_id'] = billId;
    data['sender'] = sender;
    data['receiver'] = receiver;
    data['message'] = message;
    data['attachments'] = attachments;
    data['is_read'] = isRead;
    data['is_self'] = isSelf;
    data['chat_date'] = chatDate;
    data['chat_time'] = chatTime;
    return data;
  }
}