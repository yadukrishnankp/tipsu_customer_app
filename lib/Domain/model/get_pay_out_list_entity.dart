import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_pay_out_list_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetPayOutListEntity {
	String? response;
	String? message;
	List<GetPayOutListRequestlist>? requestlist;

	GetPayOutListEntity();

	factory GetPayOutListEntity.fromJson(Map<String, dynamic> json) => $GetPayOutListEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetPayOutListEntityToJson(this);

	GetPayOutListEntity copyWith({String? response, String? message, List<GetPayOutListRequestlist>? requestlist}) {
		return GetPayOutListEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..requestlist= requestlist ?? this.requestlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetPayOutListRequestlist {
	int? id;
	String? rid;
	String? rloginid;
	String? amount;
	String? date;
	dynamic paiddate;
	String? status;
	String? createddate;
	String? type;

	GetPayOutListRequestlist();

	factory GetPayOutListRequestlist.fromJson(Map<String, dynamic> json) => $GetPayOutListRequestlistFromJson(json);

	Map<String, dynamic> toJson() => $GetPayOutListRequestlistToJson(this);

	GetPayOutListRequestlist copyWith({int? id, String? rid, String? rloginid, String? amount, String? date, dynamic paiddate, String? status, String? createddate, String? type}) {
		return GetPayOutListRequestlist()
			..id= id ?? this.id
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..amount= amount ?? this.amount
			..date= date ?? this.date
			..paiddate= paiddate ?? this.paiddate
			..status= status ?? this.status
			..createddate= createddate ?? this.createddate
			..type= type ?? this.type;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}