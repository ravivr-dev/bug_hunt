import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

/// Failure for server-related errors
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

/// Failure for cache/local storage errors
class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

/// Failure for network connectivity issues
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'No internet connection'});
}

/// Failure for rate limiting
class RateLimitFailure extends Failure {
  const RateLimitFailure({super.message = 'Rate limit exceeded. Please try again later.'});
}

/// Failure for unknown errors
class UnknownFailure extends Failure {
  const UnknownFailure({super.message = 'An unexpected error occurred'});
}
