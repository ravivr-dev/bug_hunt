import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import '../error/exceptions.dart';
import '../utils/app_constants.dart';

/// Dio HTTP client wrapper with interceptors
class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio();
    _setupInterceptors();
  }

  Dio get dio => _dio;

  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          developer.log(
            '┌────────────────────────────────────────────────────────────────────────────────',
            name: 'HTTP',
          );
          developer.log(
            '│ REQUEST: ${options.method} ${options.uri}',
            name: 'HTTP',
          );
          developer.log(
            '│ HEADERS: ${options.headers}',
            name: 'HTTP',
          );
          if (options.data != null) {
            developer.log(
              '│ BODY: ${options.data}',
              name: 'HTTP',
            );
          }
          developer.log(
            '└────────────────────────────────────────────────────────────────────────────────',
            name: 'HTTP',
          );

          options.headers['Accept'] = 'application/json';
          options.headers['Content-Type'] = 'application/json';
          options.headers['Authorization'] = 'Bearer sk-demo-token-12345';

          return handler.next(options);
        },
        onResponse: (response, handler) {
          developer.log(
            '┌────────────────────────────────────────────────────────────────────────────────',
            name: 'HTTP',
          );
          developer.log(
            '│ RESPONSE: ${response.statusCode} ${response.requestOptions.uri}',
            name: 'HTTP',
          );
          developer.log(
            '└────────────────────────────────────────────────────────────────────────────────',
            name: 'HTTP',
          );
          return handler.next(response);
        },
        onError: (error, handler) {
          developer.log(
            '┌────────────────────────────────────────────────────────────────────────────────',
            name: 'HTTP ERROR',
          );
          developer.log(
            '│ ERROR: ${error.response?.statusCode} ${error.requestOptions.uri}',
            name: 'HTTP ERROR',
          );
          developer.log(
            '│ MESSAGE: ${error.message}',
            name: 'HTTP ERROR',
          );
          developer.log(
            '└────────────────────────────────────────────────────────────────────────────────',
            name: 'HTTP ERROR',
          );
          return handler.next(error);
        },
      ),
    );

    _dio.interceptors.add(
      RetryInterceptor(dio: _dio),
    );
  }
}

/// Retry interceptor for handling transient errors
class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;
  int _retryCount = 0;

  RetryInterceptor({required this.dio, this.maxRetries = 3});

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final shouldRetry = _shouldRetry(err);

    if (shouldRetry && _retryCount < maxRetries) {
      _retryCount++;
      developer.log(
        'Retry attempt $_retryCount for ${err.requestOptions.uri}',
        name: 'RETRY',
      );

      try {
        await Future.delayed(Duration(milliseconds: 500 * _retryCount));

        final response = await dio.fetch(err.requestOptions);
        _retryCount = 0;
        return handler.resolve(response);
      } catch (e) {
        // Continue to error handler if retry fails
      }
    }

    _retryCount = 0;
    return handler.next(err);
  }

  bool _shouldRetry(DioException err) {
    final statusCode = err.response?.statusCode;

    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout) {
      return true;
    }

    if (statusCode != null) {
      return statusCode >= 401 && statusCode < 600;
    }

    return false;
  }
}

/// API client for JSONPlaceholder
class JsonPlaceholderClient {
  final DioClient _dioClient;
  late final Dio _dio;

  JsonPlaceholderClient(this._dioClient) {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.jsonPlaceholderBaseUrl,
      connectTimeout: Duration(milliseconds: AppConstants.connectionTimeout),
      receiveTimeout: Duration(milliseconds: AppConstants.receiveTimeout),
    ));

    _dio.interceptors.addAll(_dioClient.dio.interceptors);
  }

  Dio get dio => _dio;
}

/// API client for GitHub
class GitHubClient {
  final DioClient _dioClient;
  late final Dio _dio;

  GitHubClient(this._dioClient) {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.githubApiBaseUrl,
      connectTimeout: Duration(milliseconds: AppConstants.connectionTimeout),
      receiveTimeout: Duration(milliseconds: AppConstants.receiveTimeout),
    ));

    _dio.interceptors.addAll(_dioClient.dio.interceptors);
  }

  Dio get dio => _dio;
}

/// Helper to convert DioException to our custom exceptions
Exception mapDioException(DioException e) {
  if (e.response?.statusCode == 429) {
    return const RateLimitException();
  }

  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.receiveTimeout ||
      e.type == DioExceptionType.sendTimeout ||
      e.type == DioExceptionType.connectionError) {
    return const NetworkException();
  }

  final statusCode = e.response?.statusCode;
  final message = e.response?.statusMessage ?? e.message ?? 'Unknown error';

  return ServerException(message: message, statusCode: statusCode);
}
