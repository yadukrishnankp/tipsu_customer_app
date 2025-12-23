import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_address_list_entity.dart';

GetAddressListEntity $GetAddressListEntityFromJson(Map<String, dynamic> json) {
  final GetAddressListEntity getAddressListEntity = GetAddressListEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getAddressListEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getAddressListEntity.message = message;
  }
  final List<
      GetAddressListAddresslist>? addresslist = (json['addresslist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetAddressListAddresslist>(
          e) as GetAddressListAddresslist).toList();
  if (addresslist != null) {
    getAddressListEntity.addresslist = addresslist;
  }
  return getAddressListEntity;
}

Map<String, dynamic> $GetAddressListEntityToJson(GetAddressListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['addresslist'] = entity.addresslist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetAddressListEntityExtension on GetAddressListEntity {
  GetAddressListEntity copyWith({
    String? response,
    String? message,
    List<GetAddressListAddresslist>? addresslist,
  }) {
    return GetAddressListEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..addresslist = addresslist ?? this.addresslist;
  }
}

GetAddressListAddresslist $GetAddressListAddresslistFromJson(
    Map<String, dynamic> json) {
  final GetAddressListAddresslist getAddressListAddresslist = GetAddressListAddresslist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getAddressListAddresslist.id = id;
  }
  final String? uid = jsonConvert.convert<String>(json['uid']);
  if (uid != null) {
    getAddressListAddresslist.uid = uid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getAddressListAddresslist.uloginid = uloginid;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    getAddressListAddresslist.name = name;
  }
  final String? apartmentAddress = jsonConvert.convert<String>(
      json['apartment_address']);
  if (apartmentAddress != null) {
    getAddressListAddresslist.apartmentAddress = apartmentAddress;
  }
  final String? streetAddress1 = jsonConvert.convert<String>(
      json['street_address_1']);
  if (streetAddress1 != null) {
    getAddressListAddresslist.streetAddress1 = streetAddress1;
  }
  final String? landmark = jsonConvert.convert<String>(json['landmark']);
  if (landmark != null) {
    getAddressListAddresslist.landmark = landmark;
  }
  final String? long = jsonConvert.convert<String>(json['long']);
  if (long != null) {
    getAddressListAddresslist.long = long;
  }
  final String? lat = jsonConvert.convert<String>(json['lat']);
  if (lat != null) {
    getAddressListAddresslist.lat = lat;
  }
  final String? pincode = jsonConvert.convert<String>(json['pincode']);
  if (pincode != null) {
    getAddressListAddresslist.pincode = pincode;
  }
  final String? contactno = jsonConvert.convert<String>(json['contactno']);
  if (contactno != null) {
    getAddressListAddresslist.contactno = contactno;
  }
  final String? orderfor = jsonConvert.convert<String>(json['orderfor']);
  if (orderfor != null) {
    getAddressListAddresslist.orderfor = orderfor;
  }
  final String? addresstype = jsonConvert.convert<String>(json['addresstype']);
  if (addresstype != null) {
    getAddressListAddresslist.addresstype = addresstype;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getAddressListAddresslist.status = status;
  }
  final String? xDefault = jsonConvert.convert<String>(json['default']);
  if (xDefault != null) {
    getAddressListAddresslist.xDefault = xDefault;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getAddressListAddresslist.createddate = createddate;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getAddressListAddresslist.city = city;
  }
  final String? country = jsonConvert.convert<String>(json['country']);
  if (country != null) {
    getAddressListAddresslist.country = country;
  }
  final String? district = jsonConvert.convert<String>(json['district']);
  if (district != null) {
    getAddressListAddresslist.district = district;
  }
  final String? state = jsonConvert.convert<String>(json['state']);
  if (state != null) {
    getAddressListAddresslist.state = state;
  }
  final String? streetAddress2 = jsonConvert.convert<String>(
      json['street_address_2']);
  if (streetAddress2 != null) {
    getAddressListAddresslist.streetAddress2 = streetAddress2;
  }
  return getAddressListAddresslist;
}

Map<String, dynamic> $GetAddressListAddresslistToJson(
    GetAddressListAddresslist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['uid'] = entity.uid;
  data['uloginid'] = entity.uloginid;
  data['name'] = entity.name;
  data['apartment_address'] = entity.apartmentAddress;
  data['street_address_1'] = entity.streetAddress1;
  data['landmark'] = entity.landmark;
  data['long'] = entity.long;
  data['lat'] = entity.lat;
  data['pincode'] = entity.pincode;
  data['contactno'] = entity.contactno;
  data['orderfor'] = entity.orderfor;
  data['addresstype'] = entity.addresstype;
  data['status'] = entity.status;
  data['default'] = entity.xDefault;
  data['createddate'] = entity.createddate;
  data['city'] = entity.city;
  data['country'] = entity.country;
  data['district'] = entity.district;
  data['state'] = entity.state;
  data['street_address_2'] = entity.streetAddress2;
  return data;
}

extension GetAddressListAddresslistExtension on GetAddressListAddresslist {
  GetAddressListAddresslist copyWith({
    int? id,
    String? uid,
    String? uloginid,
    String? name,
    String? apartmentAddress,
    String? streetAddress1,
    String? landmark,
    String? long,
    String? lat,
    String? pincode,
    String? contactno,
    String? orderfor,
    String? addresstype,
    String? status,
    String? xDefault,
    String? createddate,
    String? city,
    String? country,
    String? district,
    String? state,
    String? streetAddress2,
  }) {
    return GetAddressListAddresslist()
      ..id = id ?? this.id
      ..uid = uid ?? this.uid
      ..uloginid = uloginid ?? this.uloginid
      ..name = name ?? this.name
      ..apartmentAddress = apartmentAddress ?? this.apartmentAddress
      ..streetAddress1 = streetAddress1 ?? this.streetAddress1
      ..landmark = landmark ?? this.landmark
      ..long = long ?? this.long
      ..lat = lat ?? this.lat
      ..pincode = pincode ?? this.pincode
      ..contactno = contactno ?? this.contactno
      ..orderfor = orderfor ?? this.orderfor
      ..addresstype = addresstype ?? this.addresstype
      ..status = status ?? this.status
      ..xDefault = xDefault ?? this.xDefault
      ..createddate = createddate ?? this.createddate
      ..city = city ?? this.city
      ..country = country ?? this.country
      ..district = district ?? this.district
      ..state = state ?? this.state
      ..streetAddress2 = streetAddress2 ?? this.streetAddress2;
  }
}