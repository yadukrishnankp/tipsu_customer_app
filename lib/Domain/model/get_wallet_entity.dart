import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_wallet_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetWalletEntity {
	String? response;
	String? message;
	List<GetWalletWallet>? wallet;
	String? lastupdatedtime;
	String? lastupdateddate;

	GetWalletEntity();

	factory GetWalletEntity.fromJson(Map<String, dynamic> json) => $GetWalletEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetWalletEntityToJson(this);

	GetWalletEntity copyWith({String? response, String? message, List<GetWalletWallet>? wallet, String? lastupdatedtime, String? lastupdateddate}) {
		return GetWalletEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..wallet= wallet ?? this.wallet
			..lastupdatedtime= lastupdatedtime ?? this.lastupdatedtime
			..lastupdateddate= lastupdateddate ?? this.lastupdateddate;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetWalletWallet {
	String? amount;

	GetWalletWallet();

	factory GetWalletWallet.fromJson(Map<String, dynamic> json) => $GetWalletWalletFromJson(json);

	Map<String, dynamic> toJson() => $GetWalletWalletToJson(this);

	GetWalletWallet copyWith({String? amount}) {
		return GetWalletWallet()
			..amount= amount ?? this.amount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}