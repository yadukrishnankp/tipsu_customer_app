import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_address_list_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetAddressListEntity {
	String? response;
	String? message;
	List<GetAddressListAddresslist>? addresslist;

	GetAddressListEntity();

	factory GetAddressListEntity.fromJson(Map<String, dynamic> json) => $GetAddressListEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetAddressListEntityToJson(this);

	GetAddressListEntity copyWith({String? response, String? message, List<GetAddressListAddresslist>? addresslist}) {
		return GetAddressListEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..addresslist= addresslist ?? this.addresslist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetAddressListAddresslist {
	int? id;
	String? uid;
	String? uloginid;
	String? name;
	@JSONField(name: "apartment_address")
	String? apartmentAddress;
	@JSONField(name: "street_address_1")
	String? streetAddress1;
	String? landmark;
	String? long;
	String? lat;
	String? pincode;
	String? contactno;
	String? orderfor;
	String? addresstype;
	String? status;
	@JSONField(name: "default")
	String? xDefault;
	String? createddate;
	String? city;
	String? country;
	String? district;
	String? state;
	@JSONField(name: "street_address_2")
	String? streetAddress2;

	GetAddressListAddresslist();

	factory GetAddressListAddresslist.fromJson(Map<String, dynamic> json) => $GetAddressListAddresslistFromJson(json);

	Map<String, dynamic> toJson() => $GetAddressListAddresslistToJson(this);

	GetAddressListAddresslist copyWith({int? id, String? uid, String? uloginid, String? name, String? apartmentAddress, String? streetAddress1, String? landmark, String? long, String? lat, String? pincode, String? contactno, String? orderfor, String? addresstype, String? status, String? xDefault, String? createddate, String? city, String? country, String? district, String? state, String? streetAddress2}) {
		return GetAddressListAddresslist()
			..id= id ?? this.id
			..uid= uid ?? this.uid
			..uloginid= uloginid ?? this.uloginid
			..name= name ?? this.name
			..apartmentAddress= apartmentAddress ?? this.apartmentAddress
			..streetAddress1= streetAddress1 ?? this.streetAddress1
			..landmark= landmark ?? this.landmark
			..long= long ?? this.long
			..lat= lat ?? this.lat
			..pincode= pincode ?? this.pincode
			..contactno= contactno ?? this.contactno
			..orderfor= orderfor ?? this.orderfor
			..addresstype= addresstype ?? this.addresstype
			..status= status ?? this.status
			..xDefault= xDefault ?? this.xDefault
			..createddate= createddate ?? this.createddate
			..city= city ?? this.city
			..country= country ?? this.country
			..district= district ?? this.district
			..state= state ?? this.state
			..streetAddress2= streetAddress2 ?? this.streetAddress2;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}