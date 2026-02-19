import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:user_management_system/src/core/connection_checker.dart';
import 'package:user_management_system/src/core/endpoints.dart';

import 'package:user_management_system/src/core/exception.dart';
import 'package:user_management_system/src/core/security/ssl_pinning_interceptor.dart';

/// A reusable and robust API service class using Dio.
class ApiService {
  final Dio _dio;
  final NetworkInfo networkInfo;

  // Base URL for your API. Replace with your actual base URL.
  // Using a placeholder for demonstration purposes.
  static const String _baseUrl = Endpoints.baseUrl;

  ApiService({required this.networkInfo})
    : _dio = Dio(
        BaseOptions(
          baseUrl: _baseUrl,
          connectTimeout: const Duration(
            seconds: 30,
          ), // Reduced from 300 to 30 seconds
          receiveTimeout: const Duration(
            seconds: 30,
          ), // Reduced from 300 to 30 seconds
          sendTimeout: const Duration(seconds: 30), // Added send timeout
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            "Connection": "keep-alive",
            // "Authorization": "Bearer ${sl<UserProvider>().token ?? ""}",
          },
        ),
      ) {
    if (!kIsWeb) {
      SslPinningConfig.apply(_dio);
    }

    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: true,
        error: true,
      ),
    );

    // Add retry interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException error, ErrorInterceptorHandler handler) async {
          if (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.sendTimeout) {
            // Retry the request once
            try {
              final response = await _dio.request(
                error.requestOptions.path,
                data: error.requestOptions.data,
                queryParameters: error.requestOptions.queryParameters,
                options: Options(
                  method: error.requestOptions.method,
                  headers: error.requestOptions.headers,
                ),
              );
              return handler.resolve(response);
            } catch (e) {
              return handler.next(error);
            }
          }
          return handler.next(error);
        },
      ),
    );
  }

  /// Handles Dio errors and converts them into a custom [ApiException].
  ApiException _handleDioError(DioException error) {
    String errorMessage;
    int? statusCode = error.response?.statusCode;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        errorMessage =
            "Connection timeout. Please check your internet connection and try again.";
        break;
      case DioExceptionType.badResponse:
        errorMessage = _handleBadResponse(statusCode, error.response?.data);
        break;
      case DioExceptionType.cancel:
        errorMessage = "Request was cancelled.";
        break;
      case DioExceptionType.connectionError:
        errorMessage =
            "Connection error. Please check your internet connection and try again.";
        break;
      case DioExceptionType.unknown:
      default:
        errorMessage = "An unexpected error occurred. Please try again later.";
        break;
    }
    return ApiException(errorMessage, statusCode: statusCode);
  }

  /// Handles specific status codes for bad responses.
  String _handleBadResponse(int? statusCode, dynamic data) {
    if (data is Map && data.containsKey('message')) {
      return data['message'];
    }

    switch (statusCode) {
      case 400:
        return 'Bad request. Please check your input.';
      case 401:
        return 'Unauthorized. Please login again.';
      case 403:
        return 'Forbidden. You do not have permission to access this.';
      case 404:
        return 'The requested resource was not found.';
      case 500:
        return 'Internal server error. Please try again later.';
      case 502:
        return 'Bad gateway. The server is temporarily unavailable.';
      default:
        return 'Server returned an error: $statusCode.';
    }
  }

  /// Performs a GET request.
  /// Throws [ApiException] on failure.
  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    _dio.options.headers.addAll(headers ?? {});

    try {
      if (await networkInfo.isConnected) {
        final response = await _dio.get(
          endpoint,
          queryParameters: queryParameters?.isNotEmpty ?? false
              ? queryParameters
              : _dio.options.queryParameters,
          options: Options(headers: _dio.options.headers),
        );
        return response.data;
      } else {
        throw ApiException(networkInfo.noNetworkMessage);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException("An unexpected error occurred.");
    }
  }

  /// Performs a POST request.
  /// Throws [ApiException] on failure.
  Future<dynamic> post(
    String endpoint, {
    required Map<String, dynamic> data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    _dio.options.headers.addAll(headers ?? {});
    try {
      if (await networkInfo.isConnected) {
        final response = await _dio.post(
          endpoint,
          data: data['isUpdate'] != null
              ? FormData.fromMap(data)
              : jsonEncode(data),
          queryParameters: queryParameters,
          options: Options(headers: _dio.options.headers),
        );
        // print("data: ${jsonEncode(data)}");
        // print("response: ${response.data}");
        return response.data;
      } else {
        throw ApiException(networkInfo.noNetworkMessage);
      }
    } on DioException catch (e) {
      // print(e.response?.realUri);
      // print(e.response?.statusCode);
      // print(e.response?.data);
      throw ApiException(
        e.response?.data['message'] ?? "An unexpected error occurred.",
      );
    } catch (e) {
      // print(e);
      throw ApiException("An unexpected error occurred.");
    }
  }

  /// Performs a PUT request.
  /// Throws [ApiException] on failure.
  Future<dynamic> put(
    String endpoint, {
    required Map<String, dynamic> data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    _dio.options.headers.addAll(headers ?? {});
    try {
      if (await networkInfo.isConnected) {
        final response = await _dio.put(
          endpoint,
          data: jsonEncode(data),
          queryParameters: queryParameters,
          options: Options(headers: _dio.options.headers),
        );
        return response.data;
      } else {
        throw ApiException(networkInfo.noNetworkMessage);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException("An unexpected error occurred.");
    }
  }

  /// Performs a PATCH request.
  /// Throws [ApiException] on failure.
  Future<dynamic> patch(
    String endpoint, {
    required Map<String, dynamic> data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    _dio.options.headers.addAll(headers ?? {});
    try {
      if (await networkInfo.isConnected) {
        final response = await _dio.patch(
          endpoint,
          data: data,
          queryParameters: queryParameters,
          options: Options(headers: _dio.options.headers),
        );
        return response.data;
      } else {
        throw ApiException(networkInfo.noNetworkMessage);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException("An unexpected error occurred.");
    }
  }
}
