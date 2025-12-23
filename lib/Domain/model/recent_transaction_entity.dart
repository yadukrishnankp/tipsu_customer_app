import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/recent_transaction_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class RecentTransactionEntity {
	String? response;
	String? message;
	List<RecentTransactionTransactionlist>? transactionlist;

	RecentTransactionEntity();

	factory RecentTransactionEntity.fromJson(Map<String, dynamic> json) => $RecentTransactionEntityFromJson(json);

	Map<String, dynamic> toJson() => $RecentTransactionEntityToJson(this);

	RecentTransactionEntity copyWith({String? response, String? message, List<RecentTransactionTransactionlist>? transactionlist}) {
		return RecentTransactionEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..transactionlist= transactionlist ?? this.transactionlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class RecentTransactionTransactionlist {
	int? id;
	String? postid;
	String? orderdate;
	String? referenceid;
	String? status;
	String? useramount;

	RecentTransactionTransactionlist();

	factory RecentTransactionTransactionlist.fromJson(Map<String, dynamic> json) => $RecentTransactionTransactionlistFromJson(json);

	Map<String, dynamic> toJson() => $RecentTransactionTransactionlistToJson(this);

	RecentTransactionTransactionlist copyWith({int? id, String? postid, String? orderdate, String? referenceid, String? status, String? useramount}) {
		return RecentTransactionTransactionlist()
			..id= id ?? this.id
			..postid= postid ?? this.postid
			..orderdate= orderdate ?? this.orderdate
			..referenceid= referenceid ?? this.referenceid
			..status= status ?? this.status
			..useramount= useramount ?? this.useramount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}