import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/food_search_result_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class FoodSearchResultEntity {
	String? response;
	String? message;
	List<FoodSearchResultFoodlist>? foodlist;

	FoodSearchResultEntity();

	factory FoodSearchResultEntity.fromJson(Map<String, dynamic> json) => $FoodSearchResultEntityFromJson(json);

	Map<String, dynamic> toJson() => $FoodSearchResultEntityToJson(this);

	FoodSearchResultEntity copyWith({String? response, String? message, List<FoodSearchResultFoodlist>? foodlist}) {
		return FoodSearchResultEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..foodlist= foodlist ?? this.foodlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class FoodSearchResultFoodlist {
	int? id;
	String? foodname;
	String? imageurl;
	String? type;

	FoodSearchResultFoodlist();

	factory FoodSearchResultFoodlist.fromJson(Map<String, dynamic> json) => $FoodSearchResultFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $FoodSearchResultFoodlistToJson(this);

	FoodSearchResultFoodlist copyWith({int? id, String? foodname, String? imageurl, String? type}) {
		return FoodSearchResultFoodlist()
			..id= id ?? this.id
			..foodname= foodname ?? this.foodname
			..imageurl= imageurl ?? this.imageurl
			..type= type ?? this.type;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}