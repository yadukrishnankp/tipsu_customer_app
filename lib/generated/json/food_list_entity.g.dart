import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/food_list_entity.dart';

FoodListEntity $FoodListEntityFromJson(Map<String, dynamic> json) {
  final FoodListEntity foodListEntity = FoodListEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    foodListEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    foodListEntity.message = message;
  }
  final List<FoodListFoodlist>? foodlist = (json['foodlist'] as List<dynamic>?)
      ?.map(
          (e) => jsonConvert.convert<FoodListFoodlist>(e) as FoodListFoodlist)
      .toList();
  if (foodlist != null) {
    foodListEntity.foodlist = foodlist;
  }
  return foodListEntity;
}

Map<String, dynamic> $FoodListEntityToJson(FoodListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  return data;
}

extension FoodListEntityExtension on FoodListEntity {
  FoodListEntity copyWith({
    String? response,
    String? message,
    List<FoodListFoodlist>? foodlist,
  }) {
    return FoodListEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..foodlist = foodlist ?? this.foodlist;
  }
}

FoodListFoodlist $FoodListFoodlistFromJson(Map<String, dynamic> json) {
  final FoodListFoodlist foodListFoodlist = FoodListFoodlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    foodListFoodlist.id = id;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    foodListFoodlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    foodListFoodlist.category = category;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    foodListFoodlist.imageurl = imageurl;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    foodListFoodlist.categoryname = categoryname;
  }
  return foodListFoodlist;
}

Map<String, dynamic> $FoodListFoodlistToJson(FoodListFoodlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['foodname'] = entity.foodname;
  data['category'] = entity.category;
  data['imageurl'] = entity.imageurl;
  data['categoryname'] = entity.categoryname;
  return data;
}

extension FoodListFoodlistExtension on FoodListFoodlist {
  FoodListFoodlist copyWith({
    int? id,
    String? foodname,
    String? category,
    String? imageurl,
    String? categoryname,
  }) {
    return FoodListFoodlist()
      ..id = id ?? this.id
      ..foodname = foodname ?? this.foodname
      ..category = category ?? this.category
      ..imageurl = imageurl ?? this.imageurl
      ..categoryname = categoryname ?? this.categoryname;
  }
}