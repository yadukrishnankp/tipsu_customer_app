import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_restaurant_address_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetRestaurantAddressEntity {
	String? response;
	String? message;
	List<GetRestaurantAddressAddressdetails>? addressdetails;

	GetRestaurantAddressEntity();

	factory GetRestaurantAddressEntity.fromJson(Map<String, dynamic> json) => $GetRestaurantAddressEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantAddressEntityToJson(this);

	GetRestaurantAddressEntity copyWith({String? response, String? message, List<GetRestaurantAddressAddressdetails>? addressdetails}) {
		return GetRestaurantAddressEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..addressdetails= addressdetails ?? this.addressdetails;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetRestaurantAddressAddressdetails {
	String? location;
	String? buildingno;
	String? city;
	String? district;
	String? state;
	String? pincode;

	GetRestaurantAddressAddressdetails();

	factory GetRestaurantAddressAddressdetails.fromJson(Map<String, dynamic> json) => $GetRestaurantAddressAddressdetailsFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantAddressAddressdetailsToJson(this);

	GetRestaurantAddressAddressdetails copyWith({String? location, String? buildingno, String? city, String? district, String? state, String? pincode}) {
		return GetRestaurantAddressAddressdetails()
			..location= location ?? this.location
			..buildingno= buildingno ?? this.buildingno
			..city= city ?? this.city
			..district= district ?? this.district
			..state= state ?? this.state
			..pincode= pincode ?? this.pincode;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}