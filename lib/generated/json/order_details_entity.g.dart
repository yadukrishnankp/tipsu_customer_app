import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/order_details_entity.dart';

OrderDetailsEntity $OrderDetailsEntityFromJson(Map<String, dynamic> json) {
  final OrderDetailsEntity orderDetailsEntity = OrderDetailsEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    orderDetailsEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    orderDetailsEntity.message = message;
  }
  final List<
      OrderDetailsResataurantdetails>? resataurantdetails = (json['resataurantdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<OrderDetailsResataurantdetails>(
          e) as OrderDetailsResataurantdetails).toList();
  if (resataurantdetails != null) {
    orderDetailsEntity.resataurantdetails = resataurantdetails;
  }
  final List<
      OrderDetailsOrderdetails>? orderdetails = (json['orderdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<OrderDetailsOrderdetails>(
          e) as OrderDetailsOrderdetails).toList();
  if (orderdetails != null) {
    orderDetailsEntity.orderdetails = orderdetails;
  }
  final List<OrderDetailsFoodlist>? foodlist = (json['foodlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<OrderDetailsFoodlist>(e) as OrderDetailsFoodlist)
      .toList();
  if (foodlist != null) {
    orderDetailsEntity.foodlist = foodlist;
  }
  final List<OrderDetailsAddons>? addons = (json['Addons'] as List<dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<OrderDetailsAddons>(e) as OrderDetailsAddons)
      .toList();
  if (addons != null) {
    orderDetailsEntity.addons = addons;
  }
  return orderDetailsEntity;
}

Map<String, dynamic> $OrderDetailsEntityToJson(OrderDetailsEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['resataurantdetails'] =
      entity.resataurantdetails?.map((v) => v.toJson()).toList();
  data['orderdetails'] = entity.orderdetails?.map((v) => v.toJson()).toList();
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  data['Addons'] = entity.addons?.map((v) => v.toJson()).toList();
  return data;
}

extension OrderDetailsEntityExtension on OrderDetailsEntity {
  OrderDetailsEntity copyWith({
    String? response,
    String? message,
    List<OrderDetailsResataurantdetails>? resataurantdetails,
    List<OrderDetailsOrderdetails>? orderdetails,
    List<OrderDetailsFoodlist>? foodlist,
    List<OrderDetailsAddons>? addons,
  }) {
    return OrderDetailsEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..resataurantdetails = resataurantdetails ?? this.resataurantdetails
      ..orderdetails = orderdetails ?? this.orderdetails
      ..foodlist = foodlist ?? this.foodlist
      ..addons = addons ?? this.addons;
  }
}

OrderDetailsResataurantdetails $OrderDetailsResataurantdetailsFromJson(
    Map<String, dynamic> json) {
  final OrderDetailsResataurantdetails orderDetailsResataurantdetails = OrderDetailsResataurantdetails();
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    orderDetailsResataurantdetails.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    orderDetailsResataurantdetails.rid = rid;
  }
  final String? restaurantname = jsonConvert.convert<String>(
      json['restaurantname']);
  if (restaurantname != null) {
    orderDetailsResataurantdetails.restaurantname = restaurantname;
  }
  final dynamic profileurl = json['profileurl'];
  if (profileurl != null) {
    orderDetailsResataurantdetails.profileurl = profileurl;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    orderDetailsResataurantdetails.city = city;
  }
  final String? district = jsonConvert.convert<String>(json['district']);
  if (district != null) {
    orderDetailsResataurantdetails.district = district;
  }
  final String? districtname = jsonConvert.convert<String>(
      json['districtname']);
  if (districtname != null) {
    orderDetailsResataurantdetails.districtname = districtname;
  }
  return orderDetailsResataurantdetails;
}

Map<String, dynamic> $OrderDetailsResataurantdetailsToJson(
    OrderDetailsResataurantdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['restaurantname'] = entity.restaurantname;
  data['profileurl'] = entity.profileurl;
  data['city'] = entity.city;
  data['district'] = entity.district;
  data['districtname'] = entity.districtname;
  return data;
}

