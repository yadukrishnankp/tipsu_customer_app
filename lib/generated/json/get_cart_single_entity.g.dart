import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_cart_single_entity.dart';

GetCartSingleEntity $GetCartSingleEntityFromJson(Map<String, dynamic> json) {
  final GetCartSingleEntity getCartSingleEntity = GetCartSingleEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getCartSingleEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getCartSingleEntity.message = message;
  }
  final List<GetCartSingleFoodlist>? foodlist = (json['foodlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetCartSingleFoodlist>(e) as GetCartSingleFoodlist)
      .toList();
  if (foodlist != null) {
    getCartSingleEntity.foodlist = foodlist;
  }
  final List<
      GetCartSingleQuantitylist>? quantitylist = (json['quantitylist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetCartSingleQuantitylist>(
          e) as GetCartSingleQuantitylist).toList();
  if (quantitylist != null) {
    getCartSingleEntity.quantitylist = quantitylist;
  }
  final List<GetCartSingleAddonslist>? addonslist = (json['addonslist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetCartSingleAddonslist>(
          e) as GetCartSingleAddonslist).toList();
  if (addonslist != null) {
    getCartSingleEntity.addonslist = addonslist;
  }
  final bool? cartexist = jsonConvert.convert<bool>(json['cartexist']);
  if (cartexist != null) {
    getCartSingleEntity.cartexist = cartexist;
  }
  final List<GetCartSingleCartlist>? cartlist = (json['cartlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetCartSingleCartlist>(e) as GetCartSingleCartlist)
      .toList();
  if (cartlist != null) {
    getCartSingleEntity.cartlist = cartlist;
  }
  return getCartSingleEntity;
}

Map<String, dynamic> $GetCartSingleEntityToJson(GetCartSingleEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  data['quantitylist'] = entity.quantitylist?.map((v) => v.toJson()).toList();
  data['addonslist'] = entity.addonslist?.map((v) => v.toJson()).toList();
  data['cartexist'] = entity.cartexist;
  data['cartlist'] = entity.cartlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetCartSingleEntityExtension on GetCartSingleEntity {
  GetCartSingleEntity copyWith({
    String? response,
    String? message,
    List<GetCartSingleFoodlist>? foodlist,
    List<GetCartSingleQuantitylist>? quantitylist,
    List<GetCartSingleAddonslist>? addonslist,
    bool? cartexist,
    List<GetCartSingleCartlist>? cartlist,
  }) {
    return GetCartSingleEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..foodlist = foodlist ?? this.foodlist
      ..quantitylist = quantitylist ?? this.quantitylist
      ..addonslist = addonslist ?? this.addonslist
      ..cartexist = cartexist ?? this.cartexist
      ..cartlist = cartlist ?? this.cartlist;
  }
}

GetCartSingleFoodlist $GetCartSingleFoodlistFromJson(
    Map<String, dynamic> json) {
  final GetCartSingleFoodlist getCartSingleFoodlist = GetCartSingleFoodlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCartSingleFoodlist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getCartSingleFoodlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getCartSingleFoodlist.rid = rid;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getCartSingleFoodlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getCartSingleFoodlist.category = category;
  }
  final dynamic title = json['title'];
  if (title != null) {
    getCartSingleFoodlist.title = title;
  }
  final String? packaging = jsonConvert.convert<String>(json['packaging']);
  if (packaging != null) {
    getCartSingleFoodlist.packaging = packaging;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getCartSingleFoodlist.gst = gst;
  }
  final String? total = jsonConvert.convert<String>(json['total']);
  if (total != null) {
    getCartSingleFoodlist.total = total;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    getCartSingleFoodlist.preparationtime = preparationtime;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getCartSingleFoodlist.imageurl = imageurl;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getCartSingleFoodlist.price = price;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getCartSingleFoodlist.type = type;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    getCartSingleFoodlist.description = description;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getCartSingleFoodlist.status = status;
  }
  final dynamic orderstatus = json['orderstatus'];
  if (orderstatus != null) {
    getCartSingleFoodlist.orderstatus = orderstatus;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getCartSingleFoodlist.createddate = createddate;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    getCartSingleFoodlist.categoryname = categoryname;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getCartSingleFoodlist.profilename = profilename;
  }
  final dynamic restaurantstatus = json['restaurantstatus'];
  if (restaurantstatus != null) {
    getCartSingleFoodlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getCartSingleFoodlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    getCartSingleFoodlist.location = location;
  }
  final String? offerid = jsonConvert.convert<String>(json['offerid']);
  if (offerid != null) {
    getCartSingleFoodlist.offerid = offerid;
  }
  final String? offertype = jsonConvert.convert<String>(json['offertype']);
  if (offertype != null) {
    getCartSingleFoodlist.offertype = offertype;
  }
  final String? flatamount = jsonConvert.convert<String>(json['flatamount']);
  if (flatamount != null) {
    getCartSingleFoodlist.flatamount = flatamount;
  }
  final String? flatid = jsonConvert.convert<String>(json['flatid']);
  if (flatid != null) {
    getCartSingleFoodlist.flatid = flatid;
  }
  final String? flatquantity = jsonConvert.convert<String>(json['flatquantity']);
  if (flatquantity != null) {
    getCartSingleFoodlist.flatquantity = flatquantity;
  }
  final String? buyid = jsonConvert.convert<String>(json['buyid']);
  if (buyid != null) {
    getCartSingleFoodlist.buyid = buyid;
  }
  final String? buyquantity = jsonConvert.convert<String>(json['buyquantity']);
  if (buyquantity != null) {
    getCartSingleFoodlist.buyquantity = buyquantity;
  }
  final String? discountid = jsonConvert.convert<String>(json['discountid']);
  if (discountid != null) {
    getCartSingleFoodlist.discountid = discountid;
  }
  final String? discountpercentage = jsonConvert.convert<String>(json['discountpercentage']);
  if (discountpercentage != null) {
    getCartSingleFoodlist.discountpercentage = discountpercentage;
  }
  final String? minordervalue = jsonConvert.convert<String>(json['minordervalue']);
  if (minordervalue != null) {
    getCartSingleFoodlist.minordervalue = minordervalue;
  }
  return getCartSingleFoodlist;
}

Map<String, dynamic> $GetCartSingleFoodlistToJson(
    GetCartSingleFoodlist entity) {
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
  data['categoryname'] = entity.categoryname;
  data['profilename'] = entity.profilename;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  data['location'] = entity.location;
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

extension GetCartSingleFoodlistExtension on GetCartSingleFoodlist {
  GetCartSingleFoodlist copyWith({
    int? id,
    String? rloginId,
    String? rid,
    String? foodname,
    String? category,
    dynamic title,
    String? packaging,
    String? gst,
    String? total,
    String? preparationtime,
    String? imageurl,
    String? price,
    String? type,
    String? description,
    String? status,
    dynamic orderstatus,
    String? createddate,
    String? categoryname,
    String? profilename,
    dynamic restaurantstatus,
    String? city,
    String? location,
    String? offerid,
    String? offertype,
    String? flatamount,
    String? flatid,
    String? flatquantity,
    String? buyid,
    String? buyquantity,
    String? discountid,
    String? discountpercentage,
    String? minordervalue,

  }) {
    return GetCartSingleFoodlist()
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
      ..categoryname = categoryname ?? this.categoryname
      ..profilename = profilename ?? this.profilename
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city
      ..location = location ?? this.location
        ..offerid=offerid ?? this.offerid
        ..offertype=offertype ?? this.offertype
        ..flatid=flatid ?? this.flatid
        ..flatquantity=flatquantity ?? this.flatquantity
        ..flatamount=flatamount ?? this.flatamount
        ..buyid=buyid ?? this.buyid
        ..buyquantity =buyquantity ?? this.buyquantity
        ..discountid=discountid ?? this.discountpercentage
        ..discountpercentage=discountpercentage ?? this.discountpercentage
        ..minordervalue=minordervalue ?? this.minordervalue;
  }
}

GetCartSingleQuantitylist $GetCartSingleQuantitylistFromJson(
    Map<String, dynamic> json) {
  final GetCartSingleQuantitylist getCartSingleQuantitylist = GetCartSingleQuantitylist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCartSingleQuantitylist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getCartSingleQuantitylist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getCartSingleQuantitylist.rid = rid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getCartSingleQuantitylist.foodid = foodid;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    getCartSingleQuantitylist.name = name;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getCartSingleQuantitylist.type = type;
  }
  final String? additionalprice = jsonConvert.convert<String>(
      json['additionalprice']);
  if (additionalprice != null) {
    getCartSingleQuantitylist.additionalprice = additionalprice;
  }
  final String? finalprice = jsonConvert.convert<String>(json['finalprice']);
  if (finalprice != null) {
    getCartSingleQuantitylist.finalprice = finalprice;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getCartSingleQuantitylist.status = status;
  }
  final String? xDefault = jsonConvert.convert<String>(json['default']);
  if (xDefault != null) {
    getCartSingleQuantitylist.xDefault = xDefault;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getCartSingleQuantitylist.createddate = createddate;
  }
  return getCartSingleQuantitylist;
}

Map<String, dynamic> $GetCartSingleQuantitylistToJson(
    GetCartSingleQuantitylist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['foodid'] = entity.foodid;
  data['name'] = entity.name;
  data['type'] = entity.type;
  data['additionalprice'] = entity.additionalprice;
  data['finalprice'] = entity.finalprice;
  data['status'] = entity.status;
  data['default'] = entity.xDefault;
  data['createddate'] = entity.createddate;
  return data;
}

extension GetCartSingleQuantitylistExtension on GetCartSingleQuantitylist {
  GetCartSingleQuantitylist copyWith({
    int? id,
    String? rloginId,
    String? rid,
    String? foodid,
    String? name,
    String? type,
    String? additionalprice,
    String? finalprice,
    String? status,
    String? xDefault,
    String? createddate,
  }) {
    return GetCartSingleQuantitylist()
      ..id = id ?? this.id
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..foodid = foodid ?? this.foodid
      ..name = name ?? this.name
      ..type = type ?? this.type
      ..additionalprice = additionalprice ?? this.additionalprice
      ..finalprice = finalprice ?? this.finalprice
      ..status = status ?? this.status
      ..xDefault = xDefault ?? this.xDefault
      ..createddate = createddate ?? this.createddate;
  }
}

GetCartSingleAddonslist $GetCartSingleAddonslistFromJson(
    Map<String, dynamic> json) {
  final GetCartSingleAddonslist getCartSingleAddonslist = GetCartSingleAddonslist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCartSingleAddonslist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getCartSingleAddonslist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getCartSingleAddonslist.rid = rid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getCartSingleAddonslist.foodid = foodid;
  }
  final String? addonsid = jsonConvert.convert<String>(json['addonsid']);
  if (addonsid != null) {
    getCartSingleAddonslist.addonsid = addonsid;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getCartSingleAddonslist.status = status;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getCartSingleAddonslist.createddate = createddate;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getCartSingleAddonslist.title = title;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getCartSingleAddonslist.type = type;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getCartSingleAddonslist.price = price;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getCartSingleAddonslist.gst = gst;
  }
  return getCartSingleAddonslist;
}

Map<String, dynamic> $GetCartSingleAddonslistToJson(
    GetCartSingleAddonslist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['foodid'] = entity.foodid;
  data['addonsid'] = entity.addonsid;
  data['status'] = entity.status;
  data['createddate'] = entity.createddate;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['price'] = entity.price;
  data['gst'] = entity.gst;
  return data;
}

extension GetCartSingleAddonslistExtension on GetCartSingleAddonslist {
  GetCartSingleAddonslist copyWith({
    int? id,
    String? rloginId,
    String? rid,
    String? foodid,
    String? addonsid,
    String? status,
    String? createddate,
    String? title,
    String? type,
    String? price,
    String? gst,
  }) {
    return GetCartSingleAddonslist()
      ..id = id ?? this.id
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..foodid = foodid ?? this.foodid
      ..addonsid = addonsid ?? this.addonsid
      ..status = status ?? this.status
      ..createddate = createddate ?? this.createddate
      ..title = title ?? this.title
      ..type = type ?? this.type
      ..price = price ?? this.price
      ..gst = gst ?? this.gst;
  }
}

GetCartSingleCartlist $GetCartSingleCartlistFromJson(
    Map<String, dynamic> json) {
  final GetCartSingleCartlist getCartSingleCartlist = GetCartSingleCartlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCartSingleCartlist.id = id;
  }
  final String? qty = jsonConvert.convert<String>(json['qty']);
  if (qty != null) {
    getCartSingleCartlist.qty = qty;
  }
  final String? isaddons = jsonConvert.convert<String>(json['isaddons']);
  if (isaddons != null) {
    getCartSingleCartlist.isaddons = isaddons;
  }
  final String? isqty = jsonConvert.convert<String>(json['isqty']);
  if (isqty != null) {
    getCartSingleCartlist.isqty = isqty;
  }
  return getCartSingleCartlist;
}

Map<String, dynamic> $GetCartSingleCartlistToJson(
    GetCartSingleCartlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['qty'] = entity.qty;
  data['isaddons'] = entity.isaddons;
  data['isqty'] = entity.isqty;
  return data;
}

extension GetCartSingleCartlistExtension on GetCartSingleCartlist {
  GetCartSingleCartlist copyWith({
    int? id,
    String? qty,
    String? isaddons,
    String? isqty,
  }) {
    return GetCartSingleCartlist()
      ..id = id ?? this.id
      ..qty = qty ?? this.qty
      ..isaddons = isaddons ?? this.isaddons
      ..isqty = isqty ?? this.isqty;
  }
}