import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/commision_entity.dart';

CommisionEntity $CommisionEntityFromJson(Map<String, dynamic> json) {
  final CommisionEntity commisionEntity = CommisionEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    commisionEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    commisionEntity.message = message;
  }
  final String? commisionper = jsonConvert.convert<String>(
      json['commisionper']);
  if (commisionper != null) {
    commisionEntity.commisionper = commisionper;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    commisionEntity.gst = gst;
  }
  return commisionEntity;
}

Map<String, dynamic> $CommisionEntityToJson(CommisionEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['commisionper'] = entity.commisionper;
  data['gst'] = entity.gst;
  return data;
}

extension CommisionEntityExtension on CommisionEntity {
  CommisionEntity copyWith({
    String? response,
    String? message,
    String? commisionper,
    String? gst,
  }) {
    return CommisionEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..commisionper = commisionper ?? this.commisionper
      ..gst = gst ?? this.gst;
  }
}