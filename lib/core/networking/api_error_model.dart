import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  final String? message;
  final Map<String, dynamic>? errors;

  ApiErrorModel({
    this.message,
    this.errors,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  // Returns a string containing all the error messages
  String getAllErrorMessages() {
    if (errors.isNullOrEmpty()) return message ?? 'Unknown Error Occurred';

    final errorMessageMap = errors!.entries.map(
      (entrie) {
        final value = entrie.value;
        return '${value.join(',')}';
      },
    ).join('\n');
    return errorMessageMap;
  }
}
