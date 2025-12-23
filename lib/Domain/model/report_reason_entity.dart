import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/report_reason_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class ReportReasonEntity {
	String? response;
	String? message;
	List<ReportReasonReasonlist>? reasonlist;

	ReportReasonEntity();

	factory ReportReasonEntity.fromJson(Map<String, dynamic> json) => $ReportReasonEntityFromJson(json);

	Map<String, dynamic> toJson() => $ReportReasonEntityToJson(this);

	ReportReasonEntity copyWith({String? response, String? message, List<ReportReasonReasonlist>? reasonlist}) {
		return ReportReasonEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..reasonlist= reasonlist ?? this.reasonlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class ReportReasonReasonlist {
	int? id;
	String? complaint;

	ReportReasonReasonlist();

	factory ReportReasonReasonlist.fromJson(Map<String, dynamic> json) => $ReportReasonReasonlistFromJson(json);

	Map<String, dynamic> toJson() => $ReportReasonReasonlistToJson(this);

	ReportReasonReasonlist copyWith({int? id, String? complaint}) {
		return ReportReasonReasonlist()
			..id= id ?? this.id
			..complaint= complaint ?? this.complaint;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}