import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_cart_entity.dart';

GetCartEntity $GetCartEntityFromJson(Map<String, dynamic> json) {
  final GetCartEntity getCartEntity = GetCartEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getCartEntity.response = response;
  }
  final List<GetCartCartlist>? cartlist = (json['cartlist'] as List<dynamic>?)
      ?.map(
          (e) => jsonConvert.convert<GetCartCartlist>(e) as GetCartCartlist)
      .toList();
  if (cartlist != null) {
    getCartEntity.cartlist = cartlist;
  }
  final List<
      GetCartRestaurantdetails>? restaurantdetails = (json['restaurantdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetCartRestaurantdetails>(
          e) as GetCartRestaurantdetails).toList();
  if (restaurantdetails != null) {
    getCartEntity.restaurantdetails = restaurantdetails;
  }
  final List<GetCartDeliverylist>? deliverylist = (json['deliverylist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetCartDeliverylist>(e) as GetCartDeliverylist)
      .toList();
  if (deliverylist != null) {
    getCartEntity.deliverylist = deliverylist;
  }
  final String? code = jsonConvert.convert<String>(json['code']);
  if (code != null) {
    getCartEntity.code = code;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getCartEntity.message = message;
  }
  final String? details = jsonConvert.convert<String>(json['details']);
  if (details != null) {
    getCartEntity.details = details;
  }
  return getCartEntity;
}

Map<String, dynamic> $GetCartEntityToJson(GetCartEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['cartlist'] = entity.cartlist?.map((v) => v.toJson()).toList();
  data['restaurantdetails'] =
      entity.restaurantdetails?.map((v) => v.toJson()).toList();
  data['deliverylist'] = entity.deliverylist?.map((v) => v.toJson()).toList();
  data['code'] = entity.code;
  data['message'] = entity.message;
  data['details'] = entity.details;
  return data;
}

extension GetCartEntityExtension on GetCartEntity {
  GetCartEntity copyWith({
    String? response,
    List<GetCartCartlist>? cartlist,
    List<GetCartRestaurantdetails>? restaurantdetails,
    List<GetCartDeliverylist>? deliverylist,
    String? code,
    String? message,
    String? details,
  }) {
    return GetCartEntity()
      ..response = response ?? this.response
      ..cartlist = cartlist ?? this.cartlist
      ..restaurantdetails = restaurantdetails ?? this.restaurantdetails
      ..deliverylist = deliverylist ?? this.deliverylist
      ..code = code ?? this.code
      ..message = message ?? this.message
      ..details = details ?? this.details;
  }
}

GetCartCartlist $GetCartCartlistFromJson(Map<String, dynamic> json) {
  final GetCartCartlist getCartCartlist = GetCartCartlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCartCartlist.id = id;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getCartCartlist.uloginid = uloginid;
  }
  final String? uid = jsonConvert.convert<String>(json['uid']);
  if (uid != null) {
    getCartCartlist.uid = uid;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getCartCartlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getCartCartlist.rloginid = rloginid;
  }
  final int? foodid = jsonConvert.convert<int>(json['foodid']);
  if (foodid != null) {
    getCartCartlist.foodid = foodid;
  }
  final String? postid = jsonConvert.convert<String>(json['postid']);
  if (postid != null) {
    getCartCartlist.postid = postid;
  }
  final String? qty = jsonConvert.convert<String>(json['qty']);
  if (qty != null) {
    getCartCartlist.qty = qty;
  }
  final String? total = jsonConvert.convert<String>(json['total']);
  if (total != null) {
    getCartCartlist.total = total;
  }
  final dynamic grandtotal = json['grandtotal'];
  if (grandtotal != null) {
    getCartCartlist.grandtotal = grandtotal;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getCartCartlist.status = status;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getCartCartlist.createddate = createddate;
  }
  final String? isaddons = jsonConvert.convert<String>(json['isaddons']);
  if (isaddons != null) {
    getCartCartlist.isaddons = isaddons;
  }
  final String? isqty = jsonConvert.convert<String>(json['isqty']);
  if (isqty != null) {
    getCartCartlist.isqty = isqty;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getCartCartlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getCartCartlist.category = category;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getCartCartlist.gst = gst;
  }
  final String? packaging = jsonConvert.convert<String>(json['packaging']);
  if (packaging != null) {
    getCartCartlist.packaging = packaging;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    getCartCartlist.preparationtime = preparationtime;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getCartCartlist.imageurl = imageurl;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getCartCartlist.price = price;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getCartCartlist.type = type;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    getCartCartlist.categoryname = categoryname;
  }
  final String? qtyid = jsonConvert.convert<String>(json['qtyid']);
  if (qtyid != null) {
    getCartCartlist.qtyid = qtyid;
  }
  final String? qtyname = jsonConvert.convert<String>(json['qtyname']);
  if (qtyname != null) {
    getCartCartlist.qtyname = qtyname;
  }
  final String? qtytype = jsonConvert.convert<String>(json['qtytype']);
  if (qtytype != null) {
    getCartCartlist.qtytype = qtytype;
  }
  final String? qtyadditionalprice = jsonConvert.convert<String>(
      json['qtyadditionalprice']);
  if (qtyadditionalprice != null) {
    getCartCartlist.qtyadditionalprice = qtyadditionalprice;
  }
  final String? addons = jsonConvert.convert<String>(json['addons']);
  if (addons != null) {
    getCartCartlist.addons = addons;
  }
  final double? addonstotal = jsonConvert.convert<double>(json['addonstotal']);
  if (addonstotal != null) {
    getCartCartlist.addonstotal = addonstotal;
  }
  final String? offerid = jsonConvert.convert<String>(json['offerid']);
  if (offerid != null) {
    getCartCartlist.offerid = offerid;
  }
  final String? offertype = jsonConvert.convert<String>(json['offertype']);
  if (offertype != null) {
    getCartCartlist.offertype = offertype;
  }
  final String? flatamount = jsonConvert.convert<String>(json['flatamount']);
  if (flatamount != null) {
    getCartCartlist.flatamount = flatamount;
  }
  final String? flatid = jsonConvert.convert<String>(json['flatid']);
  if (flatid != null) {
    getCartCartlist.flatid = flatid;
  }
  final String? flatquantity = jsonConvert.convert<String>(json['flatquantity']);
  if (flatquantity != null) {
    getCartCartlist.flatquantity = flatquantity;
  }
  final String? buyid = jsonConvert.convert<String>(json['buyid']);
  if (buyid != null) {
    getCartCartlist.buyid = buyid;
  }
  final String? buyquantity = jsonConvert.convert<String>(json['buyquantity']);
  if (buyquantity != null) {
    getCartCartlist.buyquantity = buyquantity;
  }
  final String? discountid = jsonConvert.convert<String>(json['discountid']);
  if (discountid != null) {
    getCartCartlist.discountid = discountid;
  }
  final String? discountpercentage = jsonConvert.convert<String>(json['discountpercentage']);
  if (discountpercentage != null) {
    getCartCartlist.discountpercentage = discountpercentage;
  }
  final String? minordervalue = jsonConvert.convert<String>(json['minordervalue']);
  if (minordervalue != null) {
    getCartCartlist.minordervalue = minordervalue;
  }
  return getCartCartlist;
}

