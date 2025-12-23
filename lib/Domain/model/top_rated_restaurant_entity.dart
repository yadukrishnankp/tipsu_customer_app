import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/top_rated_restaurant_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class TopRatedRestaurantEntity {
	String? response;
	String? message;
	List<TopRatedRestaurantTopratedlist>? topratedlist;

	TopRatedRestaurantEntity();

	factory TopRatedRestaurantEntity.fromJson(Map<String, dynamic> json) => $TopRatedRestaurantEntityFromJson(json);

	Map<String, dynamic> toJson() => $TopRatedRestaurantEntityToJson(this);

	TopRatedRestaurantEntity copyWith({String? response, String? message, List<TopRatedRestaurantTopratedlist>? topratedlist}) {
		return TopRatedRestaurantEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..topratedlist= topratedlist ?? this.topratedlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class TopRatedRestaurantTopratedlist {
	int? id;
	String? rid;
	String? rloginid;
	String? date;
	String? time;
	String? expdate;
	String? exptime;
	String? status;
	String? createddate;
	String? profilename;
	String? profileurl;
	dynamic restaurantstatus;
	String? city;
	String? location;

	TopRatedRestaurantTopratedlist();

	factory TopRatedRestaurantTopratedlist.fromJson(Map<String, dynamic> json) => $TopRatedRestaurantTopratedlistFromJson(json);

	Map<String, dynamic> toJson() => $TopRatedRestaurantTopratedlistToJson(this);

	TopRatedRestaurantTopratedlist copyWith({int? id, String? rid, String? rloginid, String? date, String? time, String? expdate, String? exptime, String? status, String? createddate, String? profilename, String? profileurl, dynamic restaurantstatus, String? city, String? location}) {
		return TopRatedRestaurantTopratedlist()
			..id= id ?? this.id
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..date= date ?? this.date
			..time= time ?? this.time
			..expdate= expdate ?? this.expdate
			..exptime= exptime ?? this.exptime
			..status= status ?? this.status
			..createddate= createddate ?? this.createddate
			..profilename= profilename ?? this.profilename
			..profileurl= profileurl ?? this.profileurl
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city
			..location= location ?? this.location;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}