class AddressData {
  bool? status;
  String? message;
  List<Address>? address;

  AddressData({this.status, this.message, this.address});

  AddressData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      address = <Address>[];
      json['data'].forEach((v) {
        address!.add(Address.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (address != null) {
      data['data'] = address!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AddressesData {
  bool? status;
  String? message;
  Address? address;

  AddressesData({this.status, this.message, this.address});

  AddressesData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    address = json['data'] != null ? Address.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (address != null) {
      data['data'] = address!.toJson();
    }
    return data;
  }
}

class Address {
  int? id;
  int? userId;
  String? addressOne;
  String? addressTwo;
  String? city;
  String? state;
  String? country;
  String? pincode;
  String? phone;
  bool? isDefault;
  String? addressType;

  Address(
      {this.id,
        this.userId,
        this.addressOne,
        this.addressTwo,
        this.city,
        this.state,
        this.country,
        this.pincode,
        this.addressType,
        this.phone,
        this.isDefault});

  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    addressOne = json['address_one'];
    addressTwo = json['address_two'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    pincode = json['pincode'];
    phone = json['phone'];
    isDefault = json['is_default'];
    addressType = json['address_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['address_one'] = addressOne;
    data['address_two'] = addressTwo;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['pincode'] = pincode;
    data['phone'] = phone;
    data['is_default'] = isDefault;
    data['address_type'] = addressType;
    return data;
  }
}