Map<String, dynamic> $GetCartCartlistToJson(GetCartCartlist entity) {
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
  data['foodname'] = entity.foodname;
  data['category'] = entity.category;
  data['gst'] = entity.gst;
  data['packaging'] = entity.packaging;
  data['preparationtime'] = entity.preparationtime;
  data['imageurl'] = entity.imageurl;
  data['price'] = entity.price;
  data['type'] = entity.type;
  data['categoryname'] = entity.categoryname;
  data['qtyid'] = entity.qtyid;
  data['qtyname'] = entity.qtyname;
  data['qtytype'] = entity.qtytype;
  data['qtyadditionalprice'] = entity.qtyadditionalprice;
  data['addons'] = entity.addons;
  data['addonstotal'] = entity.addonstotal;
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

extension GetCartCartlistExtension on GetCartCartlist {
  GetCartCartlist copyWith({
    int? id,
    String? uloginid,
    String? uid,
    String? rid,
    String? rloginid,
    int? foodid,
    String? postid,
    String? qty,
    String? total,
    dynamic grandtotal,
    String? status,
    String? createddate,
    String? isaddons,
    String? isqty,
    String? foodname,
    String? category,
    String? gst,
    String? packaging,
    String? preparationtime,
    String? imageurl,
    String? price,
    String? type,
    String? categoryname,
    String? qtyid,
    String? qtyname,
    String? qtytype,
    String? qtyadditionalprice,
    String? addons,
    double? addonstotal,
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
    return GetCartCartlist()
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
      ..foodname = foodname ?? this.foodname
      ..category = category ?? this.category
      ..gst = gst ?? this.gst
      ..packaging = packaging ?? this.packaging
      ..preparationtime = preparationtime ?? this.preparationtime
      ..imageurl = imageurl ?? this.imageurl
      ..price = price ?? this.price
      ..type = type ?? this.type
      ..categoryname = categoryname ?? this.categoryname
      ..qtyid = qtyid ?? this.qtyid
      ..qtyname = qtyname ?? this.qtyname
      ..qtytype = qtytype ?? this.qtytype
      ..qtyadditionalprice = qtyadditionalprice ?? this.qtyadditionalprice
      ..addons = addons ?? this.addons
      ..addonstotal = addonstotal ?? this.addonstotal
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

GetCartRestaurantdetails $GetCartRestaurantdetailsFromJson(
    Map<String, dynamic> json) {
  final GetCartRestaurantdetails getCartRestaurantdetails = GetCartRestaurantdetails();
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getCartRestaurantdetails.rloginid = rloginid;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getCartRestaurantdetails.rid = rid;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    getCartRestaurantdetails.profileurl = profileurl;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getCartRestaurantdetails.profilename = profilename;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getCartRestaurantdetails.city = city;
  }
  return getCartRestaurantdetails;
}

Map<String, dynamic> $GetCartRestaurantdetailsToJson(
    GetCartRestaurantdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['rloginid'] = entity.rloginid;
  data['rid'] = entity.rid;
  data['profileurl'] = entity.profileurl;
  data['profilename'] = entity.profilename;
  data['city'] = entity.city;
  return data;
}

extension GetCartRestaurantdetailsExtension on GetCartRestaurantdetails {
  GetCartRestaurantdetails copyWith({
    String? rloginid,
    String? rid,
    String? profileurl,
    String? profilename,
    String? city,
  }) {
    return GetCartRestaurantdetails()
      ..rloginid = rloginid ?? this.rloginid
      ..rid = rid ?? this.rid
      ..profileurl = profileurl ?? this.profileurl
      ..profilename = profilename ?? this.profilename
      ..city = city ?? this.city;
  }
}

GetCartDeliverylist $GetCartDeliverylistFromJson(Map<String, dynamic> json) {
  final GetCartDeliverylist getCartDeliverylist = GetCartDeliverylist();
  final int? estimatedPrice = jsonConvert.convert<int>(json['estimated_price']);
  if (estimatedPrice != null) {
    getCartDeliverylist.estimatedPrice = estimatedPrice;
  }
  final double? distance = jsonConvert.convert<double>(json['distance']);
  if (distance != null) {
    getCartDeliverylist.distance = distance;
  }
  final int? deliveryCharge = jsonConvert.convert<int>(json['delivery_charge']);
  if (deliveryCharge != null) {
    getCartDeliverylist.deliveryCharge = deliveryCharge;
  }
  final int? baseDeliveryCharge = jsonConvert.convert<int>(
      json['base_delivery_charge']);
  if (baseDeliveryCharge != null) {
    getCartDeliverylist.baseDeliveryCharge = baseDeliveryCharge;
  }
  final int? pickup = jsonConvert.convert<int>(json['pickup']);
  if (pickup != null) {
    getCartDeliverylist.pickup = pickup;
  }
  final int? dropoff = jsonConvert.convert<int>(json['dropoff']);
  if (dropoff != null) {
    getCartDeliverylist.dropoff = dropoff;
  }
  final GetCartDeliverylistDeliveryChargeBreakup? deliveryChargeBreakup = jsonConvert
      .convert<GetCartDeliverylistDeliveryChargeBreakup>(
      json['delivery_charge_breakup']);
  if (deliveryChargeBreakup != null) {
    getCartDeliverylist.deliveryChargeBreakup = deliveryChargeBreakup;
  }
  final String? pickupreferenceid = jsonConvert.convert<String>(
      json['pickupreferenceid']);
  if (pickupreferenceid != null) {
    getCartDeliverylist.pickupreferenceid = pickupreferenceid;
  }
  final String? dropreferenceid = jsonConvert.convert<String>(
      json['dropreferenceid']);
  if (dropreferenceid != null) {
    getCartDeliverylist.dropreferenceid = dropreferenceid;
  }
  return getCartDeliverylist;
}

Map<String, dynamic> $GetCartDeliverylistToJson(GetCartDeliverylist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['estimated_price'] = entity.estimatedPrice;
  data['distance'] = entity.distance;
  data['delivery_charge'] = entity.deliveryCharge;
  data['base_delivery_charge'] = entity.baseDeliveryCharge;
  data['pickup'] = entity.pickup;
  data['dropoff'] = entity.dropoff;
  data['delivery_charge_breakup'] = entity.deliveryChargeBreakup?.toJson();
  data['pickupreferenceid'] = entity.pickupreferenceid;
  data['dropreferenceid'] = entity.dropreferenceid;
  return data;
}

extension GetCartDeliverylistExtension on GetCartDeliverylist {
  GetCartDeliverylist copyWith({
    int? estimatedPrice,
    double? distance,
    int? deliveryCharge,
    int? baseDeliveryCharge,
    int? pickup,
    int? dropoff,
    GetCartDeliverylistDeliveryChargeBreakup? deliveryChargeBreakup,
    String? pickupreferenceid,
    String? dropreferenceid,
  }) {
    return GetCartDeliverylist()
      ..estimatedPrice = estimatedPrice ?? this.estimatedPrice
      ..distance = distance ?? this.distance
      ..deliveryCharge = deliveryCharge ?? this.deliveryCharge
      ..baseDeliveryCharge = baseDeliveryCharge ?? this.baseDeliveryCharge
      ..pickup = pickup ?? this.pickup
      ..dropoff = dropoff ?? this.dropoff
      ..deliveryChargeBreakup = deliveryChargeBreakup ??
          this.deliveryChargeBreakup
      ..pickupreferenceid = pickupreferenceid ?? this.pickupreferenceid
      ..dropreferenceid = dropreferenceid ?? this.dropreferenceid;
  }
}

GetCartDeliverylistDeliveryChargeBreakup $GetCartDeliverylistDeliveryChargeBreakupFromJson(
    Map<String, dynamic> json) {
  final GetCartDeliverylistDeliveryChargeBreakup getCartDeliverylistDeliveryChargeBreakup = GetCartDeliverylistDeliveryChargeBreakup();
  final int? baseDeliveryCharge = jsonConvert.convert<int>(
      json['base_delivery_charge']);
  if (baseDeliveryCharge != null) {
    getCartDeliverylistDeliveryChargeBreakup.baseDeliveryCharge =
        baseDeliveryCharge;
  }
  final int? totalGstAmount = jsonConvert.convert<int>(
      json['total_gst_amount']);
  if (totalGstAmount != null) {
    getCartDeliverylistDeliveryChargeBreakup.totalGstAmount = totalGstAmount;
  }
  final GetCartDeliverylistDeliveryChargeBreakupGstBreakup? gstBreakup = jsonConvert
      .convert<GetCartDeliverylistDeliveryChargeBreakupGstBreakup>(
      json['gst_breakup']);
  if (gstBreakup != null) {
    getCartDeliverylistDeliveryChargeBreakup.gstBreakup = gstBreakup;
  }
  final int? surge = jsonConvert.convert<int>(json['surge']);
  if (surge != null) {
    getCartDeliverylistDeliveryChargeBreakup.surge = surge;
  }
  final double? surgeMultiplier = jsonConvert.convert<double>(
      json['surge_multiplier']);
  if (surgeMultiplier != null) {
    getCartDeliverylistDeliveryChargeBreakup.surgeMultiplier = surgeMultiplier;
  }
  final int? multiDropPrice = jsonConvert.convert<int>(
      json['multi_drop_price']);
  if (multiDropPrice != null) {
    getCartDeliverylistDeliveryChargeBreakup.multiDropPrice = multiDropPrice;
  }
  final int? multiDropPricePerDrop = jsonConvert.convert<int>(
      json['multi_drop_price_per_drop']);
  if (multiDropPricePerDrop != null) {
    getCartDeliverylistDeliveryChargeBreakup.multiDropPricePerDrop =
        multiDropPricePerDrop;
  }
  final int? rainSurchargePrice = jsonConvert.convert<int>(
      json['rain_surcharge_price']);
  if (rainSurchargePrice != null) {
    getCartDeliverylistDeliveryChargeBreakup.rainSurchargePrice =
        rainSurchargePrice;
  }
  return getCartDeliverylistDeliveryChargeBreakup;
}

Map<String, dynamic> $GetCartDeliverylistDeliveryChargeBreakupToJson(
    GetCartDeliverylistDeliveryChargeBreakup entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['base_delivery_charge'] = entity.baseDeliveryCharge;
  data['total_gst_amount'] = entity.totalGstAmount;
  data['gst_breakup'] = entity.gstBreakup?.toJson();
  data['surge'] = entity.surge;
  data['surge_multiplier'] = entity.surgeMultiplier;
  data['multi_drop_price'] = entity.multiDropPrice;
  data['multi_drop_price_per_drop'] = entity.multiDropPricePerDrop;
  data['rain_surcharge_price'] = entity.rainSurchargePrice;
  return data;
}

extension GetCartDeliverylistDeliveryChargeBreakupExtension on GetCartDeliverylistDeliveryChargeBreakup {
  GetCartDeliverylistDeliveryChargeBreakup copyWith({
    int? baseDeliveryCharge,
    int? totalGstAmount,
    GetCartDeliverylistDeliveryChargeBreakupGstBreakup? gstBreakup,
    int? surge,
    double? surgeMultiplier,
    int? multiDropPrice,
    int? multiDropPricePerDrop,
    int? rainSurchargePrice,
  }) {
    return GetCartDeliverylistDeliveryChargeBreakup()
      ..baseDeliveryCharge = baseDeliveryCharge ?? this.baseDeliveryCharge
      ..totalGstAmount = totalGstAmount ?? this.totalGstAmount
      ..gstBreakup = gstBreakup ?? this.gstBreakup
      ..surge = surge ?? this.surge
      ..surgeMultiplier = surgeMultiplier ?? this.surgeMultiplier
      ..multiDropPrice = multiDropPrice ?? this.multiDropPrice
      ..multiDropPricePerDrop = multiDropPricePerDrop ??
          this.multiDropPricePerDrop
      ..rainSurchargePrice = rainSurchargePrice ?? this.rainSurchargePrice;
  }
}

GetCartDeliverylistDeliveryChargeBreakupGstBreakup $GetCartDeliverylistDeliveryChargeBreakupGstBreakupFromJson(
    Map<String, dynamic> json) {
  final GetCartDeliverylistDeliveryChargeBreakupGstBreakup getCartDeliverylistDeliveryChargeBreakupGstBreakup = GetCartDeliverylistDeliveryChargeBreakupGstBreakup();
  final double? cgst = jsonConvert.convert<double>(json['cgst']);
  if (cgst != null) {
    getCartDeliverylistDeliveryChargeBreakupGstBreakup.cgst = cgst;
  }
  final double? sgst = jsonConvert.convert<double>(json['sgst']);
  if (sgst != null) {
    getCartDeliverylistDeliveryChargeBreakupGstBreakup.sgst = sgst;
  }
  final int? igst = jsonConvert.convert<int>(json['igst']);
  if (igst != null) {
    getCartDeliverylistDeliveryChargeBreakupGstBreakup.igst = igst;
  }
  final double? roundOff = jsonConvert.convert<double>(json['round_off']);
  if (roundOff != null) {
    getCartDeliverylistDeliveryChargeBreakupGstBreakup.roundOff = roundOff;
  }
  final int? cgstPercentage = jsonConvert.convert<int>(json['cgst_percentage']);
  if (cgstPercentage != null) {
    getCartDeliverylistDeliveryChargeBreakupGstBreakup.cgstPercentage =
        cgstPercentage;
  }
  final int? sgstPercentage = jsonConvert.convert<int>(json['sgst_percentage']);
  if (sgstPercentage != null) {
    getCartDeliverylistDeliveryChargeBreakupGstBreakup.sgstPercentage =
        sgstPercentage;
  }
  final int? igstPercentage = jsonConvert.convert<int>(json['igst_percentage']);
  if (igstPercentage != null) {
    getCartDeliverylistDeliveryChargeBreakupGstBreakup.igstPercentage =
        igstPercentage;
  }
  return getCartDeliverylistDeliveryChargeBreakupGstBreakup;
}

Map<String, dynamic> $GetCartDeliverylistDeliveryChargeBreakupGstBreakupToJson(
    GetCartDeliverylistDeliveryChargeBreakupGstBreakup entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['cgst'] = entity.cgst;
  data['sgst'] = entity.sgst;
  data['igst'] = entity.igst;
  data['round_off'] = entity.roundOff;
  data['cgst_percentage'] = entity.cgstPercentage;
  data['sgst_percentage'] = entity.sgstPercentage;
  data['igst_percentage'] = entity.igstPercentage;
  return data;
}

extension GetCartDeliverylistDeliveryChargeBreakupGstBreakupExtension on GetCartDeliverylistDeliveryChargeBreakupGstBreakup {
  GetCartDeliverylistDeliveryChargeBreakupGstBreakup copyWith({
    double? cgst,
    double? sgst,
    int? igst,
    double? roundOff,
    int? cgstPercentage,
    int? sgstPercentage,
    int? igstPercentage,
  }) {
    return GetCartDeliverylistDeliveryChargeBreakupGstBreakup()
      ..cgst = cgst ?? this.cgst
      ..sgst = sgst ?? this.sgst
      ..igst = igst ?? this.igst
      ..roundOff = roundOff ?? this.roundOff
      ..cgstPercentage = cgstPercentage ?? this.cgstPercentage
      ..sgstPercentage = sgstPercentage ?? this.sgstPercentage
      ..igstPercentage = igstPercentage ?? this.igstPercentage;
  }
}