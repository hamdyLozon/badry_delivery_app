import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/session_expired_handler.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioFactory {
  DioFactory._(); // Private constructor

  static Dio? dio;

  static Dio getDio() {
    Duration timeOut = const Duration(seconds: 30);

    if (dio == null) {
      dio = Dio();
      dio!
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut;

      _addDioHeaders();
      _addDioInterceptor();
    }

    return dio!;
  }

  static Future<void> _addDioHeaders() async {
    final token =
        await SharedPrefHelper.getSecuredString(SharedPrefKeys.userToken);
    dio?.options.headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'Content-Language': 'ar',
    };
  }

  static void setTokenIntoHeaderAfterLogin(String token) {
    dio?.options.headers['Authorization'] = 'Bearer $token';
  }

  static void _addDioInterceptor() {
    dio?.interceptors.addAll([
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          handler.next(options);
        },
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (DioException error, handler) async {
          if (error.response?.statusCode == 401) {
            final refreshed = await _handleRefreshToken();

            if (refreshed) {
              final opts = Options(
                method: error.requestOptions.method,
                headers: dio?.options.headers,
              );

              try {
                final cloneReq = await dio!.request(
                  error.requestOptions.path,
                  options: opts,
                  data: error.requestOptions.data,
                  queryParameters: error.requestOptions.queryParameters,
                );

                return handler.resolve(cloneReq);
              } catch (e) {
                return handler.next(error);
              }
            } else {
              print('❌ فشل تجديد التوكن. يجب تسجيل الخروج.');
              SessionExpiredHandler.onSessionExpired();
            }
          }

          return handler.next(error);
        },
      ),
    ]);
  }

  static Future<bool> _handleRefreshToken() async {
    try {
      final refreshToken =
          await SharedPrefHelper.getSecuredString(SharedPrefKeys.refreshToken);

      final refreshDio = Dio();
      final response = await refreshDio.post(
        'https://badry.site/api/refresh-token',
        data: {
          'refresh_token': refreshToken,
        },
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['access_token'];
        final newRefreshToken = response.data['refresh_token'];

        await SharedPrefHelper.setSecuredString(
            SharedPrefKeys.userToken, newAccessToken);
        await SharedPrefHelper.setSecuredString(
            SharedPrefKeys.refreshToken, newRefreshToken);

        dio?.options.headers['Authorization'] = 'Bearer $newAccessToken';
        return true;
      }
    } catch (e) {
      print('❌ Refresh token failed: $e');
    }

    return false;
  }
}
