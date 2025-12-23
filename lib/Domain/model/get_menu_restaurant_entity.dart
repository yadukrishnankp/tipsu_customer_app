import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_menu_restaurant_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetMenuRestaurantEntity {
	String? response;
	String? message;
	List<GetMenuRestaurantRestaurantlist>? restaurantlist;
	List<GetMenuRestaurantDealslist>? dealslist;
	List<GetMenuRestaurantCategorylist>? categorylist;
	List<GetMenuRestaurantFoodlist>? foodlist;

	GetMenuRestaurantEntity();

	factory GetMenuRestaurantEntity.fromJson(Map<String, dynamic> json) => $GetMenuRestaurantEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetMenuRestaurantEntityToJson(this);

	GetMenuRestaurantEntity copyWith({String? response, String? message, List<GetMenuRestaurantRestaurantlist>? restaurantlist, List<GetMenuRestaurantDealslist>? dealslist, List<GetMenuRestaurantCategorylist>? categorylist, List<GetMenuRestaurantFoodlist>? foodlist}) {
		return GetMenuRestaurantEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..restaurantlist= restaurantlist ?? this.restaurantlist
			..dealslist= dealslist ?? this.dealslist
			..categorylist= categorylist ?? this.categorylist
			..foodlist= foodlist ?? this.foodlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetMenuRestaurantRestaurantlist {
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? profilename;
	String? profileurl;
	dynamic restaurantstatus;
	String? city;
	String? location;
	String? type;
	String? status;

	GetMenuRestaurantRestaurantlist();

	factory GetMenuRestaurantRestaurantlist.fromJson(Map<String, dynamic> json) => $GetMenuRestaurantRestaurantlistFromJson(json);

	Map<String, dynamic> toJson() => $GetMenuRestaurantRestaurantlistToJson(this);

	GetMenuRestaurantRestaurantlist copyWith({String? rloginId, String? rid, String? profilename, String? profileurl, dynamic restaurantstatus, String? city, String? location, String? type, String? status}) {
		return GetMenuRestaurantRestaurantlist()
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..profilename= profilename ?? this.profilename
			..profileurl= profileurl ?? this.profileurl
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city
			..location= location ?? this.location
			..type= type ?? this.type
			..status= status ?? this.status;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetMenuRestaurantDealslist {
	int? id;
	String? rid;
	String? rloginid;
	int? foodid;
	String? date;
	String? time;
	String? expdate;
	String? exptime;
	String? status;
	String? createddate;
	String? foodname;
	String? catgoryid;
	String? type;
	String? price;
	String? imageurl;

	GetMenuRestaurantDealslist();

	factory GetMenuRestaurantDealslist.fromJson(Map<String, dynamic> json) => $GetMenuRestaurantDealslistFromJson(json);

	Map<String, dynamic> toJson() => $GetMenuRestaurantDealslistToJson(this);

	GetMenuRestaurantDealslist copyWith({int? id, String? rid, String? rloginid, int? foodid, String? date, String? time, String? expdate, String? exptime, String? status, String? createddate, String? foodname, String? catgoryid, String? type, String? price, String? imageurl}) {
		return GetMenuRestaurantDealslist()
			..id= id ?? this.id
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..foodid= foodid ?? this.foodid
			..date= date ?? this.date
			..time= time ?? this.time
			..expdate= expdate ?? this.expdate
			..exptime= exptime ?? this.exptime
			..status= status ?? this.status
			..createddate= createddate ?? this.createddate
			..foodname= foodname ?? this.foodname
			..catgoryid= catgoryid ?? this.catgoryid
			..type= type ?? this.type
			..price= price ?? this.price
			..imageurl= imageurl ?? this.imageurl;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetMenuRestaurantCategorylist {
	String? category;
	String? categoryname;
	String? iconurl;
	String? status;

	GetMenuRestaurantCategorylist();

	factory GetMenuRestaurantCategorylist.fromJson(Map<String, dynamic> json) => $GetMenuRestaurantCategorylistFromJson(json);

	Map<String, dynamic> toJson() => $GetMenuRestaurantCategorylistToJson(this);

	GetMenuRestaurantCategorylist copyWith({String? category, String? categoryname, String? iconurl, String? status}) {
		return GetMenuRestaurantCategorylist()
			..category= category ?? this.category
			..categoryname= categoryname ?? this.categoryname
			..iconurl= iconurl ?? this.iconurl
			..status= status ?? this.status;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetMenuRestaurantFoodlist {
	int? id;
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? foodname;
	String? category;
	String? title;
	String? packaging;
	String? gst;
	String? total;
	String? preparationtime;
	String? imageurl;
	String? price;
	String? type;
	String? description;
	String? status;
	String? orderstatus;
	String? createddate;
	String? categoryname;
	String? iconurl;
	String? cutprice;

	GetMenuRestaurantFoodlist();

	factory GetMenuRestaurantFoodlist.fromJson(Map<String, dynamic> json) => $GetMenuRestaurantFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $GetMenuRestaurantFoodlistToJson(this);

	GetMenuRestaurantFoodlist copyWith({int? id, String? rloginId, String? rid, String? foodname, String? category, String? title, String? packaging, String? gst, String? total, String? preparationtime, String? imageurl, String? price, String? type, String? description, String? status, String? orderstatus, String? createddate, String? categoryname, String? iconurl,String ? cutprice}) {
		return GetMenuRestaurantFoodlist()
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
			..iconurl= iconurl ?? this.iconurl
		..cutprice=cutprice ?? this.cutprice;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}