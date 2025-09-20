import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';

import '../utility/constants/string_constants.dart';
import 'api_constants.dart';
import 'connectivity_service.dart';
import 'dio_exception.dart';
import 'request_interceptor.dart';

enum ContentType { urlEncoded, json, multipart }

class DioClient {
  final ConnectivityService connectivityService = ConnectivityService();

  DioClient() {
    _dio = Dio();
    _dio.options.sendTimeout =
        const Duration(milliseconds: APIEndPoints.sendTimeOut);
    _dio.options.connectTimeout =
        const Duration(milliseconds: APIEndPoints.connectionTimeout);
    _dio.options.receiveTimeout =
        const Duration(milliseconds: APIEndPoints.receiveTimeout);
    _dio.interceptors.add(RequestInterceptor());

    _baseUrl = APIEndPoints.baseUrl;
  }

  late Dio _dio;

  late String _baseUrl;


  Future<Either<String, Map<String, dynamic>>> post(
    String path, {
    dynamic body,
    String? newBaseUrl,
    String? token,
    Map<String, String?>? query,
    Map<String, String>? newHeaders,
    ContentType contentType = ContentType.json,
  }) async {
    final hasConnection = await connectivityService.checkInternetConnection();
    if (!hasConnection) {
      return const Left(kNoInternetConnection);
    }
    String url;
    if (newBaseUrl != null) {
      url = newBaseUrl + path;
    } else {
      url = _baseUrl + path;
    }

    var content = 'application/x-www-form-urlencoded';

    if (contentType == ContentType.multipart) {
      content = 'multipart/form-data';
    } else if (contentType == ContentType.json) {
      content = 'application/json; charset=utf-8';
    }

    final headers = {
      'accept': '*/*',
      'Content-Type': content,
    };



    try {
      final response = await _dio.post(
        url,
        data: body ?? {},
        options: Options(headers: newHeaders ?? headers),
      );

      if (response.statusCode == null) {
        return const Left(kSomethingWentWrong);
      }

      if (response.statusCode! < 300) {
        return Right(response.data);
      } else {
        // Handle response error
        debugPrint('Error ${response.statusCode}: ${response.statusMessage}');
        return Left(handleError(response));
      }
    } on DioException catch (e) {
      if (e.error is SocketException) {
        return const Left(kNoInternetConnection);
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        return const Left(kRequestTimeout);
      } else {
        final errorMessage = DioExceptions.fromDioError(e).toString();
        return Left(errorMessage);
      }
    } catch (e, st) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: st);
      return Left(e.toString());
    }
  }



  Future<Either<String, Map<String, dynamic>>> get(
    String path, {
    String? newBaseUrl,
    String? token,
    Map<String, dynamic>? query,
    Map<String, String>? newHeaders,
    MapEntry<String, String>? newHeader,
    ContentType contentType = ContentType.json,
  }) async {
    final hasConnection = await connectivityService.checkInternetConnection();
    if (!hasConnection) {
      return const Left(kNoInternetConnection);
    }
    String url;
    if (newBaseUrl != null) {
      url = newBaseUrl + path;
    } else {
      url = _baseUrl + path;
    }

    var content = 'application/x-www-form-urlencoded';

    if (contentType == ContentType.json) {
      content = 'application/json; charset=utf-8';
    }

    final headers = {
      'accept': '*/*',
      'Content-Type': content,
    };



    try {
      final response = await _dio.get(
        url,
        queryParameters: query,
        options: Options(headers: newHeaders ?? headers),
      );

      if (response.statusCode == null) {
        return const Left(kSomethingWentWrong);
      }

      if (response.statusCode! < 300) {
        return Right(response.data);
      } else {
        // Handle response error
        debugPrint('Error ${response.statusCode}: ${response.statusMessage}');
        return Left(handleError(response));
      }
    } on DioException catch (e) {
      if (e.error is SocketException) {
        return const Left(kNoInternetConnection);
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        return const Left(kRequestTimeout);
      } else {
        final errorMessage = DioExceptions.fromDioError(e).toString();
        return Left(errorMessage);
      }
    } catch (e, st) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: st);
      return Left(e.toString());
    }
  }
}
