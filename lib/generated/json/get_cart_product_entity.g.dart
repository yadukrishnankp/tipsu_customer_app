import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_cart_product_entity.dart';

GetCartProductEntity $GetCartProductEntityFromJson(Map<String, dynamic> json) {
  final GetCartProductEntity getCartProductEntity = GetCartProductEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getCartProductEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getCartProductEntity.message = message;
  }
  final List<
      GetCartProductCartfoodlist>? cartfoodlist = (json['cartfoodlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetCartProductCartfoodlist>(
          e) as GetCartProductCartfoodlist).toList();
  if (cartfoodlist != null) {
    getCartProductEntity.cartfoodlist = cartfoodlist;
  }
  final List<
      GetCartProductCartquantitylist>? cartquantitylist = (json['cartquantitylist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetCartProductCartquantitylist>(
          e) as GetCartProductCartquantitylist).toList();
  if (cartquantitylist != null) {
    getCartProductEntity.cartquantitylist = cartquantitylist;
  }
  final List<
      GetCartProductCartaddonslist>? cartaddonslist = (json['cartaddonslist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetCartProductCartaddonslist>(
          e) as GetCartProductCartaddonslist).toList();
  if (cartaddonslist != null) {
    getCartProductEntity.cartaddonslist = cartaddonslist;
  }
  return getCartProductEntity;
}

Map<String, dynamic> $GetCartProductEntityToJson(GetCartProductEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['cartfoodlist'] = entity.cartfoodlist?.map((v) => v.toJson()).toList();
  data['cartquantitylist'] =
      entity.cartquantitylist?.map((v) => v.toJson()).toList();
  data['cartaddonslist'] =
      entity.cartaddonslist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetCartProductEntityExtension on GetCartProductEntity {
  GetCartProductEntity copyWith({
    String? response,
    String? message,
    List<GetCartProductCartfoodlist>? cartfoodlist,
    List<GetCartProductCartquantitylist>? cartquantitylist,
    List<GetCartProductCartaddonslist>? cartaddonslist,
  }) {
    return GetCartProductEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..cartfoodlist = cartfoodlist ?? this.cartfoodlist
      ..cartquantitylist = cartquantitylist ?? this.cartquantitylist
      ..cartaddonslist = cartaddonslist ?? this.cartaddonslist;
  }
}

GetCartProductCartfoodlist $GetCartProductCartfoodlistFromJson(
    Map<String, dynamic> json) {
  final GetCartProductCartfoodlist getCartProductCartfoodlist = GetCartProductCartfoodlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCartProductCartfoodlist.id = id;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getCartProductCartfoodlist.uloginid = uloginid;
  }
  final String? uid = jsonConvert.convert<String>(json['uid']);
  if (uid != null) {
    getCartProductCartfoodlist.uid = uid;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getCartProductCartfoodlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getCartProductCartfoodlist.rloginid = rloginid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getCartProductCartfoodlist.foodid = foodid;
  }
  final String? postid = jsonConvert.convert<String>(json['postid']);
  if (postid != null) {
    getCartProductCartfoodlist.postid = postid;
  }
  final String? qty = jsonConvert.convert<String>(json['qty']);
  if (qty != null) {
    getCartProductCartfoodlist.qty = qty;
  }
  final String? total = jsonConvert.convert<String>(json['total']);
  if (total != null) {
    getCartProductCartfoodlist.total = total;
  }
  final dynamic grandtotal = json['grandtotal'];
  if (grandtotal != null) {
    getCartProductCartfoodlist.grandtotal = grandtotal;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getCartProductCartfoodlist.status = status;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getCartProductCartfoodlist.createddate = createddate;
  }
  final String? isaddons = jsonConvert.convert<String>(json['isaddons']);
  if (isaddons != null) {
    getCartProductCartfoodlist.isaddons = isaddons;
  }
  final String? isqty = jsonConvert.convert<String>(json['isqty']);
  if (isqty != null) {
    getCartProductCartfoodlist.isqty = isqty;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getCartProductCartfoodlist.rloginId = rloginId;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getCartProductCartfoodlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getCartProductCartfoodlist.category = category;
  }
  final dynamic title = json['title'];
  if (title != null) {
    getCartProductCartfoodlist.title = title;
  }
  final String? packaging = jsonConvert.convert<String>(json['packaging']);
  if (packaging != null) {
    getCartProductCartfoodlist.packaging = packaging;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getCartProductCartfoodlist.gst = gst;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    getCartProductCartfoodlist.preparationtime = preparationtime;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getCartProductCartfoodlist.imageurl = imageurl;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getCartProductCartfoodlist.price = price;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getCartProductCartfoodlist.type = type;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    getCartProductCartfoodlist.description = description;
  }
  final dynamic orderstatus = json['orderstatus'];
  if (orderstatus != null) {
    getCartProductCartfoodlist.orderstatus = orderstatus;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    getCartProductCartfoodlist.categoryname = categoryname;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getCartProductCartfoodlist.profilename = profilename;
  }
  final dynamic restaurantstatus = json['restaurantstatus'];
  if (restaurantstatus != null) {
    getCartProductCartfoodlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getCartProductCartfoodlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    getCartProductCartfoodlist.location = location;
  }
  return getCartProductCartfoodlist;
}

