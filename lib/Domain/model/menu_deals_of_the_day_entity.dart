import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/menu_deals_of_the_day_entity.g.dart';
import 'dart:convert';
export 'package:tipsu_user_app/generated/json/menu_deals_of_the_day_entity.g.dart';

@JsonSerializable()
class MenuDealsOfTheDayEntity {
	String? response = '';
	List<MenuDealsOfTheDayDealslidt>? dealslidt = [];

	MenuDealsOfTheDayEntity();

	factory MenuDealsOfTheDayEntity.fromJson(Map<String, dynamic> json) => $MenuDealsOfTheDayEntityFromJson(json);

	Map<String, dynamic> toJson() => $MenuDealsOfTheDayEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class MenuDealsOfTheDayDealslidt {
	int? id = 0;
	String? rid = '';
	String? offerid = '';
	String? offertype = '';
	String? rloginid = '';
	String? foodid = '';
	String? date = '';
	String? time = '';
	String? expdate = '';
	String? exptime = '';
	String? status = '';
	String? createddate = '';
	String? foodname = '';
	String? catgoryid = '';
	String? type = '';
	String? price = '';
	String? imageurl = '';
	String? profilename = '';
	String? flatamount = '';
	int? flatid = 0;
	String? flatquantity = '';
	dynamic buyquantity;
	dynamic buyid;
	int? discountid = 0;
	String? discountpercentage = '';
	String? minordervalue = '';

	MenuDealsOfTheDayDealslidt();

	factory MenuDealsOfTheDayDealslidt.fromJson(Map<String, dynamic> json) => $MenuDealsOfTheDayDealslidtFromJson(json);

	Map<String, dynamic> toJson() => $MenuDealsOfTheDayDealslidtToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}