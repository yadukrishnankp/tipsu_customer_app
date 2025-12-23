import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/order_details_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class OrderDetailsEntity {
	String? response;
	String? message;
	List<OrderDetailsResataurantdetails>? resataurantdetails;
	List<OrderDetailsOrderdetails>? orderdetails;
	List<OrderDetailsFoodlist>? foodlist;
	@JSONField(name: "Addons")
	List<OrderDetailsAddons>? addons;

	OrderDetailsEntity();

	factory OrderDetailsEntity.fromJson(Map<String, dynamic> json) => $OrderDetailsEntityFromJson(json);

	Map<String, dynamic> toJson() => $OrderDetailsEntityToJson(this);

	OrderDetailsEntity copyWith({String? response, String? message, List<OrderDetailsResataurantdetails>? resataurantdetails, List<OrderDetailsOrderdetails>? orderdetails, List<OrderDetailsFoodlist>? foodlist, List<OrderDetailsAddons>? addons}) {
		return OrderDetailsEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..resataurantdetails= resataurantdetails ?? this.resataurantdetails
			..orderdetails= orderdetails ?? this.orderdetails
			..foodlist= foodlist ?? this.foodlist
			..addons= addons ?? this.addons;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class OrderDetailsResataurantdetails {
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? restaurantname;
	dynamic profileurl;
	String? city;
	String? district;
	String? districtname;

	OrderDetailsResataurantdetails();

	factory OrderDetailsResataurantdetails.fromJson(Map<String, dynamic> json) => $OrderDetailsResataurantdetailsFromJson(json);

	Map<String, dynamic> toJson() => $OrderDetailsResataurantdetailsToJson(this);

	OrderDetailsResataurantdetails copyWith({String? rloginId, String? rid, String? restaurantname, dynamic profileurl, String? city, String? district, String? districtname}) {
		return OrderDetailsResataurantdetails()
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..restaurantname= restaurantname ?? this.restaurantname
			..profileurl= profileurl ?? this.profileurl
			..city= city ?? this.city
			..district= district ?? this.district
			..districtname= districtname ?? this.districtname;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class OrderDetailsOrderdetails {
	int? id;
	String? name;
	@JSONField(name: "apartment_address")
	String? apartmentAddress;
	@JSONField(name: "street_address_1")
	String? streetAddress1;
	@JSONField(name: "street_address_2")
	String? streetAddress2;
	String? landmark;
	String? pincode;
	String? contactno;
	String? orderfor;
	String? addresstype;
	String? rid;
	String? rloginid;
	String? orderdate;
	String? ordertime;
	String? itemscount;
	double? total;
	double? amountaftercomm;
	String? packingcharge;
	double? gsttotal;
	double? gstper;
	double? amountaftergst;
	double? deliverycharge;
	double? grandtotal;
	String? paymenttype;
	dynamic transactionid;
	dynamic paidamount;
	String? status;
	String? referenceid;
	String? createddate;
	String? lat;
	String? long;

	OrderDetailsOrderdetails();

	factory OrderDetailsOrderdetails.fromJson(Map<String, dynamic> json) => $OrderDetailsOrderdetailsFromJson(json);

	Map<String, dynamic> toJson() => $OrderDetailsOrderdetailsToJson(this);

	OrderDetailsOrderdetails copyWith({int? id, String? name, String? apartmentAddress, String? streetAddress1, String? streetAddress2, String? landmark, String? pincode, String? contactno, String? orderfor, String? addresstype, String? rid, String? rloginid, String? orderdate, String? ordertime, String? itemscount, double? total, double? amountaftercomm, String? packingcharge, double? gsttotal, double? gstper, double? amountaftergst, double? deliverycharge, double? grandtotal, String? paymenttype, dynamic transactionid, dynamic paidamount, String? status, String? referenceid, String? createddate, String? lat, String? long}) {
		return OrderDetailsOrderdetails()
			..id= id ?? this.id
			..name= name ?? this.name
			..apartmentAddress= apartmentAddress ?? this.apartmentAddress
			..streetAddress1= streetAddress1 ?? this.streetAddress1
			..streetAddress2= streetAddress2 ?? this.streetAddress2
			..landmark= landmark ?? this.landmark
			..pincode= pincode ?? this.pincode
			..contactno= contactno ?? this.contactno
			..orderfor= orderfor ?? this.orderfor
			..addresstype= addresstype ?? this.addresstype
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..orderdate= orderdate ?? this.orderdate
			..ordertime= ordertime ?? this.ordertime
			..itemscount= itemscount ?? this.itemscount
			..total= total ?? this.total
			..amountaftercomm= amountaftercomm ?? this.amountaftercomm
			..packingcharge= packingcharge ?? this.packingcharge
			..gsttotal= gsttotal ?? this.gsttotal
			..gstper= gstper ?? this.gstper
			..amountaftergst= amountaftergst ?? this.amountaftergst
			..deliverycharge= deliverycharge ?? this.deliverycharge
			..grandtotal= grandtotal ?? this.grandtotal
			..paymenttype= paymenttype ?? this.paymenttype
			..transactionid= transactionid ?? this.transactionid
			..paidamount= paidamount ?? this.paidamount
			..status= status ?? this.status
			..referenceid= referenceid ?? this.referenceid
			..createddate= createddate ?? this.createddate
			..lat= lat ?? this.lat
			..long= long ?? this.long;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class OrderDetailsFoodlist {
	String? foodid;
	int? qty;
	String? foodname;
	String? type;
	String? preparationtime;
	double? price;

	OrderDetailsFoodlist();

	factory OrderDetailsFoodlist.fromJson(Map<String, dynamic> json) => $OrderDetailsFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $OrderDetailsFoodlistToJson(this);

	OrderDetailsFoodlist copyWith({String? foodid, int? qty, String? foodname, String? type, String? preparationtime, double? price}) {
		return OrderDetailsFoodlist()
			..foodid= foodid ?? this.foodid
			..qty= qty ?? this.qty
			..foodname= foodname ?? this.foodname
			..type= type ?? this.type
			..preparationtime= preparationtime ?? this.preparationtime
			..price= price ?? this.price;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class OrderDetailsAddons {
	String? foodid;
	String? title;

	OrderDetailsAddons();

	factory OrderDetailsAddons.fromJson(Map<String, dynamic> json) => $OrderDetailsAddonsFromJson(json);

	Map<String, dynamic> toJson() => $OrderDetailsAddonsToJson(this);

	OrderDetailsAddons copyWith({String? foodid, String? title}) {
		return OrderDetailsAddons()
			..foodid= foodid ?? this.foodid
			..title= title ?? this.title;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}