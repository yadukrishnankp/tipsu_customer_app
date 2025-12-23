import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_cart_product_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetCartProductEntity {
	String? response;
	String? message;
	List<GetCartProductCartfoodlist>? cartfoodlist;
	List<GetCartProductCartquantitylist>? cartquantitylist;
	List<GetCartProductCartaddonslist>? cartaddonslist;

	GetCartProductEntity();

	factory GetCartProductEntity.fromJson(Map<String, dynamic> json) => $GetCartProductEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetCartProductEntityToJson(this);

	GetCartProductEntity copyWith({String? response, String? message, List<GetCartProductCartfoodlist>? cartfoodlist, List<GetCartProductCartquantitylist>? cartquantitylist, List<GetCartProductCartaddonslist>? cartaddonslist}) {
		return GetCartProductEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..cartfoodlist= cartfoodlist ?? this.cartfoodlist
			..cartquantitylist= cartquantitylist ?? this.cartquantitylist
			..cartaddonslist= cartaddonslist ?? this.cartaddonslist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartProductCartfoodlist {
	int? id;
	String? uloginid;
	String? uid;
	String? rid;
	String? rloginid;
	String? foodid;
	String? postid;
	String? qty;
	String? total;
	dynamic grandtotal;
	String? status;
	String? createddate;
	String? isaddons;
	String? isqty;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? foodname;
	String? category;
	dynamic title;
	String? packaging;
	String? gst;
	String? preparationtime;
	String? imageurl;
	String? price;
	String? type;
	String? description;
	dynamic orderstatus;
	String? categoryname;
	String? profilename;
	dynamic restaurantstatus;
	String? city;
	String? location;

	GetCartProductCartfoodlist();

	factory GetCartProductCartfoodlist.fromJson(Map<String, dynamic> json) => $GetCartProductCartfoodlistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartProductCartfoodlistToJson(this);

	GetCartProductCartfoodlist copyWith({int? id, String? uloginid, String? uid, String? rid, String? rloginid, String? foodid, String? postid, String? qty, String? total, dynamic grandtotal, String? status, String? createddate, String? isaddons, String? isqty, String? rloginId, String? foodname, String? category, dynamic title, String? packaging, String? gst, String? preparationtime, String? imageurl, String? price, String? type, String? description, dynamic orderstatus, String? categoryname, String? profilename, dynamic restaurantstatus, String? city, String? location}) {
		return GetCartProductCartfoodlist()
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
			..rloginId= rloginId ?? this.rloginId
			..foodname= foodname ?? this.foodname
			..category= category ?? this.category
			..title= title ?? this.title
			..packaging= packaging ?? this.packaging
			..gst= gst ?? this.gst
			..preparationtime= preparationtime ?? this.preparationtime
			..imageurl= imageurl ?? this.imageurl
			..price= price ?? this.price
			..type= type ?? this.type
			..description= description ?? this.description
			..orderstatus= orderstatus ?? this.orderstatus
			..categoryname= categoryname ?? this.categoryname
			..profilename= profilename ?? this.profilename
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city
			..location= location ?? this.location;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCartProductCartquantitylist {
	String? qtyid;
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

	GetCartProductCartquantitylist();

	factory GetCartProductCartquantitylist.fromJson(Map<String, dynamic> json) => $GetCartProductCartquantitylistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartProductCartquantitylistToJson(this);

	GetCartProductCartquantitylist copyWith({String? qtyid, int? id, String? rloginId, String? rid, String? foodid, String? name, String? type, String? additionalprice, String? finalprice, String? status, String? xDefault, String? createddate}) {
		return GetCartProductCartquantitylist()
			..qtyid= qtyid ?? this.qtyid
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
class GetCartProductCartaddonslist {
	String? addonsid;
	String? title;
	String? type;
	String? price;
	String? gst;

	GetCartProductCartaddonslist();

	factory GetCartProductCartaddonslist.fromJson(Map<String, dynamic> json) => $GetCartProductCartaddonslistFromJson(json);

	Map<String, dynamic> toJson() => $GetCartProductCartaddonslistToJson(this);

	GetCartProductCartaddonslist copyWith({String? addonsid, String? title, String? type, String? price, String? gst}) {
		return GetCartProductCartaddonslist()
			..addonsid= addonsid ?? this.addonsid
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