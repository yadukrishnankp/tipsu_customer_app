import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/menu_search_result_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class MenuSearchResultEntity {
	String? response;
	String? message;
	List<MenuSearchResultSearchlist>? searchlist;

	MenuSearchResultEntity();

	factory MenuSearchResultEntity.fromJson(Map<String, dynamic> json) => $MenuSearchResultEntityFromJson(json);

	Map<String, dynamic> toJson() => $MenuSearchResultEntityToJson(this);

	MenuSearchResultEntity copyWith({String? response, String? message, List<MenuSearchResultSearchlist>? searchlist}) {
		return MenuSearchResultEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..searchlist= searchlist ?? this.searchlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MenuSearchResultSearchlist {
	int? id;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? foodname;
	String? category;
	String? price;
	String? foodtype;
	String? status;
	String? location;
	String? type;
	String? profilename;
	String? profileurl;
	String? restaurantstatus;
	String? city;

	MenuSearchResultSearchlist();

	factory MenuSearchResultSearchlist.fromJson(Map<String, dynamic> json) => $MenuSearchResultSearchlistFromJson(json);

	Map<String, dynamic> toJson() => $MenuSearchResultSearchlistToJson(this);

	MenuSearchResultSearchlist copyWith({int? id, String? rloginId, String? rid, String? foodname, String? category, String? price, String? foodtype, String? status, String? location, String? type, String? profilename, String? profileurl, String? restaurantstatus, String? city}) {
		return MenuSearchResultSearchlist()
			..id= id ?? this.id
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..foodname= foodname ?? this.foodname
			..category= category ?? this.category
			..price= price ?? this.price
			..foodtype= foodtype ?? this.foodtype
			..status= status ?? this.status
			..location= location ?? this.location
			..type= type ?? this.type
			..profilename= profilename ?? this.profilename
			..profileurl= profileurl ?? this.profileurl
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}