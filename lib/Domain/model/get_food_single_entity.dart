import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_food_single_entity.g.dart';
import 'dart:convert';
export 'package:tipsu_user_app/generated/json/get_food_single_entity.g.dart';

@JsonSerializable()
class GetFoodSingleEntity {
	String? response = '';
	List<GetFoodSingleFoodlist>? foodlist = [];
	List<GetFoodSingleDeals>? deals = [];
	String? isdeals = '';

	GetFoodSingleEntity();

	factory GetFoodSingleEntity.fromJson(Map<String, dynamic> json) => $GetFoodSingleEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetFoodSingleEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFoodSingleFoodlist {
	String? id = '';
	@JSONField(name: "rlogin_id")
	String? rloginId = '';
	String? rid = '';
	String? foodname = '';
	String? category = '';
	String? title = '';
	String? packaging = '';
	String? gst = '';
	String? total = '';
	String? preparationtime = '';
	String? imageurl = '';
	String? price = '';
	String? type = '';
	String? description = '';
	String? status = '';
	String? orderstatus = '';
	String? createddate = '';
	dynamic cutprice;
	String? categoryname = '';

	GetFoodSingleFoodlist();

	factory GetFoodSingleFoodlist.fromJson(Map<String, dynamic> json) => $GetFoodSingleFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $GetFoodSingleFoodlistToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFoodSingleDeals {
	String? offerid = '';
	String? offertype = '';
	String? flatamount = '';
	int? flatid = 0;
	String? flatquantity = '';
	dynamic buyid;
	dynamic buyquantity;
	dynamic discountid;
	dynamic discountpercentage;
	dynamic minordervalue;

	GetFoodSingleDeals();

	factory GetFoodSingleDeals.fromJson(Map<String, dynamic> json) => $GetFoodSingleDealsFromJson(json);

	Map<String, dynamic> toJson() => $GetFoodSingleDealsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}