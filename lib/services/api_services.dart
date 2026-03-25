import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:trip_nepal/services/exceptions.dart';

class ApiServices {
  final String baseURL;

  ApiServices(this.baseURL);
  Map<String, String> _addHeader(Map<String, String>? config) {
    final Map<String, String> headers = {
      'Content-Type': 'application/json; charset=UTF-8'
    };
    if (config != null && config.isNotEmpty) {
      headers.addAll(config);
    }
    return headers;
  }

  Future<http.Response> get(String url, {Map<String, String>? config}) async {
    Map<String, String> headers = _addHeader(config);

    try {
      final response = await http.get(
        Uri.parse(baseURL + url),
        headers: headers,
      );
      if (response.statusCode >= 500) {
        throw ServerException("Internal Server Exception.");
      }
      return response;
    } on SocketException {
      throw NetworkException("Unable to connect to server, please try again.");
    } catch (e) {
      throw MyException("something went wrong. $e");
    }
  }

  Future<http.Response> post(String url,
      {Map<String, dynamic>? body, Map<String, String>? config}) async {
    Map<String, String> headers = _addHeader(config);
    try {
      final response = await http.post(
        Uri.parse(baseURL + url),
        headers: headers,
        body: jsonEncode(body),
      );
      if (response.statusCode >= 500) {
        throw ServerException("Internal Server Exception.");
      }
      return response;
    } on SocketException {
      throw NetworkException("Unable to connect to server, please try again.");
    } catch (e) {
      throw MyException("something went wrong. $e");
    }
  }

  Future<http.Response> put(String url,
      {String? body, Map<String, String>? config}) async {
    Map<String, String> headers = _addHeader(config);

    try {
      final response = await http.put(
        Uri.parse(baseURL + url),
        headers: headers,
        body: jsonEncode(body),
      );
      if (response.statusCode >= 500) {
        throw ServerException("Internal Server Exception.");
      }
      return response;
    } on SocketException {
      throw NetworkException("Unable to connect to server, please try again.");
    } catch (e) {
      throw MyException("something went wrong. $e");
    }
  }

  Future<http.Response> delete(String url,
      {String? body, Map<String, String>? config}) async {
    Map<String, String> headers = _addHeader(config);

    try {
      final response = await http.delete(
        Uri.parse(baseURL + url),
        headers: headers,
        body: jsonEncode(body),
      );
      if (response.statusCode >= 500) {
        throw ServerException("Internal Server Exception.");
      }
      return response;
    } on SocketException {
      throw NetworkException("Unable to connect to server, please try again.");
    } catch (e) {
      throw MyException("something went wrong. $e");
    }
  }
}

class Result<T> {
  final T? data;
  final MyException? error;

  Result.success(this.data) : error = null;
  Result.failure(this.error) : data = null;
}

class ApiResponse {
  int? count;
  dynamic data;
  List<dynamic>? status;
  String? requestAt;
  String? responseAt;
  String? path;
  String? token;
  Map<String, String>? header;

  ApiResponse.parse(http.Response response) {
    String responseBody = response.body;
    Map<String, dynamic> body = jsonDecode(responseBody);
    count = body["count"];
    status = body["status"];
    requestAt = body["RequestAt"];
    responseAt = body["ResponseAt"];
    path = body["path"];
    data = body["data"];
    header = response.headers;
  }
}