Map<String, dynamic> $GetCartProductCartfoodlistToJson(
    GetCartProductCartfoodlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['uloginid'] = entity.uloginid;
  data['uid'] = entity.uid;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['foodid'] = entity.foodid;
  data['postid'] = entity.postid;
  data['qty'] = entity.qty;
  data['total'] = entity.total;
  data['grandtotal'] = entity.grandtotal;
  data['status'] = entity.status;
  data['createddate'] = entity.createddate;
  data['isaddons'] = entity.isaddons;
  data['isqty'] = entity.isqty;
  data['rlogin_id'] = entity.rloginId;
  data['foodname'] = entity.foodname;
  data['category'] = entity.category;
  data['title'] = entity.title;
  data['packaging'] = entity.packaging;
  data['gst'] = entity.gst;
  data['preparationtime'] = entity.preparationtime;
  data['imageurl'] = entity.imageurl;
  data['price'] = entity.price;
  data['type'] = entity.type;
  data['description'] = entity.description;
  data['orderstatus'] = entity.orderstatus;
  data['categoryname'] = entity.categoryname;
  data['profilename'] = entity.profilename;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  data['location'] = entity.location;
  return data;
}

extension GetCartProductCartfoodlistExtension on GetCartProductCartfoodlist {
  GetCartProductCartfoodlist copyWith({
    int? id,
    String? uloginid,
    String? uid,
    String? rid,
    String? rloginid,
    String? foodid,
    String? postid,
    String? qty,
    String? total,
    dynamic grandtotal,
    String? status,
    String? createddate,
    String? isaddons,
    String? isqty,
    String? rloginId,
    String? foodname,
    String? category,
    dynamic title,
    String? packaging,
    String? gst,
    String? preparationtime,
    String? imageurl,
    String? price,
    String? type,
    String? description,
    dynamic orderstatus,
    String? categoryname,
    String? profilename,
    dynamic restaurantstatus,
    String? city,
    String? location,
  }) {
    return GetCartProductCartfoodlist()
      ..id = id ?? this.id
      ..uloginid = uloginid ?? this.uloginid
      ..uid = uid ?? this.uid
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..foodid = foodid ?? this.foodid
      ..postid = postid ?? this.postid
      ..qty = qty ?? this.qty
      ..total = total ?? this.total
      ..grandtotal = grandtotal ?? this.grandtotal
      ..status = status ?? this.status
      ..createddate = createddate ?? this.createddate
      ..isaddons = isaddons ?? this.isaddons
      ..isqty = isqty ?? this.isqty
      ..rloginId = rloginId ?? this.rloginId
      ..foodname = foodname ?? this.foodname
      ..category = category ?? this.category
      ..title = title ?? this.title
      ..packaging = packaging ?? this.packaging
      ..gst = gst ?? this.gst
      ..preparationtime = preparationtime ?? this.preparationtime
      ..imageurl = imageurl ?? this.imageurl
      ..price = price ?? this.price
      ..type = type ?? this.type
      ..description = description ?? this.description
      ..orderstatus = orderstatus ?? this.orderstatus
      ..categoryname = categoryname ?? this.categoryname
      ..profilename = profilename ?? this.profilename
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city
      ..location = location ?? this.location;
  }
}

