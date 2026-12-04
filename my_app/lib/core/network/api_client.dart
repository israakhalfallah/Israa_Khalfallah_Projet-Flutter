import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'api_config.dart';
import 'api_exceptions.dart';

class ApiClient {
  final http.Client _client;
  String? _authToken;
  Future<String?> Function()? _tokenProvider;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  void setAuthToken(String token) {
    _authToken = token;
  }

  void clearAuthToken() {
    _authToken = null;
  }

  void setTokenProvider(Future<String?> Function()? provider) {
    _tokenProvider = provider;
  }

  Future<Map<String, String>> _buildHeaders(
    Map<String, String>? additionalHeaders,
  ) async {
    final headers = <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
    };

    String? token = _authToken;
    if (_tokenProvider != null) {
      try {
        final fresh = await _tokenProvider!();
        if (fresh != null && fresh.isNotEmpty) {
          token = fresh;
          _authToken = fresh;
        }
      } catch (_) {}
    }

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    if (additionalHeaders != null) {
      headers.addAll(additionalHeaders);
    }
    return headers;
  }

  Uri _buildUri(String endpoint, [Map<String, dynamic>? queryParams]) {
    final fullUrl = '${ApiConfig.baseUrl}$endpoint';
    final uri = Uri.parse(fullUrl);
    if (queryParams != null && queryParams.isNotEmpty) {
      return uri.replace(
        queryParameters: queryParams.map((k, v) => MapEntry(k, v.toString())),
      );
    }
    return uri;
  }

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = _buildUri(endpoint, queryParams);
      final reqHeaders = await _buildHeaders(headers);
      final response = await _client
          .get(uri, headers: reqHeaders)
          .timeout(ApiConfig.timeout);
      return _handleResponse(response);
    } on SocketException catch (_) {
      throw NetworkException();
    } on http.ClientException catch (_) {
      throw NetworkException();
    } on TimeoutException catch (_) {
      throw NetworkException(
        'Délai d''attente dépassé lors de la communication avec le serveur.',
      );
    }
  }

  Future<dynamic> post(
    String endpoint, {
    dynamic body,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = _buildUri(endpoint);
      final reqHeaders = await _buildHeaders(headers);
      final response = await _client
          .post(
            uri,
            headers: reqHeaders,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConfig.timeout);
      return _handleResponse(response);
    } on SocketException catch (_) {
      throw NetworkException();
    } on http.ClientException catch (_) {
      throw NetworkException();
    } on TimeoutException catch (_) {
      throw NetworkException(
        'Délai d''attente dépassé lors de la communication avec le serveur.',
      );
    }
  }

  Future<dynamic> put(
    String endpoint, {
    dynamic body,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = _buildUri(endpoint);
      final reqHeaders = await _buildHeaders(headers);
      final response = await _client
          .put(
            uri,
            headers: reqHeaders,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConfig.timeout);
      return _handleResponse(response);
    } on SocketException catch (_) {
      throw NetworkException();
    } on http.ClientException catch (_) {
      throw NetworkException();
    } on TimeoutException catch (_) {
      throw NetworkException(
        'Délai d''attente dépassé lors de la communication avec le serveur.',
      );
    }
  }

  Future<dynamic> delete(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    try {
      final uri = _buildUri(endpoint);
      final reqHeaders = await _buildHeaders(headers);
      final response = await _client
          .delete(uri, headers: reqHeaders)
          .timeout(ApiConfig.timeout);
      return _handleResponse(response);
    } on SocketException catch (_) {
      throw NetworkException();
    } on http.ClientException catch (_) {
      throw NetworkException();
    } on TimeoutException catch (_) {
      throw NetworkException(
        'Délai d''attente dépassé lors de la communication avec le serveur.',
      );
    }
  }

  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    dynamic decodedBody;

    if (response.body.isNotEmpty) {
      try {
        decodedBody = jsonDecode(utf8.decode(response.bodyBytes));
      } catch (_) {
        decodedBody = response.body;
      }
    }

    if (statusCode >= 200 && statusCode < 300) {
      return decodedBody;
    }

    String errorMessage = 'Erreur HTTP $statusCode';
    if (decodedBody is Map && decodedBody.containsKey('message')) {
      errorMessage = decodedBody['message'].toString();
    } else if (decodedBody is Map && decodedBody.containsKey('error')) {
      errorMessage = decodedBody['error'].toString();
    }

    switch (statusCode) {
      case 400:
        throw ApiException(errorMessage, statusCode: 400);
      case 401:
      case 403:
        throw UnauthorizedException(errorMessage);
      case 404:
        throw NotFoundException(errorMessage);
      case 500:
      default:
        throw ServerException(errorMessage);
    }
  }
}