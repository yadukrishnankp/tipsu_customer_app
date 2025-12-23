import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_search_by_id_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetSearchByIdEntity {
	String? response;
	String? message;
	List<GetSearchByIdRestaurantlist>? restaurantlist;

	GetSearchByIdEntity();

	factory GetSearchByIdEntity.fromJson(Map<String, dynamic> json) => $GetSearchByIdEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetSearchByIdEntityToJson(this);

	GetSearchByIdEntity copyWith({String? response, String? message, List<GetSearchByIdRestaurantlist>? restaurantlist}) {
		return GetSearchByIdEntity()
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
class GetSearchByIdRestaurantlist {
	String? rid;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? profilename;
	dynamic profileurl;
	String? restaurantstatus;
	String? city;
	String? location;
	String? type;
	String? status;

	GetSearchByIdRestaurantlist();

	factory GetSearchByIdRestaurantlist.fromJson(Map<String, dynamic> json) => $GetSearchByIdRestaurantlistFromJson(json);

	Map<String, dynamic> toJson() => $GetSearchByIdRestaurantlistToJson(this);

	GetSearchByIdRestaurantlist copyWith({String? rid, String? rloginId, String? profilename, dynamic profileurl, String? restaurantstatus, String? city, String? location, String? type, String? status}) {
		return GetSearchByIdRestaurantlist()
			..rid= rid ?? this.rid
			..rloginId= rloginId ?? this.rloginId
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