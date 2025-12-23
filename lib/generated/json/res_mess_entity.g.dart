import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';

ResMessEntity $ResMessEntityFromJson(Map<String, dynamic> json) {
  final ResMessEntity resMessEntity = ResMessEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    resMessEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    resMessEntity.message = message;
  }
  return resMessEntity;
}

Map<String, dynamic> $ResMessEntityToJson(ResMessEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  return data;
}

extension ResMessEntityExtension on ResMessEntity {
  ResMessEntity copyWith({
    String? response,
    String? message,
  }) {
    return ResMessEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message;
  }
}