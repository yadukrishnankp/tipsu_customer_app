import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_order_list_entity.dart';

GetOrderListEntity $GetOrderListEntityFromJson(Map<String, dynamic> json) {
  final GetOrderListEntity getOrderListEntity = GetOrderListEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getOrderListEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getOrderListEntity.message = message;
  }
  final List<GetOrderListOrderlist>? orderlist = (json['orderlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetOrderListOrderlist>(e) as GetOrderListOrderlist)
      .toList();
  if (orderlist != null) {
    getOrderListEntity.orderlist = orderlist;
  }
  return getOrderListEntity;
}

Map<String, dynamic> $GetOrderListEntityToJson(GetOrderListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['orderlist'] = entity.orderlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetOrderListEntityExtension on GetOrderListEntity {
  GetOrderListEntity copyWith({
    String? response,
    String? message,
    List<GetOrderListOrderlist>? orderlist,
  }) {
    return GetOrderListEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..orderlist = orderlist ?? this.orderlist;
  }
}

GetOrderListOrderlist $GetOrderListOrderlistFromJson(
    Map<String, dynamic> json) {
  final GetOrderListOrderlist getOrderListOrderlist = GetOrderListOrderlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getOrderListOrderlist.id = id;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getOrderListOrderlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getOrderListOrderlist.rloginid = rloginid;
  }
  final String? orderdate = jsonConvert.convert<String>(json['orderdate']);
  if (orderdate != null) {
    getOrderListOrderlist.orderdate = orderdate;
  }
  final String? ordertime = jsonConvert.convert<String>(json['ordertime']);
  if (ordertime != null) {
    getOrderListOrderlist.ordertime = ordertime;
  }
  final double? grandtotal = jsonConvert.convert<double>(json['grandtotal']);
  if (grandtotal != null) {
    getOrderListOrderlist.grandtotal = grandtotal;
  }
  final String? paymenttype = jsonConvert.convert<String>(json['paymenttype']);
  if (paymenttype != null) {
    getOrderListOrderlist.paymenttype = paymenttype;
  }
  final String? referenceid = jsonConvert.convert<String>(json['referenceid']);
  if (referenceid != null) {
    getOrderListOrderlist.referenceid = referenceid;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getOrderListOrderlist.status = status;
  }
  final String? restaurantname = jsonConvert.convert<String>(
      json['restaurantname']);
  if (restaurantname != null) {
    getOrderListOrderlist.restaurantname = restaurantname;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    getOrderListOrderlist.profileurl = profileurl;
  }
  final dynamic restaurantstatus = json['restaurantstatus'];
  if (restaurantstatus != null) {
    getOrderListOrderlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getOrderListOrderlist.city = city;
  }
  final String? review = jsonConvert.convert<String>(json['review']);
  if (review != null) {
    getOrderListOrderlist.review = review;
  }
  final List<
      GetOrderListOrderlistItemlist>? itemlist = (json['itemlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetOrderListOrderlistItemlist>(
          e) as GetOrderListOrderlistItemlist).toList();
  if (itemlist != null) {
    getOrderListOrderlist.itemlist = itemlist;
  }
  final List<GetOrderListOrderlistAddons>? addons = (json['addons'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetOrderListOrderlistAddons>(
          e) as GetOrderListOrderlistAddons).toList();
  if (addons != null) {
    getOrderListOrderlist.addons = addons;
  }
  return getOrderListOrderlist;
}

Map<String, dynamic> $GetOrderListOrderlistToJson(
    GetOrderListOrderlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['orderdate'] = entity.orderdate;
  data['ordertime'] = entity.ordertime;
  data['grandtotal'] = entity.grandtotal;
  data['paymenttype'] = entity.paymenttype;
  data['referenceid'] = entity.referenceid;
  data['status'] = entity.status;
  data['restaurantname'] = entity.restaurantname;
  data['profileurl'] = entity.profileurl;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  data['review'] = entity.review;
  data['itemlist'] = entity.itemlist?.map((v) => v.toJson()).toList();
  data['addons'] = entity.addons?.map((v) => v.toJson()).toList();
  return data;
}

extension GetOrderListOrderlistExtension on GetOrderListOrderlist {
  GetOrderListOrderlist copyWith({
    int? id,
    String? rid,
    String? rloginid,
    String? orderdate,
    String? ordertime,
    double? grandtotal,
    String? paymenttype,
    String? referenceid,
    String? status,
    String? restaurantname,
    String? profileurl,
    dynamic restaurantstatus,
    String? city,
    String? review,
    List<GetOrderListOrderlistItemlist>? itemlist,
    List<GetOrderListOrderlistAddons>? addons,
  }) {
    return GetOrderListOrderlist()
      ..id = id ?? this.id
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..orderdate = orderdate ?? this.orderdate
      ..ordertime = ordertime ?? this.ordertime
      ..grandtotal = grandtotal ?? this.grandtotal
      ..paymenttype = paymenttype ?? this.paymenttype
      ..referenceid = referenceid ?? this.referenceid
      ..status = status ?? this.status
      ..restaurantname = restaurantname ?? this.restaurantname
      ..profileurl = profileurl ?? this.profileurl
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city
      ..review = review ?? this.review
      ..itemlist = itemlist ?? this.itemlist
      ..addons = addons ?? this.addons;
  }
}

GetOrderListOrderlistItemlist $GetOrderListOrderlistItemlistFromJson(
    Map<String, dynamic> json) {
  final GetOrderListOrderlistItemlist getOrderListOrderlistItemlist = GetOrderListOrderlistItemlist();
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getOrderListOrderlistItemlist.foodid = foodid;
  }
  final int? qty = jsonConvert.convert<int>(json['qty']);
  if (qty != null) {
    getOrderListOrderlistItemlist.qty = qty;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getOrderListOrderlistItemlist.foodname = foodname;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getOrderListOrderlistItemlist.type = type;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    getOrderListOrderlistItemlist.preparationtime = preparationtime;
  }
  return getOrderListOrderlistItemlist;
}

Map<String, dynamic> $GetOrderListOrderlistItemlistToJson(
    GetOrderListOrderlistItemlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['foodid'] = entity.foodid;
  data['qty'] = entity.qty;
  data['foodname'] = entity.foodname;
  data['type'] = entity.type;
  data['preparationtime'] = entity.preparationtime;
  return data;
}

extension GetOrderListOrderlistItemlistExtension on GetOrderListOrderlistItemlist {
  GetOrderListOrderlistItemlist copyWith({
    String? foodid,
    int? qty,
    String? foodname,
    String? type,
    String? preparationtime,
  }) {
    return GetOrderListOrderlistItemlist()
      ..foodid = foodid ?? this.foodid
      ..qty = qty ?? this.qty
      ..foodname = foodname ?? this.foodname
      ..type = type ?? this.type
      ..preparationtime = preparationtime ?? this.preparationtime;
  }
}

GetOrderListOrderlistAddons $GetOrderListOrderlistAddonsFromJson(
    Map<String, dynamic> json) {
  final GetOrderListOrderlistAddons getOrderListOrderlistAddons = GetOrderListOrderlistAddons();
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getOrderListOrderlistAddons.foodid = foodid;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getOrderListOrderlistAddons.title = title;
  }
  return getOrderListOrderlistAddons;
}

Map<String, dynamic> $GetOrderListOrderlistAddonsToJson(
    GetOrderListOrderlistAddons entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['foodid'] = entity.foodid;
  data['title'] = entity.title;
  return data;
}

extension GetOrderListOrderlistAddonsExtension on GetOrderListOrderlistAddons {
  GetOrderListOrderlistAddons copyWith({
    String? foodid,
    String? title,
  }) {
    return GetOrderListOrderlistAddons()
      ..foodid = foodid ?? this.foodid
      ..title = title ?? this.title;
  }
}