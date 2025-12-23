import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/registration_entity.dart';

RegistrationEntity $RegistrationEntityFromJson(Map<String, dynamic> json) {
  final RegistrationEntity registrationEntity = RegistrationEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    registrationEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    registrationEntity.message = message;
  }
  return registrationEntity;
}

Map<String, dynamic> $RegistrationEntityToJson(RegistrationEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  return data;
}

extension RegistrationEntityExtension on RegistrationEntity {
  RegistrationEntity copyWith({
    String? response,
    String? message,
  }) {
    return RegistrationEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message;
  }
}