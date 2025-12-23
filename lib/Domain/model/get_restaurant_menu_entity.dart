import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_restaurant_menu_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetRestaurantMenuEntity {
	String? response;
	String? message;
	List<GetRestaurantMenuRestaurantlist>? restaurantlist;

	GetRestaurantMenuEntity();

	factory GetRestaurantMenuEntity.fromJson(Map<String, dynamic> json) => $GetRestaurantMenuEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantMenuEntityToJson(this);

	GetRestaurantMenuEntity copyWith({String? response, String? message, List<GetRestaurantMenuRestaurantlist>? restaurantlist}) {
		return GetRestaurantMenuEntity()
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
class GetRestaurantMenuRestaurantlist {
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? profilename;
	String? profileurl;
	dynamic restaurantstatus;
	String? city;
	String? location;
	String? type;
	String? status;

	GetRestaurantMenuRestaurantlist();

	factory GetRestaurantMenuRestaurantlist.fromJson(Map<String, dynamic> json) => $GetRestaurantMenuRestaurantlistFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantMenuRestaurantlistToJson(this);

	GetRestaurantMenuRestaurantlist copyWith({String? rloginId, String? rid, String? profilename, String? profileurl, dynamic restaurantstatus, String? city, String? location, String? type, String? status}) {
		return GetRestaurantMenuRestaurantlist()
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..profilename= profilename ?? this.profilename
			..profileurl= profileurl ?? this.profileurl
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city
			..location= location ?? this.location
			..type= type ?? this.type
			..status= status ?? this.status;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}