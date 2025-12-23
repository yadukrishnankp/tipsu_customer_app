import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_restaurant_address_entity.dart';

GetRestaurantAddressEntity $GetRestaurantAddressEntityFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantAddressEntity getRestaurantAddressEntity = GetRestaurantAddressEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getRestaurantAddressEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getRestaurantAddressEntity.message = message;
  }
  final List<
      GetRestaurantAddressAddressdetails>? addressdetails = (json['addressdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetRestaurantAddressAddressdetails>(
          e) as GetRestaurantAddressAddressdetails).toList();
  if (addressdetails != null) {
    getRestaurantAddressEntity.addressdetails = addressdetails;
  }
  return getRestaurantAddressEntity;
}

Map<String, dynamic> $GetRestaurantAddressEntityToJson(
    GetRestaurantAddressEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['addressdetails'] =
      entity.addressdetails?.map((v) => v.toJson()).toList();
  return data;
}

extension GetRestaurantAddressEntityExtension on GetRestaurantAddressEntity {
  GetRestaurantAddressEntity copyWith({
    String? response,
    String? message,
    List<GetRestaurantAddressAddressdetails>? addressdetails,
  }) {
    return GetRestaurantAddressEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..addressdetails = addressdetails ?? this.addressdetails;
  }
}

GetRestaurantAddressAddressdetails $GetRestaurantAddressAddressdetailsFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantAddressAddressdetails getRestaurantAddressAddressdetails = GetRestaurantAddressAddressdetails();
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    getRestaurantAddressAddressdetails.location = location;
  }
  final String? buildingno = jsonConvert.convert<String>(json['buildingno']);
  if (buildingno != null) {
    getRestaurantAddressAddressdetails.buildingno = buildingno;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getRestaurantAddressAddressdetails.city = city;
  }
  final String? district = jsonConvert.convert<String>(json['district']);
  if (district != null) {
    getRestaurantAddressAddressdetails.district = district;
  }
  final String? state = jsonConvert.convert<String>(json['state']);
  if (state != null) {
    getRestaurantAddressAddressdetails.state = state;
  }
  final String? pincode = jsonConvert.convert<String>(json['pincode']);
  if (pincode != null) {
    getRestaurantAddressAddressdetails.pincode = pincode;
  }
  return getRestaurantAddressAddressdetails;
}

Map<String, dynamic> $GetRestaurantAddressAddressdetailsToJson(
    GetRestaurantAddressAddressdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['location'] = entity.location;
  data['buildingno'] = entity.buildingno;
  data['city'] = entity.city;
  data['district'] = entity.district;
  data['state'] = entity.state;
  data['pincode'] = entity.pincode;
  return data;
}

extension GetRestaurantAddressAddressdetailsExtension on GetRestaurantAddressAddressdetails {
  GetRestaurantAddressAddressdetails copyWith({
    String? location,
    String? buildingno,
    String? city,
    String? district,
    String? state,
    String? pincode,
  }) {
    return GetRestaurantAddressAddressdetails()
      ..location = location ?? this.location
      ..buildingno = buildingno ?? this.buildingno
      ..city = city ?? this.city
      ..district = district ?? this.district
      ..state = state ?? this.state
      ..pincode = pincode ?? this.pincode;
  }
}