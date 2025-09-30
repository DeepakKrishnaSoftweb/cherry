class MessageModel {
  String? message;

  MessageModel({this.message});

  MessageModel.fromJson(Map<String, dynamic> json) {
    message = json['errors'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['errors'] = message;
    return data;
  }
}