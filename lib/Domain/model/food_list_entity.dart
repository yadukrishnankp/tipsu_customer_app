import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/food_list_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class FoodListEntity {
	String? response;
	String? message;
	List<FoodListFoodlist>? foodlist;

	FoodListEntity();

	factory FoodListEntity.fromJson(Map<String, dynamic> json) => $FoodListEntityFromJson(json);

	Map<String, dynamic> toJson() => $FoodListEntityToJson(this);

	FoodListEntity copyWith({String? response, String? message, List<FoodListFoodlist>? foodlist}) {
		return FoodListEntity()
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
class FoodListFoodlist {
	int? id;
	String? foodname;
	String? category;
	String? imageurl;
	String? categoryname;

	FoodListFoodlist();

	factory FoodListFoodlist.fromJson(Map<String, dynamic> json) => $FoodListFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $FoodListFoodlistToJson(this);

	FoodListFoodlist copyWith({int? id, String? foodname, String? category, String? imageurl, String? categoryname}) {
		return FoodListFoodlist()
			..id= id ?? this.id
			..foodname= foodname ?? this.foodname
			..category= category ?? this.category
			..imageurl= imageurl ?? this.imageurl
			..categoryname= categoryname ?? this.categoryname;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}