extension OrderDetailsResataurantdetailsExtension on OrderDetailsResataurantdetails {
  OrderDetailsResataurantdetails copyWith({
    String? rloginId,
    String? rid,
    String? restaurantname,
    dynamic profileurl,
    String? city,
    String? district,
    String? districtname,
  }) {
    return OrderDetailsResataurantdetails()
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..restaurantname = restaurantname ?? this.restaurantname
      ..profileurl = profileurl ?? this.profileurl
      ..city = city ?? this.city
      ..district = district ?? this.district
      ..districtname = districtname ?? this.districtname;
  }
}

OrderDetailsOrderdetails $OrderDetailsOrderdetailsFromJson(
    Map<String, dynamic> json) {
  final OrderDetailsOrderdetails orderDetailsOrderdetails = OrderDetailsOrderdetails();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    orderDetailsOrderdetails.id = id;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    orderDetailsOrderdetails.name = name;
  }
  final String? apartmentAddress = jsonConvert.convert<String>(
      json['apartment_address']);
  if (apartmentAddress != null) {
    orderDetailsOrderdetails.apartmentAddress = apartmentAddress;
  }
  final String? streetAddress1 = jsonConvert.convert<String>(
      json['street_address_1']);
  if (streetAddress1 != null) {
    orderDetailsOrderdetails.streetAddress1 = streetAddress1;
  }
  final String? streetAddress2 = jsonConvert.convert<String>(
      json['street_address_2']);
  if (streetAddress2 != null) {
    orderDetailsOrderdetails.streetAddress2 = streetAddress2;
  }
  final String? landmark = jsonConvert.convert<String>(json['landmark']);
  if (landmark != null) {
    orderDetailsOrderdetails.landmark = landmark;
  }
  final String? pincode = jsonConvert.convert<String>(json['pincode']);
  if (pincode != null) {
    orderDetailsOrderdetails.pincode = pincode;
  }
  final String? contactno = jsonConvert.convert<String>(json['contactno']);
  if (contactno != null) {
    orderDetailsOrderdetails.contactno = contactno;
  }
  final String? orderfor = jsonConvert.convert<String>(json['orderfor']);
  if (orderfor != null) {
    orderDetailsOrderdetails.orderfor = orderfor;
  }
  final String? addresstype = jsonConvert.convert<String>(json['addresstype']);
  if (addresstype != null) {
    orderDetailsOrderdetails.addresstype = addresstype;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    orderDetailsOrderdetails.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    orderDetailsOrderdetails.rloginid = rloginid;
  }
  final String? orderdate = jsonConvert.convert<String>(json['orderdate']);
  if (orderdate != null) {
    orderDetailsOrderdetails.orderdate = orderdate;
  }
  final String? ordertime = jsonConvert.convert<String>(json['ordertime']);
  if (ordertime != null) {
    orderDetailsOrderdetails.ordertime = ordertime;
  }
  final String? itemscount = jsonConvert.convert<String>(json['itemscount']);
  if (itemscount != null) {
    orderDetailsOrderdetails.itemscount = itemscount;
  }
  final double? total = jsonConvert.convert<double>(json['total']);
  if (total != null) {
    orderDetailsOrderdetails.total = total;
  }
  final double? amountaftercomm = jsonConvert.convert<double>(
      json['amountaftercomm']);
  if (amountaftercomm != null) {
    orderDetailsOrderdetails.amountaftercomm = amountaftercomm;
  }
  final String? packingcharge = jsonConvert.convert<String>(
      json['packingcharge']);
  if (packingcharge != null) {
    orderDetailsOrderdetails.packingcharge = packingcharge;
  }
  final double? gsttotal = jsonConvert.convert<double>(json['gsttotal']);
  if (gsttotal != null) {
    orderDetailsOrderdetails.gsttotal = gsttotal;
  }
  final double? gstper = jsonConvert.convert<double>(json['gstper']);
  if (gstper != null) {
    orderDetailsOrderdetails.gstper = gstper;
  }
  final double? amountaftergst = jsonConvert.convert<double>(
      json['amountaftergst']);
  if (amountaftergst != null) {
    orderDetailsOrderdetails.amountaftergst = amountaftergst;
  }
  final double? deliverycharge = jsonConvert.convert<double>(
      json['deliverycharge']);
  if (deliverycharge != null) {
    orderDetailsOrderdetails.deliverycharge = deliverycharge;
  }
  final double? grandtotal = jsonConvert.convert<double>(json['grandtotal']);
  if (grandtotal != null) {
    orderDetailsOrderdetails.grandtotal = grandtotal;
  }
  final String? paymenttype = jsonConvert.convert<String>(json['paymenttype']);
  if (paymenttype != null) {
    orderDetailsOrderdetails.paymenttype = paymenttype;
  }
  final dynamic transactionid = json['transactionid'];
  if (transactionid != null) {
    orderDetailsOrderdetails.transactionid = transactionid;
  }
  final dynamic paidamount = json['paidamount'];
  if (paidamount != null) {
    orderDetailsOrderdetails.paidamount = paidamount;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    orderDetailsOrderdetails.status = status;
  }
  final String? referenceid = jsonConvert.convert<String>(json['referenceid']);
  if (referenceid != null) {
    orderDetailsOrderdetails.referenceid = referenceid;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    orderDetailsOrderdetails.createddate = createddate;
  }
  final String? lat = jsonConvert.convert<String>(json['lat']);
  if (lat != null) {
    orderDetailsOrderdetails.lat = lat;
  }
  final String? long = jsonConvert.convert<String>(json['long']);
  if (long != null) {
    orderDetailsOrderdetails.long = long;
  }
  return orderDetailsOrderdetails;
}

