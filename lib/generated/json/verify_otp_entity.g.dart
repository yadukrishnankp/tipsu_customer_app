import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/verify_otp_entity.dart';

VerifyOtpEntity $VerifyOtpEntityFromJson(Map<String, dynamic> json) {
  final VerifyOtpEntity verifyOtpEntity = VerifyOtpEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    verifyOtpEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    verifyOtpEntity.message = message;
  }
  return verifyOtpEntity;
}

Map<String, dynamic> $VerifyOtpEntityToJson(VerifyOtpEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  return data;
}

extension VerifyOtpEntityExtension on VerifyOtpEntity {
  VerifyOtpEntity copyWith({
    String? response,
    String? message,
  }) {
    return VerifyOtpEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message;
  }
}