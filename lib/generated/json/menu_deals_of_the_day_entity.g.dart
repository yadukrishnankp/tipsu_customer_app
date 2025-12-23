import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/menu_deals_of_the_day_entity.dart';

MenuDealsOfTheDayEntity $MenuDealsOfTheDayEntityFromJson(
    Map<String, dynamic> json) {
  final MenuDealsOfTheDayEntity menuDealsOfTheDayEntity = MenuDealsOfTheDayEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    menuDealsOfTheDayEntity.response = response;
  }
  final List<
      MenuDealsOfTheDayDealslidt>? dealslidt = (json['dealslidt'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MenuDealsOfTheDayDealslidt>(
          e) as MenuDealsOfTheDayDealslidt).toList();
  if (dealslidt != null) {
    menuDealsOfTheDayEntity.dealslidt = dealslidt;
  }
  return menuDealsOfTheDayEntity;
}

Map<String, dynamic> $MenuDealsOfTheDayEntityToJson(
    MenuDealsOfTheDayEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['dealslidt'] = entity.dealslidt?.map((v) => v.toJson()).toList();
  return data;
}

extension MenuDealsOfTheDayEntityExtension on MenuDealsOfTheDayEntity {
  MenuDealsOfTheDayEntity copyWith({
    String? response,
    List<MenuDealsOfTheDayDealslidt>? dealslidt,
  }) {
    return MenuDealsOfTheDayEntity()
      ..response = response ?? this.response
      ..dealslidt = dealslidt ?? this.dealslidt;
  }
}

MenuDealsOfTheDayDealslidt $MenuDealsOfTheDayDealslidtFromJson(
    Map<String, dynamic> json) {
  final MenuDealsOfTheDayDealslidt menuDealsOfTheDayDealslidt = MenuDealsOfTheDayDealslidt();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    menuDealsOfTheDayDealslidt.id = id;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    menuDealsOfTheDayDealslidt.rid = rid;
  }
  final String? offerid = jsonConvert.convert<String>(json['offerid']);
  if (offerid != null) {
    menuDealsOfTheDayDealslidt.offerid = offerid;
  }
  final String? offertype = jsonConvert.convert<String>(json['offertype']);
  if (offertype != null) {
    menuDealsOfTheDayDealslidt.offertype = offertype;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    menuDealsOfTheDayDealslidt.rloginid = rloginid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    menuDealsOfTheDayDealslidt.foodid = foodid;
  }
  final String? date = jsonConvert.convert<String>(json['date']);
  if (date != null) {
    menuDealsOfTheDayDealslidt.date = date;
  }
  final String? time = jsonConvert.convert<String>(json['time']);
  if (time != null) {
    menuDealsOfTheDayDealslidt.time = time;
  }
  final String? expdate = jsonConvert.convert<String>(json['expdate']);
  if (expdate != null) {
    menuDealsOfTheDayDealslidt.expdate = expdate;
  }
  final String? exptime = jsonConvert.convert<String>(json['exptime']);
  if (exptime != null) {
    menuDealsOfTheDayDealslidt.exptime = exptime;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    menuDealsOfTheDayDealslidt.status = status;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    menuDealsOfTheDayDealslidt.createddate = createddate;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    menuDealsOfTheDayDealslidt.foodname = foodname;
  }
  final String? catgoryid = jsonConvert.convert<String>(json['catgoryid']);
  if (catgoryid != null) {
    menuDealsOfTheDayDealslidt.catgoryid = catgoryid;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    menuDealsOfTheDayDealslidt.type = type;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    menuDealsOfTheDayDealslidt.price = price;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    menuDealsOfTheDayDealslidt.imageurl = imageurl;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    menuDealsOfTheDayDealslidt.profilename = profilename;
  }
  final String? flatamount = jsonConvert.convert<String>(json['flatamount']);
  if (flatamount != null) {
    menuDealsOfTheDayDealslidt.flatamount = flatamount;
  }
  final int? flatid = jsonConvert.convert<int>(json['flatid']);
  if (flatid != null) {
    menuDealsOfTheDayDealslidt.flatid = flatid;
  }
  final String? flatquantity = jsonConvert.convert<String>(
      json['flatquantity']);
  if (flatquantity != null) {
    menuDealsOfTheDayDealslidt.flatquantity = flatquantity;
  }
  final dynamic buyquantity = json['buyquantity'];
  if (buyquantity != null) {
    menuDealsOfTheDayDealslidt.buyquantity = buyquantity;
  }
  final dynamic buyid = json['buyid'];
  if (buyid != null) {
    menuDealsOfTheDayDealslidt.buyid = buyid;
  }
  final int? discountid = jsonConvert.convert<int>(json['discountid']);
  if (discountid != null) {
    menuDealsOfTheDayDealslidt.discountid = discountid;
  }
  final String? discountpercentage = jsonConvert.convert<String>(
      json['discountpercentage']);
  if (discountpercentage != null) {
    menuDealsOfTheDayDealslidt.discountpercentage = discountpercentage;
  }
  final String? minordervalue = jsonConvert.convert<String>(
      json['minordervalue']);
  if (minordervalue != null) {
    menuDealsOfTheDayDealslidt.minordervalue = minordervalue;
  }
  return menuDealsOfTheDayDealslidt;
}

