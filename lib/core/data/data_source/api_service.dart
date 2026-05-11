import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/data/data_source/api_error_constants.dart';
import 'package:media_alacarte_assignment/core/data/data_source/api_error_exception_handler.dart';
import 'package:media_alacarte_assignment/core/data/data_source/dio_client.dart';
import 'package:media_alacarte_assignment/core/network_handler/network_handler.dart';
import 'package:media_alacarte_assignment/views/common_helper/informative_snackbar.dart';

class ApiService {
  ApiService._privateConstructor();
  static final ApiService instance = ApiService._privateConstructor();
  // Factory constructor to return the same instance
  factory ApiService() => instance;

  final List<CancelToken> _routeScopedTokens = [];
  final List<CancelToken> _globalTokens = []; //  NEW

  DateTime? _lastSlowToastTime;
  static const Duration _toastCooldown = Duration(seconds: 30);

  int consecutiveSlowCalls = 0;

  void cancelAllRequests() {
    // Cancel route scoped first
    cancelRouteScopedRequests();

    // Cancel ALL global tokens
    for (final token in _globalTokens) {
      if (!token.isCancelled) {
        token.cancel("Force cancelled (Logout)");
      }
    }

    _globalTokens.clear();
  }

  CancelToken createRouteScopedToken() {
    final token = CancelToken();
    _routeScopedTokens.add(token);
    return token;
  }

  void cancelRouteScopedRequests() {
    for (final token in _routeScopedTokens) {
      if (!token.isCancelled) {
        token.cancel("Route changed");
      }
    }
    _routeScopedTokens.clear();
  }

  Future<Response<dynamic>> makeApiRequest({
    required String method,
    required String endpoint,
    bool showInternetConnectionMessage = true,
    bool showSnackbarerror = true,
    bool autoCancelOnRouteChange = true,
    int? connectTimeout,
    int? receiveTimeout,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    dynamic body,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
    CancelToken? cancelToken,
    Map<String, dynamic>? extra, // use this to control token injection
  }) async {
    final dio = _configureDio(connectTimeout, receiveTimeout);

    final isConnected = await isNetworkAvailable();
    if (!isConnected) {
      throw showInternetConnectionMessage
          ? NetworkException.fromStatusCode(
              0,
              StringConstants.youAreOfflinePleaseConnect,
            )
          : "";
    }

    return await _performRequestWithRetry(
      dio: dio,
      method: method,
      endpoint: endpoint,
      queryParameters: queryParameters,
      body: body,
      headers: headers,
      cancelToken: cancelToken,
      retryCount: retryCount,
      retryDelay: retryDelay,
      autoCancelOnRouteChange: autoCancelOnRouteChange,
      showSnackbarerror: showSnackbarerror,
      extra: extra,
    );
  }

  Dio _configureDio(int? connectTimeout, int? receiveTimeout) {
    final dio = DioClient.instance.dio;
    dio.options
      ..connectTimeout = Duration(seconds: connectTimeout ?? 20)
      ..receiveTimeout = Duration(seconds: receiveTimeout ?? 20);
    return dio;
  }

  Future<Response> _performRequestWithRetry({
    required Dio dio,
    required String method,
    required String endpoint,
    required Map<String, dynamic>? queryParameters,
    required dynamic body,
    required Map<String, dynamic>? headers,
    required CancelToken? cancelToken,
    required int retryCount,
    required Duration retryDelay,
    required bool showSnackbarerror,
    required bool autoCancelOnRouteChange,
    required Map<String, dynamic>? extra,
  }) async {
    int attempt = 0;
    final CancelToken effectiveToken;

    if (autoCancelOnRouteChange) {
      effectiveToken = createRouteScopedToken();
    } else {
      effectiveToken = cancelToken ?? CancelToken();
    }

    // 👇 Register ALL tokens globally
    _globalTokens.add(effectiveToken);

    try {
      while (attempt < retryCount) {
        try {
          final Options options = Options(
            method: method,
            headers: headers,
            extra: extra ?? {'authRequired': true},
          );
          final stopwatch = Stopwatch()..start();

          final apiCall = dio.request(
            endpoint,
            queryParameters: queryParameters,
            data: body,
            cancelToken: effectiveToken,
            options: options,
          );

          // ----- SLOW INTERNET DETECTION -----

          Response response;

          // Actual API with hard timeout handled by dio

          response = await apiCall;

          stopwatch.stop();

          // Global slow handling
          _handleSlowApi(stopwatch.elapsed);

          log("API URL: $endpoint");
          log("Query Params: $queryParameters");
          log("Response: ${response.data}");

          return response;
        } on DioException catch (e) {
          await _handleDioError(
            e,
            attempt,
            retryCount,
            retryDelay,
            showSnackbarerror,
          );
          attempt++;
        }
      }
    } finally {
      // ✅ THIS ALWAYS RUNS
      _globalTokens.remove(effectiveToken);
      _routeScopedTokens.remove(effectiveToken);
    }

    throw "Unexpected error occurred.";
  }

  Future<void> _handleDioError(
    DioException e,
    int attempt,
    int retryCount,
    Duration retryDelay,
    bool showSnackbarerror,
  ) async {
    if (CancelToken.isCancel(e)) {
      throw StringConstants.requestCancelledErrorMessage;
    }

    // 👇 Add this block for RECEIVE TIMEOUT
    if (e.type == DioExceptionType.receiveTimeout) {
      if (attempt < retryCount - 1) {
        await Future.delayed(retryDelay);
      } else {
        throw NetworkException.fromStatusCode(
          408, // Use HTTP 408 for Request Timeout
          ApiExceptionErrorConstants.requestTimeoutError,
        );
      }
    }
    // 👇 Existing CONNECTION TIMEOUT block
    else if (e.type == DioExceptionType.connectionTimeout) {
      if (attempt < retryCount - 1) {
        await Future.delayed(retryDelay);
      } else {
        throw NetworkException.fromStatusCode(
          600,
          ApiExceptionErrorConstants.connectionTimeoutError,
        );
      }
    } else {
      final dynamic messageData =
          e.response?.data?['error'] ?? e.response?.data?['message'];
      final String errorMsg = messageData is Map
          ? messageData['error'] ??
                ApiExceptionErrorConstants.internalServerError
          : messageData?.toString() ??
                ApiExceptionErrorConstants.internalServerError;

      if (showSnackbarerror) {
        throw NetworkException.fromStatusCode(
          e.response?.statusCode ?? 500,
          errorMsg,
        );
      } else {
        throw e.response?.statusCode ?? 0;
      }
    }
  }

  void _handleSlowApi(Duration duration) {
    final now = DateTime.now();

    // Cooldown check (avoid spam)
    if (_lastSlowToastTime != null &&
        now.difference(_lastSlowToastTime!) < _toastCooldown) {
      return;
    }

    String message;

    if (duration.inSeconds >= 15) {
      message = "Having trouble reaching server. Please check your connection.";
      consecutiveSlowCalls++;
    } else if (duration.inSeconds >= 8) {
      message = "Connection unstable. Things may take longer than usual.";
      consecutiveSlowCalls++;
    } else if (duration.inSeconds >= 4) {
      message = "Your internet connection seems slow.";
      consecutiveSlowCalls = 0;
    } else {
      consecutiveSlowCalls = 0;
      return;
    }

    _lastSlowToastTime = now;

    showInformativeMessage(
      message: message,
      fontSize: 14,
      backgroundColor: ColorConstants.primarycolor,
      textColor: ColorConstants.blackColor,
    );
  }
}
