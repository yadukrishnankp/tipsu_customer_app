import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_food_single_entity.dart';

GetFoodSingleEntity $GetFoodSingleEntityFromJson(Map<String, dynamic> json) {
  final GetFoodSingleEntity getFoodSingleEntity = GetFoodSingleEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getFoodSingleEntity.response = response;
  }
  final List<GetFoodSingleFoodlist>? foodlist = (json['foodlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetFoodSingleFoodlist>(e) as GetFoodSingleFoodlist)
      .toList();
  if (foodlist != null) {
    getFoodSingleEntity.foodlist = foodlist;
  }
  final List<GetFoodSingleDeals>? deals = (json['deals'] as List<dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetFoodSingleDeals>(e) as GetFoodSingleDeals)
      .toList();
  if (deals != null) {
    getFoodSingleEntity.deals = deals;
  }
  final String? isdeals = jsonConvert.convert<String>(json['isdeals']);
  if (isdeals != null) {
    getFoodSingleEntity.isdeals = isdeals;
  }
  return getFoodSingleEntity;
}

Map<String, dynamic> $GetFoodSingleEntityToJson(GetFoodSingleEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  data['deals'] = entity.deals?.map((v) => v.toJson()).toList();
  data['isdeals'] = entity.isdeals;
  return data;
}

extension GetFoodSingleEntityExtension on GetFoodSingleEntity {
  GetFoodSingleEntity copyWith({
    String? response,
    List<GetFoodSingleFoodlist>? foodlist,
    List<GetFoodSingleDeals>? deals,
    String? isdeals,
  }) {
    return GetFoodSingleEntity()
      ..response = response ?? this.response
      ..foodlist = foodlist ?? this.foodlist
      ..deals = deals ?? this.deals
      ..isdeals = isdeals ?? this.isdeals;
  }
}

GetFoodSingleFoodlist $GetFoodSingleFoodlistFromJson(
    Map<String, dynamic> json) {
  final GetFoodSingleFoodlist getFoodSingleFoodlist = GetFoodSingleFoodlist();
  final String? id = jsonConvert.convert<String>(json['id']);
  if (id != null) {
    getFoodSingleFoodlist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getFoodSingleFoodlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getFoodSingleFoodlist.rid = rid;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getFoodSingleFoodlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getFoodSingleFoodlist.category = category;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getFoodSingleFoodlist.title = title;
  }
  final String? packaging = jsonConvert.convert<String>(json['packaging']);
  if (packaging != null) {
    getFoodSingleFoodlist.packaging = packaging;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getFoodSingleFoodlist.gst = gst;
  }
  final String? total = jsonConvert.convert<String>(json['total']);
  if (total != null) {
    getFoodSingleFoodlist.total = total;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    getFoodSingleFoodlist.preparationtime = preparationtime;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getFoodSingleFoodlist.imageurl = imageurl;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getFoodSingleFoodlist.price = price;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getFoodSingleFoodlist.type = type;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    getFoodSingleFoodlist.description = description;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getFoodSingleFoodlist.status = status;
  }
  final String? orderstatus = jsonConvert.convert<String>(json['orderstatus']);
  if (orderstatus != null) {
    getFoodSingleFoodlist.orderstatus = orderstatus;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getFoodSingleFoodlist.createddate = createddate;
  }
  final dynamic cutprice = json['cutprice'];
  if (cutprice != null) {
    getFoodSingleFoodlist.cutprice = cutprice;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    getFoodSingleFoodlist.categoryname = categoryname;
  }
  return getFoodSingleFoodlist;
}

Map<String, dynamic> $GetFoodSingleFoodlistToJson(
    GetFoodSingleFoodlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['foodname'] = entity.foodname;
  data['category'] = entity.category;
  data['title'] = entity.title;
  data['packaging'] = entity.packaging;
  data['gst'] = entity.gst;
  data['total'] = entity.total;
  data['preparationtime'] = entity.preparationtime;
  data['imageurl'] = entity.imageurl;
  data['price'] = entity.price;
  data['type'] = entity.type;
  data['description'] = entity.description;
  data['status'] = entity.status;
  data['orderstatus'] = entity.orderstatus;
  data['createddate'] = entity.createddate;
  data['cutprice'] = entity.cutprice;
  data['categoryname'] = entity.categoryname;
  return data;
}

extension GetFoodSingleFoodlistExtension on GetFoodSingleFoodlist {
  GetFoodSingleFoodlist copyWith({
    String? id,
    String? rloginId,
    String? rid,
    String? foodname,
    String? category,
    String? title,
    String? packaging,
    String? gst,
    String? total,
    String? preparationtime,
    String? imageurl,
    String? price,
    String? type,
    String? description,
    String? status,
    String? orderstatus,
    String? createddate,
    dynamic cutprice,
    String? categoryname,
  }) {
    return GetFoodSingleFoodlist()
      ..id = id ?? this.id
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..foodname = foodname ?? this.foodname
      ..category = category ?? this.category
      ..title = title ?? this.title
      ..packaging = packaging ?? this.packaging
      ..gst = gst ?? this.gst
      ..total = total ?? this.total
      ..preparationtime = preparationtime ?? this.preparationtime
      ..imageurl = imageurl ?? this.imageurl
      ..price = price ?? this.price
      ..type = type ?? this.type
      ..description = description ?? this.description
      ..status = status ?? this.status
      ..orderstatus = orderstatus ?? this.orderstatus
      ..createddate = createddate ?? this.createddate
      ..cutprice = cutprice ?? this.cutprice
      ..categoryname = categoryname ?? this.categoryname;
  }
}

GetFoodSingleDeals $GetFoodSingleDealsFromJson(Map<String, dynamic> json) {
  final GetFoodSingleDeals getFoodSingleDeals = GetFoodSingleDeals();
  final String? offerid = jsonConvert.convert<String>(json['offerid']);
  if (offerid != null) {
    getFoodSingleDeals.offerid = offerid;
  }
  final String? offertype = jsonConvert.convert<String>(json['offertype']);
  if (offertype != null) {
    getFoodSingleDeals.offertype = offertype;
  }
  final String? flatamount = jsonConvert.convert<String>(json['flatamount']);
  if (flatamount != null) {
    getFoodSingleDeals.flatamount = flatamount;
  }
  final int? flatid = jsonConvert.convert<int>(json['flatid']);
  if (flatid != null) {
    getFoodSingleDeals.flatid = flatid;
  }
  final String? flatquantity = jsonConvert.convert<String>(
      json['flatquantity']);
  if (flatquantity != null) {
    getFoodSingleDeals.flatquantity = flatquantity;
  }
  final dynamic buyid = json['buyid'];
  if (buyid != null) {
    getFoodSingleDeals.buyid = buyid;
  }
  final dynamic buyquantity = json['buyquantity'];
  if (buyquantity != null) {
    getFoodSingleDeals.buyquantity = buyquantity;
  }
  final dynamic discountid = json['discountid'];
  if (discountid != null) {
    getFoodSingleDeals.discountid = discountid;
  }
  final dynamic discountpercentage = json['discountpercentage'];
  if (discountpercentage != null) {
    getFoodSingleDeals.discountpercentage = discountpercentage;
  }
  final dynamic minordervalue = json['minordervalue'];
  if (minordervalue != null) {
    getFoodSingleDeals.minordervalue = minordervalue;
  }
  return getFoodSingleDeals;
}

Map<String, dynamic> $GetFoodSingleDealsToJson(GetFoodSingleDeals entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['offerid'] = entity.offerid;
  data['offertype'] = entity.offertype;
  data['flatamount'] = entity.flatamount;
  data['flatid'] = entity.flatid;
  data['flatquantity'] = entity.flatquantity;
  data['buyid'] = entity.buyid;
  data['buyquantity'] = entity.buyquantity;
  data['discountid'] = entity.discountid;
  data['discountpercentage'] = entity.discountpercentage;
  data['minordervalue'] = entity.minordervalue;
  return data;
}

extension GetFoodSingleDealsExtension on GetFoodSingleDeals {
  GetFoodSingleDeals copyWith({
    String? offerid,
    String? offertype,
    String? flatamount,
    int? flatid,
    String? flatquantity,
    dynamic buyid,
    dynamic buyquantity,
    dynamic discountid,
    dynamic discountpercentage,
    dynamic minordervalue,
  }) {
    return GetFoodSingleDeals()
      ..offerid = offerid ?? this.offerid
      ..offertype = offertype ?? this.offertype
      ..flatamount = flatamount ?? this.flatamount
      ..flatid = flatid ?? this.flatid
      ..flatquantity = flatquantity ?? this.flatquantity
      ..buyid = buyid ?? this.buyid
      ..buyquantity = buyquantity ?? this.buyquantity
      ..discountid = discountid ?? this.discountid
      ..discountpercentage = discountpercentage ?? this.discountpercentage
      ..minordervalue = minordervalue ?? this.minordervalue;
  }
}