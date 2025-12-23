import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/search_results_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class SearchResultsEntity {
	String? response;
	String? message;
	List<SearchResultsRestlist>? restlist;
	List<SearchResultsUserlist>? userlist;
	List<SearchResultsFoodlist>? foodlist;

	SearchResultsEntity();

	factory SearchResultsEntity.fromJson(Map<String, dynamic> json) => $SearchResultsEntityFromJson(json);

	Map<String, dynamic> toJson() => $SearchResultsEntityToJson(this);

	SearchResultsEntity copyWith({String? response, String? message, List<SearchResultsRestlist>? restlist, List<SearchResultsUserlist>? userlist, List<SearchResultsFoodlist>? foodlist}) {
		return SearchResultsEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..restlist= restlist ?? this.restlist
			..userlist= userlist ?? this.userlist
			..foodlist= foodlist ?? this.foodlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class SearchResultsRestlist {
	String? loginid;
	String? id;
	String? username;
	String? name;
	String? img;
	String? city;
	String? type;

	SearchResultsRestlist();

	factory SearchResultsRestlist.fromJson(Map<String, dynamic> json) => $SearchResultsRestlistFromJson(json);

	Map<String, dynamic> toJson() => $SearchResultsRestlistToJson(this);

	SearchResultsRestlist copyWith({String? loginid, String? id, String? username, String? name, String? img, String? city, String? type}) {
		return SearchResultsRestlist()
			..loginid= loginid ?? this.loginid
			..id= id ?? this.id
			..username= username ?? this.username
			..name= name ?? this.name
			..img= img ?? this.img
			..city= city ?? this.city
			..type= type ?? this.type;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class SearchResultsUserlist {
	int? id;
	String? loginid;
	String? name;
	String? username;
	String? img;

	SearchResultsUserlist();

	factory SearchResultsUserlist.fromJson(Map<String, dynamic> json) => $SearchResultsUserlistFromJson(json);

	Map<String, dynamic> toJson() => $SearchResultsUserlistToJson(this);

	SearchResultsUserlist copyWith({int? id, String? loginid, String? name, String? username, String? img}) {
		return SearchResultsUserlist()
			..id= id ?? this.id
			..loginid= loginid ?? this.loginid
			..name= name ?? this.name
			..username= username ?? this.username
			..img= img ?? this.img;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class SearchResultsFoodlist {
	int? id;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? foodname;
	String? category;
	String? imageurl;
	String? price;
	String? type;
	String? categoryname;
	String? profilename;

	SearchResultsFoodlist();

	factory SearchResultsFoodlist.fromJson(Map<String, dynamic> json) => $SearchResultsFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $SearchResultsFoodlistToJson(this);

	SearchResultsFoodlist copyWith({int? id, String? rloginId, String? rid, String? foodname, String? category, String? imageurl, String? price, String? type, String? categoryname, String? profilename}) {
		return SearchResultsFoodlist()
			..id= id ?? this.id
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..foodname= foodname ?? this.foodname
			..category= category ?? this.category
			..imageurl= imageurl ?? this.imageurl
			..price= price ?? this.price
			..type= type ?? this.type
			..categoryname= categoryname ?? this.categoryname
			..profilename= profilename ?? this.profilename;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}