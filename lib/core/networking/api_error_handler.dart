import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:dio/dio.dart';
class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionError:
          return ApiErrorModel(message: 'تعذر الاتصال بالخادم. يرجى التحقق من اتصال الإنترنت.');
        case DioExceptionType.cancel:
          return ApiErrorModel(message: 'تم إلغاء الطلب إلى الخادم.');
        case DioExceptionType.connectionTimeout:
          return ApiErrorModel(message: 'انتهت مهلة الاتصال بالخادم. حاول مرة أخرى.');
        case DioExceptionType.unknown:
          return ApiErrorModel(
              message: 'فشل الاتصال بالخادم. تحقق من اتصالك بالإنترنت.');
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(
              message: 'انتهت مهلة الاستجابة من الخادم. يرجى المحاولة لاحقاً.');
        case DioExceptionType.badResponse:
          return _handleError(error.response!.data);
        case DioExceptionType.sendTimeout:
          return ApiErrorModel(
              message: 'انتهت مهلة إرسال البيانات إلى الخادم. حاول مرة أخرى.');
        default:
          return ApiErrorModel(message: 'حدث خطأ غير متوقع. يرجى المحاولة لاحقاً.');
      }
    } else {
      return ApiErrorModel(message: 'حدث خطأ غير معروف.');
    }
  }
}


ApiErrorModel _handleError(dynamic data) {
  print('Error data: $data');

  if (data is Map<String, dynamic>) {
    return ApiErrorModel(
      message: data['message']?.toString() ?? 'Unknown error occurred',
      errors: data['errors'],
    );
  } else {
    return ApiErrorModel(message: 'Invalid error format', errors: null);
  }
}
