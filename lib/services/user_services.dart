import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:trip_nepal/model/user.dart';
import 'package:trip_nepal/services/api_services.dart';
import 'package:trip_nepal/services/exceptions.dart';

class UserServices {
  late ApiServices _api;
  late User user;
  String errorMessage = "";
  bool hasError = false;

  UserServices(ApiServices api) {
    _api = api;
  }

  Future<ApiResponse?> loginByPhone(String phone) async {
    http.Response response = await _api.get("user/findbyphone/$phone");

    return ApiResponse.parse(response);
  }

  Future<Result<ApiResponse>> requestOTP(String value,
      {String key = "phone"}) async {
    try {
      var post = await _api.post("otp/request", body: {key: value});
      return Result.success(ApiResponse.parse(post));
    } catch (e) {
      return Result.failure(e as MyException);
    }
  }

  Future<Result<ApiResponse>> verifyOTP(String otpCode, String phone) async {
    var body = {"phone": phone, "otpCode": otpCode};
    try {
      http.Response response = await _api.post("otp/validate", body: body);
      return Result.success(ApiResponse.parse(response));
    } catch (e) {
      return Result.failure(e as MyException);
    }
  }
}
