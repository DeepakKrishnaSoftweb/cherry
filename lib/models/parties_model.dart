class PartyData {
  bool? status;
  String? message;
  List<Party>? parties;

  PartyData({this.status, this.message, this.parties});

  PartyData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      parties = <Party>[];
      json['data'].forEach((v) {
        parties!.add(Party.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (parties != null) {
      data['data'] = parties!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Party {
  int? id;
  String? name;
  String? email;
  String? mobile;
  int? isVerified;
  int? brokerId;
  String? status;
  String? image;
  String? role;
  String? createdAt;
  String? updatedAt;

  Party(
      {this.id,
        this.name,
        this.email,
        this.mobile,
        this.isVerified,
        this.brokerId,
        this.status,
        this.image,
        this.role,
        this.createdAt,
        this.updatedAt});

  Party.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    mobile = json['mobile'];
    image = json['image'];
    isVerified = json['is_verified'];
    brokerId = json['broker_id'];
    status = json['status'];
    role = json['role'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['mobile'] = mobile;
    data['image'] = image;
    data['is_verified'] = isVerified;
    data['broker_id'] = brokerId;
    data['status'] = status;
    data['role'] = role;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}