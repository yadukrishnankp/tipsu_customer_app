import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/food_search_result_entity.dart';

FoodSearchResultEntity $FoodSearchResultEntityFromJson(
    Map<String, dynamic> json) {
  final FoodSearchResultEntity foodSearchResultEntity = FoodSearchResultEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    foodSearchResultEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    foodSearchResultEntity.message = message;
  }
  final List<FoodSearchResultFoodlist>? foodlist = (json['foodlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<FoodSearchResultFoodlist>(
          e) as FoodSearchResultFoodlist).toList();
  if (foodlist != null) {
    foodSearchResultEntity.foodlist = foodlist;
  }
  return foodSearchResultEntity;
}

Map<String, dynamic> $FoodSearchResultEntityToJson(
    FoodSearchResultEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  return data;
}

extension FoodSearchResultEntityExtension on FoodSearchResultEntity {
  FoodSearchResultEntity copyWith({
    String? response,
    String? message,
    List<FoodSearchResultFoodlist>? foodlist,
  }) {
    return FoodSearchResultEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..foodlist = foodlist ?? this.foodlist;
  }
}

FoodSearchResultFoodlist $FoodSearchResultFoodlistFromJson(
    Map<String, dynamic> json) {
  final FoodSearchResultFoodlist foodSearchResultFoodlist = FoodSearchResultFoodlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    foodSearchResultFoodlist.id = id;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    foodSearchResultFoodlist.foodname = foodname;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    foodSearchResultFoodlist.imageurl = imageurl;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    foodSearchResultFoodlist.type = type;
  }
  return foodSearchResultFoodlist;
}

Map<String, dynamic> $FoodSearchResultFoodlistToJson(
    FoodSearchResultFoodlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['foodname'] = entity.foodname;
  data['imageurl'] = entity.imageurl;
  data['type'] = entity.type;
  return data;
}

extension FoodSearchResultFoodlistExtension on FoodSearchResultFoodlist {
  FoodSearchResultFoodlist copyWith({
    int? id,
    String? foodname,
    String? imageurl,
    String? type,
  }) {
    return FoodSearchResultFoodlist()
      ..id = id ?? this.id
      ..foodname = foodname ?? this.foodname
      ..imageurl = imageurl ?? this.imageurl
      ..type = type ?? this.type;
  }
}