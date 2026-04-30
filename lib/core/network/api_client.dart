import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import '../constants/app_constants.dart';
import '../exceptions/app_exceptions.dart';

/// HTTP client using Dio for making API requests
class ApiClient {
  late final Dio _dio;
  final Logger _logger = Logger();

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.tmdbBaseUrl,
        connectTimeout: AppConstants.connectionTimeout,
        receiveTimeout: AppConstants.apiTimeout,
        sendTimeout: AppConstants.apiTimeout,
        contentType: Headers.jsonContentType,
      ),
    );

    // Add interceptors
    _dio.interceptors.add(_ApiInterceptor(_logger));
  }

  /// Make a GET request
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      _logger.i('Fetching: $path with params: $queryParameters');
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: {
          ...?queryParameters,
          'api_key': AppConstants.tmdbApiKey,
        },
      );

      _logger.i('Response status: ${response.statusCode}');
      if (response.statusCode == 200) {
        return response.data ?? {};
      } else {
        _logger.e('Bad status code: ${response.statusCode}');
        throw ApiException(
          'Failed to load data',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      _logger.e('DioException: ${e.toString()}');
      throw _handleDioException(e);
    } catch (e) {
      _logger.e('Error: $e');
      rethrow;
    }
  }

  /// Make a POST request
  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        path,
        data: data,
        queryParameters: {
          ...?queryParameters,
          'api_key': AppConstants.tmdbApiKey,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data ?? {};
      } else {
        throw ApiException(
          'Failed to post data',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  /// Handle Dio exceptions
  AppException _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException('Request timeout');
      case DioExceptionType.badResponse:
        return ApiException(
          e.response?.data?['status_message'] ?? 'Bad response',
          statusCode: e.response?.statusCode,
        );
      case DioExceptionType.cancel:
        return NetworkException('Request cancelled');
      case DioExceptionType.unknown:
        return NetworkException(e.message ?? 'Unknown error occurred');
      default:
        return NetworkException('Network error: ${e.message}');
    }
  }
}

/// Interceptor for logging and adding common headers
class _ApiInterceptor extends Interceptor {
  final Logger logger;

  _ApiInterceptor(this.logger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.d('API Request: ${options.method} ${options.path}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d('API Response: ${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e('API Error: ${err.message}');
    handler.next(err);
  }
}
