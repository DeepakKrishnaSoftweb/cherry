class ProfileData {
  bool? status;
  String? message;
  Profile? profile;

  ProfileData({this.status, this.message, this.profile});

  ProfileData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    profile = json['data'] != null ? Profile.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (profile != null) {
      data['data'] = profile!.toJson();
    }
    return data;
  }
}

class Profile {
  String? name;
  String? email;
  String? image;

  Profile({this.name, this.email, this.image});

  Profile.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['image'] = image;
    return data;
  }
}
