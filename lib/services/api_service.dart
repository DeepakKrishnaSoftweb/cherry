
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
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
  static Map<String, String> get _restApiHeaders =>
      <String, String>{
        HttpHeaders.authorizationHeader: 'Bearer ${box.read('Token')}'
      };

  //Request-OTP
  static Future<Result<Map<String, dynamic>, MessageModel>> requestOTP(
      Map<String, dynamic> body) async {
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
      Map<String, dynamic> body) async {
    final Uri url = Uri.parse(BaseUrl.baseUrl + ApiEndPoint.veriryOtp);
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
      Map<String, dynamic> body) async {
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
}