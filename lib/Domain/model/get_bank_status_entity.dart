import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_bank_status_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetBankStatusEntity {
	String? response;
	List<GetBankStatusBanklist>? banklist;

	GetBankStatusEntity();

	factory GetBankStatusEntity.fromJson(Map<String, dynamic> json) => $GetBankStatusEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetBankStatusEntityToJson(this);

	GetBankStatusEntity copyWith({String? response, List<GetBankStatusBanklist>? banklist}) {
		return GetBankStatusEntity()
			..response= response ?? this.response
			..banklist= banklist ?? this.banklist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetBankStatusBanklist {
	int? id;
	String? status;
	String? primaryaccount;

	GetBankStatusBanklist();

	factory GetBankStatusBanklist.fromJson(Map<String, dynamic> json) => $GetBankStatusBanklistFromJson(json);

	Map<String, dynamic> toJson() => $GetBankStatusBanklistToJson(this);

	GetBankStatusBanklist copyWith({int? id, String? status, String? primaryaccount}) {
		return GetBankStatusBanklist()
			..id= id ?? this.id
			..status= status ?? this.status
			..primaryaccount= primaryaccount ?? this.primaryaccount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}