Map<String, dynamic> $MenuDealsOfTheDayDealslidtToJson(
    MenuDealsOfTheDayDealslidt entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rid'] = entity.rid;
  data['offerid'] = entity.offerid;
  data['offertype'] = entity.offertype;
  data['rloginid'] = entity.rloginid;
  data['foodid'] = entity.foodid;
  data['date'] = entity.date;
  data['time'] = entity.time;
  data['expdate'] = entity.expdate;
  data['exptime'] = entity.exptime;
  data['status'] = entity.status;
  data['createddate'] = entity.createddate;
  data['foodname'] = entity.foodname;
  data['catgoryid'] = entity.catgoryid;
  data['type'] = entity.type;
  data['price'] = entity.price;
  data['imageurl'] = entity.imageurl;
  data['profilename'] = entity.profilename;
  data['flatamount'] = entity.flatamount;
  data['flatid'] = entity.flatid;
  data['flatquantity'] = entity.flatquantity;
  data['buyquantity'] = entity.buyquantity;
  data['buyid'] = entity.buyid;
  data['discountid'] = entity.discountid;
  data['discountpercentage'] = entity.discountpercentage;
  data['minordervalue'] = entity.minordervalue;
  return data;
}

extension MenuDealsOfTheDayDealslidtExtension on MenuDealsOfTheDayDealslidt {
  MenuDealsOfTheDayDealslidt copyWith({
    int? id,
    String? rid,
    String? offerid,
    String? offertype,
    String? rloginid,
    String? foodid,
    String? date,
    String? time,
    String? expdate,
    String? exptime,
    String? status,
    String? createddate,
    String? foodname,
    String? catgoryid,
    String? type,
    String? price,
    String? imageurl,
    String? profilename,
    String? flatamount,
    int? flatid,
    String? flatquantity,
    dynamic buyquantity,
    dynamic buyid,
    int? discountid,
    String? discountpercentage,
    String? minordervalue,
  }) {
    return MenuDealsOfTheDayDealslidt()
      ..id = id ?? this.id
      ..rid = rid ?? this.rid
      ..offerid = offerid ?? this.offerid
      ..offertype = offertype ?? this.offertype
      ..rloginid = rloginid ?? this.rloginid
      ..foodid = foodid ?? this.foodid
      ..date = date ?? this.date
      ..time = time ?? this.time
      ..expdate = expdate ?? this.expdate
      ..exptime = exptime ?? this.exptime
      ..status = status ?? this.status
      ..createddate = createddate ?? this.createddate
      ..foodname = foodname ?? this.foodname
      ..catgoryid = catgoryid ?? this.catgoryid
      ..type = type ?? this.type
      ..price = price ?? this.price
      ..imageurl = imageurl ?? this.imageurl
      ..profilename = profilename ?? this.profilename
      ..flatamount = flatamount ?? this.flatamount
      ..flatid = flatid ?? this.flatid
      ..flatquantity = flatquantity ?? this.flatquantity
      ..buyquantity = buyquantity ?? this.buyquantity
      ..buyid = buyid ?? this.buyid
      ..discountid = discountid ?? this.discountid
      ..discountpercentage = discountpercentage ?? this.discountpercentage
      ..minordervalue = minordervalue ?? this.minordervalue;
  }
}