import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:cherry/models/address_model.dart';
import 'package:cherry/models/bill_model.dart';
import 'package:cherry/models/parties_model.dart';
import 'package:cherry/models/product_model.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:path/path.dart';

import '../models/bill_details_model.dart';
import '../models/cart_model.dart';
import '../models/categories_model.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../models/order_details_model.dart';
import '../models/order_model.dart';
import '../models/profile_model.dart';
import '../models/state_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';
import '../utils/api/api_base_path.dart';
import '../utils/api/api_end_path.dart';
import '../utils/constants/app_constants/app_strings.dart';

/// Sends an API request based on the given [apiEvent].
/// Returns a stream of [BaseState] objects representing the API request states.

base class ApiClient {
  static final ApiClient _singleton = ApiClient._();

  factory ApiClient() {
    return _singleton;
  }

  ApiClient._();

  /// rest apis header with token
  static Map<String, String> get _restApiHeaders => <String, String>{
    HttpHeaders.authorizationHeader: 'Bearer ${box.read('Token')}',
  };

  //Request-OTP
  static Future<Result<Map<String, dynamic>, MessageModel>> requestOTP(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.requestOtp);
    try {
      final http.Response response = await http.post(url, body: body);

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body)["data"];
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Verify-OTP
  static Future<Result<Map<String, dynamic>, MessageModel>> verifyOTP(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.verifyOtp);
    try {
      final http.Response response = await http.post(url, body: body);

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body)["data"];
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Set Password
  static Future<Result<UserData, MessageModel>> setPassword(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.setPassword);
    try {
      final http.Response response = await http.post(url, body: body);

      if (response.statusCode == 200) {
        final result = UserData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Change Password
  static Future<Result<bool, MessageModel>> changePassword(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.changePassword);
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );
      log("Response : ${response.body}");
      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Bill List
  static Future<Result<BillData, MessageModel>> billList() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.billList);
    print("url : $url");
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      print("Response : ${response.body}");
      if (response.statusCode == 200) {
        final result = BillData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Party List
  static Future<Result<PartyData, MessageModel>> partyList() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.partyList);
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = PartyData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Bill Details
  static Future<Result<BillDetailsData, MessageModel>> billDetails(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.billById(id));
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = BillDetailsData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Bills by party id
  static Future<Result<BillData, MessageModel>> billsByPartyId(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.billsByPartyId(id));
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = BillData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Transaction
  static Future<Result<TransactionData, MessageModel>> transaction(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.transaction(id));
    print("Url : $url");
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      print("Response : ${response.body}");
      if (response.statusCode == 200) {
        final result = TransactionData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Product List
  static Future<Result<ProductData, MessageModel>> productList() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.products);
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = ProductData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Product List By SubCategory
  static Future<Result<ProductData, MessageModel>> productListBySubCategoryId({
    required String categoryId,
    String? subCategoryId,
  }) async {
    final Uri url;
    if (subCategoryId != null) {
      url = Uri.parse(
        BaseUrl.baseUrl +
            ApiEndPoint.productsByCategoryId(categoryId, subCategoryId),
      );
    } else {
      url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.productsById(categoryId));
    }

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = ProductData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Product List
  static Future<Result<ProductData, MessageModel>> productListByPartyId({
    required String partyId,
    required String categoryId,
    String? subCategoryId,
  }) async {
    final Uri url;
    if (subCategoryId != null) {
      url = Uri.parse(
        BaseUrl.baseUrl +
            ApiEndPoint.productsByPartyCategoryId(
              partyId,
              categoryId,
              subCategoryId,
            ),
      );
    } else {
      url = Uri.parse(
        BaseUrl.baseUrl + ApiEndPoint.productsByPartyId(partyId, categoryId),
      );
    }

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = ProductData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Cart List
  static Future<Result<CartData, MessageModel>> cartList() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.cart);
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = CartData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Cart List By PartyId
  static Future<Result<CartData, MessageModel>> cartListByPartyId(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.cartByPartyId(id));
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = CartData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Cart Update KattaType
  static Future<Result<bool, MessageModel>> cartUpdateKattaType(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(
      BaseUrl.baseUrl + ApiEndPoint.cartUpdateKattaType,
    );

    print("Url : $url");
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );
      print("response : $response");

      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Cart Update
  static Future<Result<bool, MessageModel>> cartUpdate(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.cartUpdate);
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Place Order
  static Future<Result<bool, MessageModel>> placeOrder(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.placeOrder);
    print("URL : $url");
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );
      print("STATUSCODE : ${response.body}");
      if (response.statusCode == 201) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  /// Account Update
  static Future<Result<ProfileData, MessageModel>> accountUpdate({
    File? image,
    required Map<String, String> body,
  }) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.profileUpdate);

    try {
      final request = http.MultipartRequest('POST', url);

      request.headers.addAll({
        HttpHeaders.authorizationHeader: 'Bearer ${box.read('Token')}',
      });

      // Add body fields
      request.fields.addAll(body);

      // Add multiple images if provided
      if (image != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'image',
            image.path,
            filename: basename(image.path),
          ),
        );
      }

      // Send request
      final http.StreamedResponse streamedResponse = await request.send();
      final http.Response response = await http.Response.fromStream(
        streamedResponse,
      );

      if (response.statusCode == 200) {
        final result = ProfileData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        final decoded = jsonDecode(response.body);
        return Error(MessageModel.fromJson(decoded));
      }
    } catch (e, trace) {
      return Error(MessageModel(message: 'Something went wrong'));
    }
  }

  /// Add Comment
  static Future<Result<bool, MessageModel>> addComment({
    List<PlatformFile>? images,
    File? voiceNote,
    required Map<String, String> body,
  }) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.paymentComment);

    try {
      final request = http.MultipartRequest('POST', url);

      request.headers.addAll({
        HttpHeaders.authorizationHeader: 'Bearer ${box.read('Token')}',
      });

      // Add body fields
      request.fields.addAll(body);

      // Add multiple images if provided
      if (images != null && images.isNotEmpty) {
        for (int i = 0; i < images.length; i++) {
          final imageFile = images[i];
          request.files.add(
            await http.MultipartFile.fromPath(
              'images[$i]',
              imageFile.path!,
              filename: basename(imageFile.path!),
            ),
          );
        }
      }

      // Add voice note if provided
      if (voiceNote != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'voicenote', // backend key name
            voiceNote.path,
            filename: basename(voiceNote.path),
            contentType: MediaType('audio', 'm4a'),
          ),
        );
      }

      // Send request
      final http.StreamedResponse streamedResponse = await request.send();
      final http.Response response = await http.Response.fromStream(
        streamedResponse,
      );

      print('Response (${response.statusCode}): ${response.body}');

      // Handle success / error
      if (response.statusCode == 201) {
        return const Success(true);
      } else {
        final decoded = jsonDecode(response.body);
        return Error(MessageModel.fromJson(decoded));
      }
    } catch (e, trace) {
      return Error(MessageModel(message: 'Something went wrong'));
    }
  }

  // Order List
  static Future<Result<OrderData, MessageModel>> orderList() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.orderList);

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = OrderData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Orders by party id
  static Future<Result<OrderData, MessageModel>> ordersByPartyId(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.partyOrderList(id));
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = OrderData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Orders by order id
  static Future<Result<OrderDetailsData, MessageModel>> ordersById(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.orderById(id));
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = OrderDetailsData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Delete Order
  static Future<Result<bool, MessageModel>> cancelOrder(String id) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.cancelOrder(id));

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Broker Status Update
  static Future<Result<bool, MessageModel>> brokerStatusUpdate(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.orderStatusUpdate);
    print("Url : $url");
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );
      print("Response : ${response.body}");
      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // State
  static Future<Result<StateData, MessageModel>> states() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.states);

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = StateData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Address List
  static Future<Result<AddressData, MessageModel>> addressList() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.addressList);

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = AddressData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Address List By Party Id
  static Future<Result<AddressData, MessageModel>> addressListByPartyId(
    String id,
  ) async {
    final Uri url = Uri.parse(
      BaseUrl.baseUrl + ApiEndPoint.addressListById(id),
    );

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = AddressData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Delete Address
  static Future<Result<bool, MessageModel>> deleteAddress(String id) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.deleteAddress(id));

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Address by id
  static Future<Result<AddressesData, MessageModel>> addressById(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.addressById(id));

    print("Url : $url");

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      print("Response : ${response.body}");
      if (response.statusCode == 200) {
        final result = AddressesData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Add Address
  static Future<Result<bool, MessageModel>> addAddress(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.addAddress);
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 201) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Update Address
  static Future<Result<bool, MessageModel>> updateAddress(
    Map<String, dynamic> body,
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.updateAddress(id));
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Set Default
  static Future<Result<bool, MessageModel>> setDefault(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.setDefault);
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Address by id
  static Future<Result<AddressesData, MessageModel>> partyOrderById(
    String id,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.partyOrderList(id));
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = AddressesData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  //Chats by bill id
  static Future<Result<ChatData, MessageModel>> chatsByBillId(String id) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.billChat(id));
    print("URL : $url");
    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = ChatData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Add Chat
  static Future<Result<bool, MessageModel>> addChat({
    List<PlatformFile>? images,
    required Map<String, String> body,
  }) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.addChat);

    try {
      final request = http.MultipartRequest('POST', url);

      request.headers.addAll({
        HttpHeaders.authorizationHeader: 'Bearer ${box.read('Token')}',
      });

      // Add body fields
      request.fields.addAll(body);

      // Add multiple images if provided
      if (images != null && images.isNotEmpty) {
        for (int i = 0; i < images.length; i++) {
          final imageFile = images[i];
          request.files.add(
            await http.MultipartFile.fromPath(
              'attachments[$i]',
              imageFile.path!,
              filename: basename(imageFile.path!),
            ),
          );
        }
      }

      // Send request
      final http.StreamedResponse streamedResponse = await request.send();
      final http.Response response = await http.Response.fromStream(
        streamedResponse,
      );

      print('Response (${response.statusCode}): ${response.body}');

      // Handle success / error
      if (response.statusCode == 201) {
        return const Success(true);
      } else {
        final decoded = jsonDecode(response.body);
        return Error(MessageModel.fromJson(decoded));
      }
    } catch (e, trace) {
      return Error(MessageModel(message: 'Something went wrong'));
    }
  }

  // Delete Chat
  static Future<Result<bool, MessageModel>> deleteChat(
    Map<String, dynamic> body,
  ) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.deleteChat);
    try {
      final http.Response response = await http.post(
        url,
        body: body,
        headers: _restApiHeaders,
      );

      log("Response : ${jsonDecode(response.body)}");
      if (response.statusCode == 200) {
        final result = true;
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Category List
  static Future<Result<CategoriesData, MessageModel>> categoryList() async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.categoriesList);

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );
      if (response.statusCode == 200) {
        final result = CategoriesData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }

  // Sub Category List
  static Future<Result<CategoriesData, MessageModel>> subCategoriesList(
    String id,
  ) async {
    final Uri url = Uri.parse(
      BaseUrl.baseUrl + ApiEndPoint.subCategoriesList(id),
    );

    try {
      final http.Response response = await http.get(
        url,
        headers: _restApiHeaders,
      );

      if (response.statusCode == 200) {
        final result = CategoriesData.fromJson(jsonDecode(response.body));
        return Success(result);
      } else {
        return Error(MessageModel.fromJson(jsonDecode(response.body)));
      }
    } catch (exception) {
      rethrow;
    }
  }
}