Map<String, dynamic> $OrderDetailsOrderdetailsToJson(
    OrderDetailsOrderdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['name'] = entity.name;
  data['apartment_address'] = entity.apartmentAddress;
  data['street_address_1'] = entity.streetAddress1;
  data['street_address_2'] = entity.streetAddress2;
  data['landmark'] = entity.landmark;
  data['pincode'] = entity.pincode;
  data['contactno'] = entity.contactno;
  data['orderfor'] = entity.orderfor;
  data['addresstype'] = entity.addresstype;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['orderdate'] = entity.orderdate;
  data['ordertime'] = entity.ordertime;
  data['itemscount'] = entity.itemscount;
  data['total'] = entity.total;
  data['amountaftercomm'] = entity.amountaftercomm;
  data['packingcharge'] = entity.packingcharge;
  data['gsttotal'] = entity.gsttotal;
  data['gstper'] = entity.gstper;
  data['amountaftergst'] = entity.amountaftergst;
  data['deliverycharge'] = entity.deliverycharge;
  data['grandtotal'] = entity.grandtotal;
  data['paymenttype'] = entity.paymenttype;
  data['transactionid'] = entity.transactionid;
  data['paidamount'] = entity.paidamount;
  data['status'] = entity.status;
  data['referenceid'] = entity.referenceid;
  data['createddate'] = entity.createddate;
  data['lat'] = entity.lat;
  data['long'] = entity.long;
  return data;
}

