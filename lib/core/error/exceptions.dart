/// Exception thrown when server returns an error
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException({required this.message, this.statusCode});

  @override
  String toString() => 'ServerException: $message (status: $statusCode)';
}

/// Exception thrown when cache operation fails
class CacheException implements Exception {
  final String message;

  const CacheException({this.message = 'Cache operation failed'});

  @override
  String toString() => 'CacheException: $message';
}

/// Exception thrown when network is unavailable
class NetworkException implements Exception {
  final String message;

  const NetworkException({this.message = 'Network unavailable'});

  @override
  String toString() => 'NetworkException: $message';
}

/// Exception thrown when rate limit is exceeded
class RateLimitException implements Exception {
  final String message;

  const RateLimitException({this.message = 'Rate limit exceeded'});

  @override
  String toString() => 'RateLimitException: $message';
}
