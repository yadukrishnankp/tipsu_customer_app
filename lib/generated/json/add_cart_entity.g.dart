import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/add_cart_entity.dart';

AddCartEntity $AddCartEntityFromJson(Map<String, dynamic> json) {
  final AddCartEntity addCartEntity = AddCartEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    addCartEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    addCartEntity.message = message;
  }
  final int? cartid = jsonConvert.convert<int>(json['cartid']);
  if (cartid != null) {
    addCartEntity.cartid = cartid;
  }
  return addCartEntity;
}

Map<String, dynamic> $AddCartEntityToJson(AddCartEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['cartid'] = entity.cartid;
  return data;
}

extension AddCartEntityExtension on AddCartEntity {
  AddCartEntity copyWith({
    String? response,
    String? message,
    int? cartid,
  }) {
    return AddCartEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..cartid = cartid ?? this.cartid;
  }
}