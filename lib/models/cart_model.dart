class CartData {
  bool? status;
  String? message;
  List<Cart>? cart;
  DefaultAddress? defaultAddress;

  CartData({this.status, this.message, this.cart});

  CartData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      cart = <Cart>[];
      json['data'].forEach((v) {
        cart!.add(Cart.fromJson(v));
      });
    }
    defaultAddress = json['default_address'] != null
        ? DefaultAddress.fromJson(json['default_address'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (cart != null) {
      data['data'] = cart!.map((v) => v.toJson()).toList();
    }
    if (defaultAddress != null) {
      data['default_address'] = defaultAddress!.toJson();
    }
    return data;
  }
}

class Cart {
  int? id;
  int? userId;
  int? productId;
  int? kattatypeId;
  String? kattatype;
  int? kattatypeValue;
  int? noOfKatta;
  int? quantity;
  String? price;
  String? createdAt;
  String? updatedAt;
  Product? product;

  Cart(
      {this.id,
        this.userId,
        this.productId,
        this.kattatypeId,
        this.kattatypeValue,
        this.kattatype,
        this.noOfKatta,
        this.quantity,
        this.price,
        this.createdAt,
        this.updatedAt,
        this.product});

  Cart.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    productId = json['product_id'];
    kattatypeId = json['kattatype_id'];
    kattatype = json['kattatype'];
    kattatypeValue = json['kattatype_value'];
    noOfKatta = json['no_of_katta'];
    quantity = json['quantity'];
    price = json['price'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    product =
    json['product'] != null ? Product.fromJson(json['product']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['product_id'] = productId;
    data['kattatype_id'] = kattatypeId;
    data['kattatype_value'] = kattatypeValue;
    data['kattatype'] = kattatype;
    data['no_of_katta'] = noOfKatta;
    data['quantity'] = quantity;
    data['price'] = price;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (product != null) {
      data['product'] = product!.toJson();
    }
    return data;
  }
}

class Product {
  int? id;
  String? productName;
  String? hsnCode;
  String? productRate;
  String? productImage;
  String? status;
  String? createdAt;
  String? updatedAt;

  Product(
      {this.id,
        this.productName,
        this.hsnCode,
        this.productRate,
        this.productImage,
        this.status,
        this.createdAt,
        this.updatedAt});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productName = json['product_name'];
    hsnCode = json['hsn_code'];
    productRate = json['product_rate'];
    productImage = json['product_image'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
    return data;
  }
}

class DefaultAddress {
  int? id;
  int? userId;
  String? addressOne;
  String? addressTwo;
  String? city;
  String? state;
  String? country;
  String? pincode;
  String? phone;
  String? isDefault;
  String? addressType;

  DefaultAddress(
      {this.id,
        this.userId,
        this.addressOne,
        this.addressTwo,
        this.city,
        this.state,
        this.country,
        this.pincode,
        this.phone,
        this.addressType,
        this.isDefault});

  DefaultAddress.fromJson(Map<String, dynamic> json) {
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