extension OrderDetailsOrderdetailsExtension on OrderDetailsOrderdetails {
  OrderDetailsOrderdetails copyWith({
    int? id,
    String? name,
    String? apartmentAddress,
    String? streetAddress1,
    String? streetAddress2,
    String? landmark,
    String? pincode,
    String? contactno,
    String? orderfor,
    String? addresstype,
    String? rid,
    String? rloginid,
    String? orderdate,
    String? ordertime,
    String? itemscount,
    double? total,
    double? amountaftercomm,
    String? packingcharge,
    double? gsttotal,
    double? gstper,
    double? amountaftergst,
    double? deliverycharge,
    double? grandtotal,
    String? paymenttype,
    dynamic transactionid,
    dynamic paidamount,
    String? status,
    String? referenceid,
    String? createddate,
    String? lat,
    String? long,
  }) {
    return OrderDetailsOrderdetails()
      ..id = id ?? this.id
      ..name = name ?? this.name
      ..apartmentAddress = apartmentAddress ?? this.apartmentAddress
      ..streetAddress1 = streetAddress1 ?? this.streetAddress1
      ..streetAddress2 = streetAddress2 ?? this.streetAddress2
      ..landmark = landmark ?? this.landmark
      ..pincode = pincode ?? this.pincode
      ..contactno = contactno ?? this.contactno
      ..orderfor = orderfor ?? this.orderfor
      ..addresstype = addresstype ?? this.addresstype
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..orderdate = orderdate ?? this.orderdate
      ..ordertime = ordertime ?? this.ordertime
      ..itemscount = itemscount ?? this.itemscount
      ..total = total ?? this.total
      ..amountaftercomm = amountaftercomm ?? this.amountaftercomm
      ..packingcharge = packingcharge ?? this.packingcharge
      ..gsttotal = gsttotal ?? this.gsttotal
      ..gstper = gstper ?? this.gstper
      ..amountaftergst = amountaftergst ?? this.amountaftergst
      ..deliverycharge = deliverycharge ?? this.deliverycharge
      ..grandtotal = grandtotal ?? this.grandtotal
      ..paymenttype = paymenttype ?? this.paymenttype
      ..transactionid = transactionid ?? this.transactionid
      ..paidamount = paidamount ?? this.paidamount
      ..status = status ?? this.status
      ..referenceid = referenceid ?? this.referenceid
      ..createddate = createddate ?? this.createddate
      ..lat = lat ?? this.lat
      ..long = long ?? this.long;
  }
}

OrderDetailsFoodlist $OrderDetailsFoodlistFromJson(Map<String, dynamic> json) {
  final OrderDetailsFoodlist orderDetailsFoodlist = OrderDetailsFoodlist();
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    orderDetailsFoodlist.foodid = foodid;
  }
  final int? qty = jsonConvert.convert<int>(json['qty']);
  if (qty != null) {
    orderDetailsFoodlist.qty = qty;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    orderDetailsFoodlist.foodname = foodname;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    orderDetailsFoodlist.type = type;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    orderDetailsFoodlist.preparationtime = preparationtime;
  }
  final double? price = jsonConvert.convert<double>(json['price']);
  if (price != null) {
    orderDetailsFoodlist.price = price;
  }
  return orderDetailsFoodlist;
}

Map<String, dynamic> $OrderDetailsFoodlistToJson(OrderDetailsFoodlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['foodid'] = entity.foodid;
  data['qty'] = entity.qty;
  data['foodname'] = entity.foodname;
  data['type'] = entity.type;
  data['preparationtime'] = entity.preparationtime;
  data['price'] = entity.price;
  return data;
}

extension OrderDetailsFoodlistExtension on OrderDetailsFoodlist {
  OrderDetailsFoodlist copyWith({
    String? foodid,
    int? qty,
    String? foodname,
    String? type,
    String? preparationtime,
    double? price,
  }) {
    return OrderDetailsFoodlist()
      ..foodid = foodid ?? this.foodid
      ..qty = qty ?? this.qty
      ..foodname = foodname ?? this.foodname
      ..type = type ?? this.type
      ..preparationtime = preparationtime ?? this.preparationtime
      ..price = price ?? this.price;
  }
}

OrderDetailsAddons $OrderDetailsAddonsFromJson(Map<String, dynamic> json) {
  final OrderDetailsAddons orderDetailsAddons = OrderDetailsAddons();
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    orderDetailsAddons.foodid = foodid;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    orderDetailsAddons.title = title;
  }
  return orderDetailsAddons;
}

Map<String, dynamic> $OrderDetailsAddonsToJson(OrderDetailsAddons entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['foodid'] = entity.foodid;
  data['title'] = entity.title;
  return data;
}

extension OrderDetailsAddonsExtension on OrderDetailsAddons {
  OrderDetailsAddons copyWith({
    String? foodid,
    String? title,
  }) {
    return OrderDetailsAddons()
      ..foodid = foodid ?? this.foodid
      ..title = title ?? this.title;
  }
}