import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_filter_list_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetFilterListEntity {
	String? response;
	String? message;
	List<GetFilterListFilterlist>? filterlist;

	GetFilterListEntity();

	factory GetFilterListEntity.fromJson(Map<String, dynamic> json) => $GetFilterListEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetFilterListEntityToJson(this);

	GetFilterListEntity copyWith({String? response, String? message, List<GetFilterListFilterlist>? filterlist}) {
		return GetFilterListEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..filterlist= filterlist ?? this.filterlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFilterListFilterlist {
	int? id;
	String? intrestid;
	String? intrestname;
	String? imageurl;

	GetFilterListFilterlist();

	factory GetFilterListFilterlist.fromJson(Map<String, dynamic> json) => $GetFilterListFilterlistFromJson(json);

	Map<String, dynamic> toJson() => $GetFilterListFilterlistToJson(this);

	GetFilterListFilterlist copyWith({int? id, String? intrestid, String? intrestname, String? imageurl}) {
		return GetFilterListFilterlist()
			..id= id ?? this.id
			..intrestid= intrestid ?? this.intrestid
			..intrestname= intrestname ?? this.intrestname
			..imageurl= imageurl ?? this.imageurl;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}