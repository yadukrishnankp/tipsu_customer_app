import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/otp_sent_entity.dart';

OtpSentEntity $OtpSentEntityFromJson(Map<String, dynamic> json) {
  final OtpSentEntity otpSentEntity = OtpSentEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    otpSentEntity.response = response;
  }
  final String? key = jsonConvert.convert<String>(json['key']);
  if (key != null) {
    otpSentEntity.key = key;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    otpSentEntity.message = message;
  }
  return otpSentEntity;
}

Map<String, dynamic> $OtpSentEntityToJson(OtpSentEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['key'] = entity.key;
  data['message'] = entity.message;
  return data;
}

extension OtpSentEntityExtension on OtpSentEntity {
  OtpSentEntity copyWith({
    String? response,
    String? key,
    String? message,
  }) {
    return OtpSentEntity()
      ..response = response ?? this.response
      ..key = key ?? this.key
      ..message = message ?? this.message;
  }
}