import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_order_list_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetOrderListEntity {
	String? response;
	String? message;
	List<GetOrderListOrderlist>? orderlist;

	GetOrderListEntity();

	factory GetOrderListEntity.fromJson(Map<String, dynamic> json) => $GetOrderListEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetOrderListEntityToJson(this);

	GetOrderListEntity copyWith({String? response, String? message, List<GetOrderListOrderlist>? orderlist}) {
		return GetOrderListEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..orderlist= orderlist ?? this.orderlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetOrderListOrderlist {
	int? id;
	String? rid;
	String? rloginid;
	String? orderdate;
	String? ordertime;
	double? grandtotal;
	String? paymenttype;
	String? referenceid;
	String? status;
	String? restaurantname;
	String? profileurl;
	dynamic restaurantstatus;
	String? city;
	String? review;
	List<GetOrderListOrderlistItemlist>? itemlist;
	List<GetOrderListOrderlistAddons>? addons;

	GetOrderListOrderlist();

	factory GetOrderListOrderlist.fromJson(Map<String, dynamic> json) => $GetOrderListOrderlistFromJson(json);

	Map<String, dynamic> toJson() => $GetOrderListOrderlistToJson(this);

	GetOrderListOrderlist copyWith({int? id, String? rid, String? rloginid, String? orderdate, String? ordertime, double? grandtotal, String? paymenttype, String? referenceid, String? status, String? restaurantname, String? profileurl, dynamic restaurantstatus, String? city, String? review, List<GetOrderListOrderlistItemlist>? itemlist, List<GetOrderListOrderlistAddons>? addons}) {
		return GetOrderListOrderlist()
			..id= id ?? this.id
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..orderdate= orderdate ?? this.orderdate
			..ordertime= ordertime ?? this.ordertime
			..grandtotal= grandtotal ?? this.grandtotal
			..paymenttype= paymenttype ?? this.paymenttype
			..referenceid= referenceid ?? this.referenceid
			..status= status ?? this.status
			..restaurantname= restaurantname ?? this.restaurantname
			..profileurl= profileurl ?? this.profileurl
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city
			..review= review ?? this.review
			..itemlist= itemlist ?? this.itemlist
			..addons= addons ?? this.addons;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetOrderListOrderlistItemlist {
	String? foodid;
	int? qty;
	String? foodname;
	String? type;
	String? preparationtime;

	GetOrderListOrderlistItemlist();

	factory GetOrderListOrderlistItemlist.fromJson(Map<String, dynamic> json) => $GetOrderListOrderlistItemlistFromJson(json);

	Map<String, dynamic> toJson() => $GetOrderListOrderlistItemlistToJson(this);

	GetOrderListOrderlistItemlist copyWith({String? foodid, int? qty, String? foodname, String? type, String? preparationtime}) {
		return GetOrderListOrderlistItemlist()
			..foodid= foodid ?? this.foodid
			..qty= qty ?? this.qty
			..foodname= foodname ?? this.foodname
			..type= type ?? this.type
			..preparationtime= preparationtime ?? this.preparationtime;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetOrderListOrderlistAddons {
	String? foodid;
	String? title;

	GetOrderListOrderlistAddons();

	factory GetOrderListOrderlistAddons.fromJson(Map<String, dynamic> json) => $GetOrderListOrderlistAddonsFromJson(json);

	Map<String, dynamic> toJson() => $GetOrderListOrderlistAddonsToJson(this);

	GetOrderListOrderlistAddons copyWith({String? foodid, String? title}) {
		return GetOrderListOrderlistAddons()
			..foodid= foodid ?? this.foodid
			..title= title ?? this.title;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}