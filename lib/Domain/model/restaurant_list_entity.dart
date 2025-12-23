import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/restaurant_list_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class RestaurantListEntity {
	String? response;
	String? message;
	List<RestaurantListRestaurantlist>? restaurantlist;

	RestaurantListEntity();

	factory RestaurantListEntity.fromJson(Map<String, dynamic> json) => $RestaurantListEntityFromJson(json);

	Map<String, dynamic> toJson() => $RestaurantListEntityToJson(this);

	RestaurantListEntity copyWith({String? response, String? message, List<RestaurantListRestaurantlist>? restaurantlist}) {
		return RestaurantListEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..restaurantlist= restaurantlist ?? this.restaurantlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class RestaurantListRestaurantlist {
	int? id;
	@JSONField(name: "login_id")
	String? loginId;
	String? restauratname;
	String? imageurl;
	String? city;
	String? location;

	RestaurantListRestaurantlist();

	factory RestaurantListRestaurantlist.fromJson(Map<String, dynamic> json) => $RestaurantListRestaurantlistFromJson(json);

	Map<String, dynamic> toJson() => $RestaurantListRestaurantlistToJson(this);

	RestaurantListRestaurantlist copyWith({int? id, String? loginId, String? restauratname, String? imageurl, String? city, String? location}) {
		return RestaurantListRestaurantlist()
			..id= id ?? this.id
			..loginId= loginId ?? this.loginId
			..restauratname= restauratname ?? this.restauratname
			..imageurl= imageurl ?? this.imageurl
			..city= city ?? this.city
			..location= location ?? this.location;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}