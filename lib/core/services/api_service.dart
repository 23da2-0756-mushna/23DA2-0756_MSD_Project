import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'api_platform_stub.dart' if (dart.library.io) 'api_platform_io.dart'
    as platform;

class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static String get baseUrl {
    const configured = String.fromEnvironment('API_BASE_URL', defaultValue: '');
    if (configured.isNotEmpty) {
      return configured;
    }

    if (kIsWeb) {
      return 'http://localhost:4000/api';
    }

    if (platform.isAndroidDevice) {
      return 'http://10.0.2.2:4000/api';
    }

    return 'http://localhost:4000/api';
  }

  Uri _uri(String path, [Map<String, String>? queryParameters]) {
    return Uri.parse('$baseUrl$path').replace(queryParameters: queryParameters);
  }

  Future<dynamic> _request(
    String method,
    String path, {
    Map<String, String>? queryParameters,
    Object? body,
  }) async {
    late http.Response response;
    final uri = _uri(path, queryParameters);
    final headers = {'Content-Type': 'application/json'};

    try {
      switch (method) {
        case 'GET':
          response = await _client.get(uri, headers: headers);
          break;
        case 'POST':
          response = await _client.post(
            uri,
            headers: headers,
            body: body == null ? null : jsonEncode(body),
          );
          break;
        case 'PUT':
          response = await _client.put(
            uri,
            headers: headers,
            body: body == null ? null : jsonEncode(body),
          );
          break;
        case 'DELETE':
          response = await _client.delete(uri, headers: headers);
          break;
        case 'PATCH':
          response = await _client.patch(
            uri,
            headers: headers,
            body: body == null ? null : jsonEncode(body),
          );
          break;
        default:
          throw const ApiException('Unsupported request method.');
      }
    } on ApiException {
      rethrow;
    } on http.ClientException {
      throw ApiException(
        'Could not reach the backend at $baseUrl. Make sure the server is running and the device can access it.',
      );
    } on Exception {
      throw ApiException(
        'Could not reach the backend at $baseUrl. Make sure the server is running and the device can access it.',
      );
    }

    final dynamic payload =
        response.body.isEmpty ? null : jsonDecode(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final message = payload is Map<String, dynamic>
          ? payload['message']?.toString()
          : null;
      throw ApiException(message ?? 'Request failed with ${response.statusCode}.');
    }

    return payload;
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final payload = await _request(
      'POST',
      '/auth/login',
      body: {'email': email, 'password': password},
    );

    return Map<String, dynamic>.from(payload as Map);
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final payload = await _request(
      'POST',
      '/auth/register',
      body: {'name': name, 'email': email, 'password': password},
    );

    return Map<String, dynamic>.from(payload as Map);
  }

  Future<Map<String, dynamic>> getHealth() async {
    final payload = await _request('GET', '/health');
    return Map<String, dynamic>.from(payload as Map);
  }

  Future<List<dynamic>> getProducts({
    String? category,
    String? query,
    bool featuredOnly = false,
  }) async {
    final queryParameters = <String, String>{};
    if (category != null && category.isNotEmpty) {
      queryParameters['category'] = category;
    }
    if (query != null && query.isNotEmpty) {
      queryParameters['q'] = query;
    }
    if (featuredOnly) {
      queryParameters['featured'] = 'true';
    }

    final payload =
        await _request('GET', '/products', queryParameters: queryParameters);
    return List<dynamic>.from(payload as List);
  }

  Future<Map<String, dynamic>> getProductById(int productId) async {
    final payload = await _request('GET', '/products/$productId');
    return Map<String, dynamic>.from(payload as Map);
  }

  Future<List<dynamic>> getCategories() async {
    final payload = await _request('GET', '/categories');
    return List<dynamic>.from(payload as List);
  }

  Future<List<dynamic>> getCart(String userId) async {
    final payload = await _request('GET', '/cart/$userId');
    return List<dynamic>.from(payload as List);
  }

  Future<void> saveCart(String userId, List<Map<String, dynamic>> items) async {
    await _request('PUT', '/cart/$userId', body: {'items': items});
  }

  Future<void> clearCart(String userId) async {
    await _request('DELETE', '/cart/$userId');
  }

  Future<List<dynamic>> getOrders(String email) async {
    final payload = await _request(
      'GET',
      '/orders',
      queryParameters: {'email': email},
    );
    return List<dynamic>.from(payload as List);
  }

  Future<Map<String, dynamic>> getOrderById(String orderId) async {
    final payload = await _request('GET', '/orders/$orderId');
    return Map<String, dynamic>.from(payload as Map);
  }

  Future<Map<String, dynamic>> createOrder(Map<String, dynamic> orderPayload) async {
    final payload = await _request('POST', '/orders', body: orderPayload);
    return Map<String, dynamic>.from(payload as Map);
  }

  Future<Map<String, dynamic>> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    final payload = await _request(
      'PATCH',
      '/orders/$orderId/status',
      body: {'status': status},
    );
    return Map<String, dynamic>.from(payload as Map);
  }
}