GetCartProductCartquantitylist $GetCartProductCartquantitylistFromJson(
    Map<String, dynamic> json) {
  final GetCartProductCartquantitylist getCartProductCartquantitylist = GetCartProductCartquantitylist();
  final String? qtyid = jsonConvert.convert<String>(json['qtyid']);
  if (qtyid != null) {
    getCartProductCartquantitylist.qtyid = qtyid;
  }
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCartProductCartquantitylist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getCartProductCartquantitylist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getCartProductCartquantitylist.rid = rid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getCartProductCartquantitylist.foodid = foodid;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    getCartProductCartquantitylist.name = name;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getCartProductCartquantitylist.type = type;
  }
  final String? additionalprice = jsonConvert.convert<String>(
      json['additionalprice']);
  if (additionalprice != null) {
    getCartProductCartquantitylist.additionalprice = additionalprice;
  }
  final String? finalprice = jsonConvert.convert<String>(json['finalprice']);
  if (finalprice != null) {
    getCartProductCartquantitylist.finalprice = finalprice;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getCartProductCartquantitylist.status = status;
  }
  final String? xDefault = jsonConvert.convert<String>(json['default']);
  if (xDefault != null) {
    getCartProductCartquantitylist.xDefault = xDefault;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getCartProductCartquantitylist.createddate = createddate;
  }
  return getCartProductCartquantitylist;
}

Map<String, dynamic> $GetCartProductCartquantitylistToJson(
    GetCartProductCartquantitylist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['qtyid'] = entity.qtyid;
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

extension GetCartProductCartquantitylistExtension on GetCartProductCartquantitylist {
  GetCartProductCartquantitylist copyWith({
    String? qtyid,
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
    return GetCartProductCartquantitylist()
      ..qtyid = qtyid ?? this.qtyid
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

GetCartProductCartaddonslist $GetCartProductCartaddonslistFromJson(
    Map<String, dynamic> json) {
  final GetCartProductCartaddonslist getCartProductCartaddonslist = GetCartProductCartaddonslist();
  final String? addonsid = jsonConvert.convert<String>(json['addonsid']);
  if (addonsid != null) {
    getCartProductCartaddonslist.addonsid = addonsid;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getCartProductCartaddonslist.title = title;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getCartProductCartaddonslist.type = type;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getCartProductCartaddonslist.price = price;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getCartProductCartaddonslist.gst = gst;
  }
  return getCartProductCartaddonslist;
}

Map<String, dynamic> $GetCartProductCartaddonslistToJson(
    GetCartProductCartaddonslist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['addonsid'] = entity.addonsid;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['price'] = entity.price;
  data['gst'] = entity.gst;
  return data;
}

extension GetCartProductCartaddonslistExtension on GetCartProductCartaddonslist {
  GetCartProductCartaddonslist copyWith({
    String? addonsid,
    String? title,
    String? type,
    String? price,
    String? gst,
  }) {
    return GetCartProductCartaddonslist()
      ..addonsid = addonsid ?? this.addonsid
      ..title = title ?? this.title
      ..type = type ?? this.type
      ..price = price ?? this.price
      ..gst = gst ?? this.gst;
  }
}