import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_foo_by_category_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetFooByCategoryEntity {
	String? response;
	String? message;
	List<GetFooByCategoryFoodlist>? foodlist;

	GetFooByCategoryEntity();

	factory GetFooByCategoryEntity.fromJson(Map<String, dynamic> json) => $GetFooByCategoryEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetFooByCategoryEntityToJson(this);

	GetFooByCategoryEntity copyWith({String? response, String? message, List<GetFooByCategoryFoodlist>? foodlist}) {
		return GetFooByCategoryEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..foodlist= foodlist ?? this.foodlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFooByCategoryFoodlist {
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
	String? profilename;
	dynamic restaurantstatus;
	String? city;
	String? location;
	String? cutprice;

	GetFooByCategoryFoodlist();

	factory GetFooByCategoryFoodlist.fromJson(Map<String, dynamic> json) => $GetFooByCategoryFoodlistFromJson(json);

	Map<String, dynamic> toJson() => $GetFooByCategoryFoodlistToJson(this);

	GetFooByCategoryFoodlist copyWith({int? id, String? rloginId, String? rid, String? foodname, String? category, String? title, String? packaging, String? gst, String? total, String? preparationtime, String? imageurl, String? price, String? type, String? description, String? status, String? orderstatus, String? createddate, String? profilename, dynamic restaurantstatus, String? city, String? location,String? cutprice}) {
		return GetFooByCategoryFoodlist()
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
			..profilename= profilename ?? this.profilename
			..restaurantstatus= restaurantstatus ?? this.restaurantstatus
			..city= city ?? this.city
		  ..cutprice=cutprice ?? this.cutprice
			..location= location ?? this.location;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}