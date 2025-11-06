class ProductData {
  bool? status;
  String? message;
  Data? data;

  ProductData({this.status, this.message, this.data});

  ProductData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  List<Products>? products;
  List<KattaTypes>? kattaTypes;
  int? cartCount;

  Data({this.products, this.kattaTypes, this.cartCount});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(Products.fromJson(v));
      });
    }
    if (json['kattatypes'] != null) {
      kattaTypes = <KattaTypes>[];
      json['kattatypes'].forEach((v) {
        kattaTypes!.add(KattaTypes.fromJson(v));
      });
    }
    cartCount = json['cartcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    if (kattaTypes != null) {
      data['kattatypes'] = kattaTypes!.map((v) => v.toJson()).toList();
    }
    data['cartcount'] = cartCount;
    return data;
  }
}

class Products {
  int? id;
  String? productName;
  String? hsnCode;
  String? productRate;
  String? productImage;
  String? status;
  String? createdAt;
  String? updatedAt;
  int? kattatypeId;
  String? kattatype;
  int? noOfKatta;

  Products(
      {this.id,
        this.productName,
        this.hsnCode,
        this.productRate,
        this.productImage,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.kattatypeId,
        this.kattatype,
        this.noOfKatta});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productName = json['product_name'];
    hsnCode = json['hsn_code'];
    productRate = json['product_rate'];
    productImage = json['product_image'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    kattatypeId = json['kattatype_id'];
    kattatype = json['kattatype'];
    noOfKatta = json['no_of_katta'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_name'] = productName;
    data['hsn_code'] = hsnCode;
    data['product_rate'] = productRate;
    data['product_image'] = productImage;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['kattatype_id'] = kattatypeId;
    data['kattatype'] = kattatype;
    data['no_of_katta'] = noOfKatta;
    return data;
  }
}

class KattaTypes {
  int? id;
  String? kattaType;
  String? createdAt;
  String? updatedAt;

  KattaTypes({this.id, this.kattaType, this.createdAt, this.updatedAt});

  KattaTypes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    kattaType = json['katta_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['katta_type'] = kattaType;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}