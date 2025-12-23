import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_cart_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetCartEntity {
	String? response;
	List<GetCartCartlist>? cartlist;
	List<GetCartRestaurantdetails>? restaurantdetails;
	List<GetCartDeliverylist>? deliverylist;
	String? code;
	String? message;
	String? details;

	GetCartEntity();

	factory GetCartEntity.fromJson(Map<String, dynamic> json) => $GetCartEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetCartEntityToJson(this);

	GetCartEntity copyWith({String? response, List<GetCartCartlist>? cartlist, List<GetCartRestaurantdetails>? restaurantdetails, List<GetCartDeliverylist>? deliverylist, String? code, String? message, String? details}) {
		return GetCartEntity()
			..response= response ?? this.response
			..cartlist= cartlist ?? this.cartlist
			..restaurantdetails= restaurantdetails ?? this.restaurantdetails
			..deliverylist= deliverylist ?? this.deliverylist
			..code= code ?? this.code
			..message= message ?? this.message
			..details= details ?? this.details;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartCartlist {
	int? id;
	String? uloginid;
	String? uid;
	String? rid;
	String? rloginid;
	int? foodid;
	String? postid;
	String? qty;
	String? total;
	dynamic grandtotal;
	String? status;
	String? createddate;
	String? isaddons;
	String? isqty;
	String? foodname;
	String? category;
	String? gst;
	String? packaging;
	String? preparationtime;
	String? imageurl;
	String? price;
	String? type;
	String? categoryname;
	String? qtyid;
	String? qtyname;
	String? qtytype;
	String? qtyadditionalprice;
	String? addons;
	double? addonstotal;
	String ? offerid;
	String? offertype;
	String? flatamount;
	String? flatid;
	String? flatquantity;
	String? buyid;
	String? buyquantity;
	String? discountid;
	String? discountpercentage;
	String? minordervalue;


	GetCartCartlist();

	factory GetCartCartlist.fromJson(Map<String, dynamic> json) => $GetCartCartlistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartCartlistToJson(this);

	GetCartCartlist copyWith({int? id, String? uloginid, String? uid, String? rid, String? rloginid, int? foodid, String? postid, String? qty, String? total, dynamic grandtotal, String? status, String? createddate, String? isaddons, String? isqty, String? foodname, String? category, String? gst, String? packaging, String? preparationtime, String? imageurl, String? price, String? type, String? categoryname, String? qtyid, String? qtyname, String? qtytype, String? qtyadditionalprice, String? addons, double? addonstotal}) {
		return GetCartCartlist()
			..id= id ?? this.id
			..uloginid= uloginid ?? this.uloginid
			..uid= uid ?? this.uid
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..foodid= foodid ?? this.foodid
			..postid= postid ?? this.postid
			..qty= qty ?? this.qty
			..total= total ?? this.total
			..grandtotal= grandtotal ?? this.grandtotal
			..status= status ?? this.status
			..createddate= createddate ?? this.createddate
			..isaddons= isaddons ?? this.isaddons
			..isqty= isqty ?? this.isqty
			..foodname= foodname ?? this.foodname
			..category= category ?? this.category
			..gst= gst ?? this.gst
			..packaging= packaging ?? this.packaging
			..preparationtime= preparationtime ?? this.preparationtime
			..imageurl= imageurl ?? this.imageurl
			..price= price ?? this.price
			..type= type ?? this.type
			..categoryname= categoryname ?? this.categoryname
			..qtyid= qtyid ?? this.qtyid
			..qtyname= qtyname ?? this.qtyname
			..qtytype= qtytype ?? this.qtytype
			..qtyadditionalprice= qtyadditionalprice ?? this.qtyadditionalprice
			..addons= addons ?? this.addons
			..addonstotal= addonstotal ?? this.addonstotal
				..offerid=offerid ?? this.offerid
				..offertype=offertype ?? this.offertype
				..flatid=flatid ?? this.flatid
				..flatamount=flatamount ?? this.flatamount
				..flatquantity=flatquantity ?? this.flatquantity
				..discountid=discountid  ?? this.discountid
				..discountpercentage=discountpercentage ?? this.discountpercentage
				..buyid=buyquantity ?? this.buyid
				..buyquantity=buyquantity ?? this.buyquantity
				..minordervalue=minordervalue=minordervalue ?? this.minordervalue;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartRestaurantdetails {
	String? rloginid;
	String? rid;
	String? profileurl;
	String? profilename;
	String? city;

	GetCartRestaurantdetails();

	factory GetCartRestaurantdetails.fromJson(Map<String, dynamic> json) => $GetCartRestaurantdetailsFromJson(json);

	Map<String, dynamic> toJson() => $GetCartRestaurantdetailsToJson(this);

	GetCartRestaurantdetails copyWith({String? rloginid, String? rid, String? profileurl, String? profilename, String? city}) {
		return GetCartRestaurantdetails()
			..rloginid= rloginid ?? this.rloginid
			..rid= rid ?? this.rid
			..profileurl= profileurl ?? this.profileurl
			..profilename= profilename ?? this.profilename
			..city= city ?? this.city;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartDeliverylist {
	@JSONField(name: "estimated_price")
	int? estimatedPrice;
	double? distance;
	@JSONField(name: "delivery_charge")
	int? deliveryCharge;
	@JSONField(name: "base_delivery_charge")
	int? baseDeliveryCharge;
	int? pickup;
	int? dropoff;
	@JSONField(name: "delivery_charge_breakup")
	GetCartDeliverylistDeliveryChargeBreakup? deliveryChargeBreakup;
	String? pickupreferenceid;
	String? dropreferenceid;

	GetCartDeliverylist();

	factory GetCartDeliverylist.fromJson(Map<String, dynamic> json) => $GetCartDeliverylistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartDeliverylistToJson(this);

	GetCartDeliverylist copyWith({int? estimatedPrice, double? distance, int? deliveryCharge, int? baseDeliveryCharge, int? pickup, int? dropoff, GetCartDeliverylistDeliveryChargeBreakup? deliveryChargeBreakup, String? pickupreferenceid, String? dropreferenceid}) {
		return GetCartDeliverylist()
			..estimatedPrice= estimatedPrice ?? this.estimatedPrice
			..distance= distance ?? this.distance
			..deliveryCharge= deliveryCharge ?? this.deliveryCharge
			..baseDeliveryCharge= baseDeliveryCharge ?? this.baseDeliveryCharge
			..pickup= pickup ?? this.pickup
			..dropoff= dropoff ?? this.dropoff
			..deliveryChargeBreakup= deliveryChargeBreakup ?? this.deliveryChargeBreakup
			..pickupreferenceid= pickupreferenceid ?? this.pickupreferenceid
			..dropreferenceid= dropreferenceid ?? this.dropreferenceid;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartDeliverylistDeliveryChargeBreakup {
	@JSONField(name: "base_delivery_charge")
	int? baseDeliveryCharge;
	@JSONField(name: "total_gst_amount")
	int? totalGstAmount;
	@JSONField(name: "gst_breakup")
	GetCartDeliverylistDeliveryChargeBreakupGstBreakup? gstBreakup;
	int? surge;
	@JSONField(name: "surge_multiplier")
	double? surgeMultiplier;
	@JSONField(name: "multi_drop_price")
	int? multiDropPrice;
	@JSONField(name: "multi_drop_price_per_drop")
	int? multiDropPricePerDrop;
	@JSONField(name: "rain_surcharge_price")
	int? rainSurchargePrice;

	GetCartDeliverylistDeliveryChargeBreakup();

	factory GetCartDeliverylistDeliveryChargeBreakup.fromJson(Map<String, dynamic> json) => $GetCartDeliverylistDeliveryChargeBreakupFromJson(json);

	Map<String, dynamic> toJson() => $GetCartDeliverylistDeliveryChargeBreakupToJson(this);

	GetCartDeliverylistDeliveryChargeBreakup copyWith({int? baseDeliveryCharge, int? totalGstAmount, GetCartDeliverylistDeliveryChargeBreakupGstBreakup? gstBreakup, int? surge, double? surgeMultiplier, int? multiDropPrice, int? multiDropPricePerDrop, int? rainSurchargePrice}) {
		return GetCartDeliverylistDeliveryChargeBreakup()
			..baseDeliveryCharge= baseDeliveryCharge ?? this.baseDeliveryCharge
			..totalGstAmount= totalGstAmount ?? this.totalGstAmount
			..gstBreakup= gstBreakup ?? this.gstBreakup
			..surge= surge ?? this.surge
			..surgeMultiplier= surgeMultiplier ?? this.surgeMultiplier
			..multiDropPrice= multiDropPrice ?? this.multiDropPrice
			..multiDropPricePerDrop= multiDropPricePerDrop ?? this.multiDropPricePerDrop
			..rainSurchargePrice= rainSurchargePrice ?? this.rainSurchargePrice;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartDeliverylistDeliveryChargeBreakupGstBreakup {
	double? cgst;
	double? sgst;
	int? igst;
	@JSONField(name: "round_off")
	double? roundOff;
	@JSONField(name: "cgst_percentage")
	int? cgstPercentage;
	@JSONField(name: "sgst_percentage")
	int? sgstPercentage;
	@JSONField(name: "igst_percentage")
	int? igstPercentage;

	GetCartDeliverylistDeliveryChargeBreakupGstBreakup();

	factory GetCartDeliverylistDeliveryChargeBreakupGstBreakup.fromJson(Map<String, dynamic> json) => $GetCartDeliverylistDeliveryChargeBreakupGstBreakupFromJson(json);

	Map<String, dynamic> toJson() => $GetCartDeliverylistDeliveryChargeBreakupGstBreakupToJson(this);

	GetCartDeliverylistDeliveryChargeBreakupGstBreakup copyWith({double? cgst, double? sgst, int? igst, double? roundOff, int? cgstPercentage, int? sgstPercentage, int? igstPercentage}) {
		return GetCartDeliverylistDeliveryChargeBreakupGstBreakup()
			..cgst= cgst ?? this.cgst
			..sgst= sgst ?? this.sgst
			..igst= igst ?? this.igst
			..roundOff= roundOff ?? this.roundOff
			..cgstPercentage= cgstPercentage ?? this.cgstPercentage
			..sgstPercentage= sgstPercentage ?? this.sgstPercentage
			..igstPercentage= igstPercentage ?? this.igstPercentage;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}