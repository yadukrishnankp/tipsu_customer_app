import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/chat_user_search_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class ChatUserSearchEntity {
	String? response;
	String? message;
	List<ChatUserSearchSearchlist>? searchlist;

	ChatUserSearchEntity();

	factory ChatUserSearchEntity.fromJson(Map<String, dynamic> json) => $ChatUserSearchEntityFromJson(json);

	Map<String, dynamic> toJson() => $ChatUserSearchEntityToJson(this);

	ChatUserSearchEntity copyWith({String? response, String? message, List<ChatUserSearchSearchlist>? searchlist}) {
		return ChatUserSearchEntity()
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
class ChatUserSearchSearchlist {
	String? fuid;
	String? floginid;
	String? name;
	String? bio;
	String? profileurl;

	ChatUserSearchSearchlist();

	factory ChatUserSearchSearchlist.fromJson(Map<String, dynamic> json) => $ChatUserSearchSearchlistFromJson(json);

	Map<String, dynamic> toJson() => $ChatUserSearchSearchlistToJson(this);

	ChatUserSearchSearchlist copyWith({String? fuid, String? floginid, String? name, String? bio, String? profileurl}) {
		return ChatUserSearchSearchlist()
			..fuid= fuid ?? this.fuid
			..floginid= floginid ?? this.floginid
			..name= name ?? this.name
			..bio= bio ?? this.bio
			..profileurl= profileurl ?? this.profileurl;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}