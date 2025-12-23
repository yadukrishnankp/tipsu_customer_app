import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_bank_account_by_id_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetBankAccountByIdEntity {
	String? response;
	String? message;
	List<GetBankAccountByIdBanklist>? banklist;

	GetBankAccountByIdEntity();

	factory GetBankAccountByIdEntity.fromJson(Map<String, dynamic> json) => $GetBankAccountByIdEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetBankAccountByIdEntityToJson(this);

	GetBankAccountByIdEntity copyWith({String? response, String? message, List<GetBankAccountByIdBanklist>? banklist}) {
		return GetBankAccountByIdEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..banklist= banklist ?? this.banklist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetBankAccountByIdBanklist {
	int? id;
	String? rid;
	String? rloginid;
	String? bankname;
	String? acountnumber;
	String? ifsccode;
	String? branch;
	String? accountholdername;
	String? status;
	String? primaryaccount;
	String? createddate;
	String? type;

	GetBankAccountByIdBanklist();

	factory GetBankAccountByIdBanklist.fromJson(Map<String, dynamic> json) => $GetBankAccountByIdBanklistFromJson(json);

	Map<String, dynamic> toJson() => $GetBankAccountByIdBanklistToJson(this);

	GetBankAccountByIdBanklist copyWith({int? id, String? rid, String? rloginid, String? bankname, String? acountnumber, String? ifsccode, String? branch, String? accountholdername, String? status, String? primaryaccount, String? createddate, String? type}) {
		return GetBankAccountByIdBanklist()
			..id= id ?? this.id
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..bankname= bankname ?? this.bankname
			..acountnumber= acountnumber ?? this.acountnumber
			..ifsccode= ifsccode ?? this.ifsccode
			..branch= branch ?? this.branch
			..accountholdername= accountholdername ?? this.accountholdername
			..status= status ?? this.status
			..primaryaccount= primaryaccount ?? this.primaryaccount
			..createddate= createddate ?? this.createddate
			..type= type ?? this.type;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}