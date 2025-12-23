
import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_cart_single_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetCartSingleEntity {
	String? response;
	String? message;
	List<GetCartSingleFoodlist>? foodlist;
	List<GetCartSingleQuantitylist>? quantitylist;
	List<GetCartSingleAddonslist>? addonslist;
	bool? cartexist;
	List<GetCartSingleCartlist>? cartlist;

	GetCartSingleEntity();

	factory GetCartSingleEntity.fromJson(Map<String, dynamic> json) => $GetCartSingleEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetCartSingleEntityToJson(this);

	GetCartSingleEntity copyWith({String? response, String? message, List<GetCartSingleFoodlist>? foodlist, List<GetCartSingleQuantitylist>? quantitylist, List<GetCartSingleAddonslist>? addonslist, bool? cartexist, List<GetCartSingleCartlist>? cartlist}) {
		return GetCartSingleEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..foodlist= foodlist ?? this.foodlist
			..quantitylist= quantitylist ?? this.quantitylist
			..addonslist= addonslist ?? this.addonslist
			..cartexist= cartexist ?? this.cartexist
			..cartlist= cartlist ?? this.cartlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartSingleFoodlist {
	int? id;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? foodname;
	String? category;
	dynamic title;
	String? packaging;
	String? gst;
	String? total;
	String? preparationtime;
	String? imageurl;
	String? price;
	String? type;
	String? description;
	String? status;
	dynamic orderstatus;
	String? createddate;
	String? categoryname;
	String? profilename;
	dynamic restaurantstatus;
	String? city;
	String? location;
	String? offerid;
	String? offertype;
	String? flatamount;
	String? flatid;
	String? flatquantity;
	String? buyid;
	String? buyquantity;
	String? discountid;
	String? discountpercentage;
	String? minordervalue;

	GetCartSingleFoodlist();

	factory GetCartSingleFoodlist.fromJson(Map<String, dynamic> json) => $GetCartSingleFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartSingleFoodlistToJson(this);

	GetCartSingleFoodlist copyWith({int? id, String? rloginId, String? rid, String? foodname, String? category, dynamic title, String? packaging, String? gst, String? total, String? preparationtime, String? imageurl, String? price, String? type, String? description, String? status, dynamic orderstatus, String? createddate, String? categoryname, String? profilename, dynamic restaurantstatus, String? city, String? location,
		String? offerid,
		String? offertype,
		String? flatamount,
		String? flatid,
		String? flatquantity,
		String? buyid,
		String? buyquantity,
		String? discountid,
		String? discountpercentage,
		String? minordervalue

	}) {
		return GetCartSingleFoodlist()
			..id= id ?? this.id
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..foodname= foodname ?? this.foodname
			..category= category ?? this.category
			..title= title ?? this.title
			..packaging= packaging ?? this.packaging
			..gst= gst ?? this.gst
			..total= total ?? this.total
			..preparationtime= preparationtime ?? this.preparationtime
			..imageurl= imageurl ?? this.imageurl
			..price= price ?? this.price
			..type= type ?? this.type
			..description= description ?? this.description
			..status= status ?? this.status
			..orderstatus= orderstatus ?? this.orderstatus
			..createddate= createddate ?? this.createddate
			..categoryname= categoryname ?? this.categoryname
			..profilename= profilename ?? this.profilename
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city
			..location= location ?? this.location
				..offerid=offerid ?? this.offerid
				..offertype=offertype ?? this.offertype
				..flatamount=flatamount ?? this.flatamount
				..flatid=flatid ?? this.flatid
				..flatquantity=flatquantity ?? this.flatquantity
				..buyid=this.buyid ?? this.buyid
				..buyquantity=buyquantity  ?? this.buyquantity
				..discountid=discountid ??  this.discountid
				..discountpercentage=discountpercentage ?? this.discountpercentage
				..minordervalue=minordervalue ?? this.minordervalue;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartSingleQuantitylist {
	int? id;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? foodid;
	String? name;
	String? type;
	String? additionalprice;
	String? finalprice;
	String? status;
	@JSONField(name: "default")
	String? xDefault;
	String? createddate;

	GetCartSingleQuantitylist();

	factory GetCartSingleQuantitylist.fromJson(Map<String, dynamic> json) => $GetCartSingleQuantitylistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartSingleQuantitylistToJson(this);

	GetCartSingleQuantitylist copyWith({int? id, String? rloginId, String? rid, String? foodid, String? name, String? type, String? additionalprice, String? finalprice, String? status, String? xDefault, String? createddate}) {
		return GetCartSingleQuantitylist()
			..id= id ?? this.id
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..foodid= foodid ?? this.foodid
			..name= name ?? this.name
			..type= type ?? this.type
			..additionalprice= additionalprice ?? this.additionalprice
			..finalprice= finalprice ?? this.finalprice
			..status= status ?? this.status
			..xDefault= xDefault ?? this.xDefault
			..createddate= createddate ?? this.createddate;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartSingleAddonslist {
	int? id;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? foodid;
	String? addonsid;
	String? status;
	String? createddate;
	String? title;
	String? type;
	String? price;
	String? gst;

	GetCartSingleAddonslist();

	factory GetCartSingleAddonslist.fromJson(Map<String, dynamic> json) => $GetCartSingleAddonslistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartSingleAddonslistToJson(this);

	GetCartSingleAddonslist copyWith({int? id, String? rloginId, String? rid, String? foodid, String? addonsid, String? status, String? createddate, String? title, String? type, String? price, String? gst}) {
		return GetCartSingleAddonslist()
			..id= id ?? this.id
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..foodid= foodid ?? this.foodid
			..addonsid= addonsid ?? this.addonsid
			..status= status ?? this.status
			..createddate= createddate ?? this.createddate
			..title= title ?? this.title
			..type= type ?? this.type
			..price= price ?? this.price
			..gst= gst ?? this.gst;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartSingleCartlist {
	int? id;
	String? qty;
	String? isaddons;
	String? isqty;

	GetCartSingleCartlist();

	factory GetCartSingleCartlist.fromJson(Map<String, dynamic> json) => $GetCartSingleCartlistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartSingleCartlistToJson(this);

	GetCartSingleCartlist copyWith({int? id, String? qty, String? isaddons, String? isqty}) {
		return GetCartSingleCartlist()
			..id= id ?? this.id
			..qty= qty ?? this.qty
			..isaddons= isaddons ?? this.isaddons
			..isqty= isqty ?? this.isqty;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}