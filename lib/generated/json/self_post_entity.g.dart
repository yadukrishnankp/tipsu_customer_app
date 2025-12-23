import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/self_post_entity.dart';

SelfPostEntity $SelfPostEntityFromJson(Map<String, dynamic> json) {
  final SelfPostEntity selfPostEntity = SelfPostEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    selfPostEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    selfPostEntity.message = message;
  }
  final List<SelfPostPostlist>? postlist = (json['postlist'] as List<dynamic>?)
      ?.map(
          (e) => jsonConvert.convert<SelfPostPostlist>(e) as SelfPostPostlist)
      .toList();
  if (postlist != null) {
    selfPostEntity.postlist = postlist;
  }
  final int? totalPages = jsonConvert.convert<int>(json['total_pages']);
  if (totalPages != null) {
    selfPostEntity.totalPages = totalPages;
  }
  final dynamic previouspage = json['previouspage'];
  if (previouspage != null) {
    selfPostEntity.previouspage = previouspage;
  }
  final dynamic nextpage = json['nextpage'];
  if (nextpage != null) {
    selfPostEntity.nextpage = nextpage;
  }
  return selfPostEntity;
}

Map<String, dynamic> $SelfPostEntityToJson(SelfPostEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['postlist'] = entity.postlist?.map((v) => v.toJson()).toList();
  data['total_pages'] = entity.totalPages;
  data['previouspage'] = entity.previouspage;
  data['nextpage'] = entity.nextpage;
  return data;
}

extension SelfPostEntityExtension on SelfPostEntity {
  SelfPostEntity copyWith({
    String? response,
    String? message,
    List<SelfPostPostlist>? postlist,
    int? totalPages,
    dynamic previouspage,
    dynamic nextpage,
  }) {
    return SelfPostEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..postlist = postlist ?? this.postlist
      ..totalPages = totalPages ?? this.totalPages
      ..previouspage = previouspage ?? this.previouspage
      ..nextpage = nextpage ?? this.nextpage;
  }
}

SelfPostPostlist $SelfPostPostlistFromJson(Map<String, dynamic> json) {
  final SelfPostPostlist selfPostPostlist = SelfPostPostlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    selfPostPostlist.id = id;
  }
  final String? videourl = jsonConvert.convert<String>(json['videourl']);
  if (videourl != null) {
    selfPostPostlist.videourl = videourl;
  }
  final String? thumbnailurl = jsonConvert.convert<String>(
      json['thumbnailurl']);
  if (thumbnailurl != null) {
    selfPostPostlist.thumbnailurl = thumbnailurl;
  }
  final String? generatedthumbnail = jsonConvert.convert<String>(
      json['generatedthumbnail']);
  if (generatedthumbnail != null) {
    selfPostPostlist.generatedthumbnail = generatedthumbnail;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    selfPostPostlist.title = title;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    selfPostPostlist.description = description;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    selfPostPostlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    selfPostPostlist.rloginid = rloginid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    selfPostPostlist.foodid = foodid;
  }
  final String? categoryid = jsonConvert.convert<String>(json['categoryid']);
  if (categoryid != null) {
    selfPostPostlist.categoryid = categoryid;
  }
  final String? userid = jsonConvert.convert<String>(json['userid']);
  if (userid != null) {
    selfPostPostlist.userid = userid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    selfPostPostlist.uloginid = uloginid;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    selfPostPostlist.status = status;
  }
  final String? reported = jsonConvert.convert<String>(json['reported']);
  if (reported != null) {
    selfPostPostlist.reported = reported;
  }
  final String? uplodedtime = jsonConvert.convert<String>(json['uplodedtime']);
  if (uplodedtime != null) {
    selfPostPostlist.uplodedtime = uplodedtime;
  }
  final String? uplodeddate = jsonConvert.convert<String>(json['uplodeddate']);
  if (uplodeddate != null) {
    selfPostPostlist.uplodeddate = uplodeddate;
  }
  final String? likescount = jsonConvert.convert<String>(json['likescount']);
  if (likescount != null) {
    selfPostPostlist.likescount = likescount;
  }
  final String? commentcount = jsonConvert.convert<String>(
      json['commentcount']);
  if (commentcount != null) {
    selfPostPostlist.commentcount = commentcount;
  }
  final String? viewerscount = jsonConvert.convert<String>(
      json['viewerscount']);
  if (viewerscount != null) {
    selfPostPostlist.viewerscount = viewerscount;
  }
  final String? hlsaspectratio = jsonConvert.convert<String>(
      json['hlsaspectratio']);
  if (hlsaspectratio != null) {
    selfPostPostlist.hlsaspectratio = hlsaspectratio;
  }
  final String? videoaspectratio = jsonConvert.convert<String>(
      json['videoaspectratio']);
  if (videoaspectratio != null) {
    selfPostPostlist.videoaspectratio = videoaspectratio;
  }
  final String? videowidth = jsonConvert.convert<String>(json['videowidth']);
  if (videowidth != null) {
    selfPostPostlist.videowidth = videowidth;
  }
  final String? videoheight = jsonConvert.convert<String>(json['videoheight']);
  if (videoheight != null) {
    selfPostPostlist.videoheight = videoheight;
  }
  final String? videosize = jsonConvert.convert<String>(json['videosize']);
  if (videosize != null) {
    selfPostPostlist.videosize = videosize;
  }
  final String? videofilter = jsonConvert.convert<String>(json['videofilter']);
  if (videofilter != null) {
    selfPostPostlist.videofilter = videofilter;
  }
  final String? long = jsonConvert.convert<String>(json['long']);
  if (long != null) {
    selfPostPostlist.long = long;
  }
  final String? lat = jsonConvert.convert<String>(json['lat']);
  if (lat != null) {
    selfPostPostlist.lat = lat;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    selfPostPostlist.createddate = createddate;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    selfPostPostlist.foodname = foodname;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    selfPostPostlist.price = price;
  }
  final String? foodstatus = jsonConvert.convert<String>(json['foodstatus']);
  if (foodstatus != null) {
    selfPostPostlist.foodstatus = foodstatus;
  }
  final String? foodorderstatus = jsonConvert.convert<String>(
      json['foodorderstatus']);
  if (foodorderstatus != null) {
    selfPostPostlist.foodorderstatus = foodorderstatus;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    selfPostPostlist.category = category;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    selfPostPostlist.categoryname = categoryname;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    selfPostPostlist.name = name;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    selfPostPostlist.profileurl = profileurl;
  }
  final String? restaurantname = jsonConvert.convert<String>(
      json['restaurantname']);
  if (restaurantname != null) {
    selfPostPostlist.restaurantname = restaurantname;
  }
  final String? restaurantprofileurl = jsonConvert.convert<String>(
      json['restaurantprofileurl']);
  if (restaurantprofileurl != null) {
    selfPostPostlist.restaurantprofileurl = restaurantprofileurl;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    selfPostPostlist.city = city;
  }
  final bool? liked = jsonConvert.convert<bool>(json['liked']);
  if (liked != null) {
    selfPostPostlist.liked = liked;
  }
  final bool? saved = jsonConvert.convert<bool>(json['saved']);
  if (saved != null) {
    selfPostPostlist.saved = saved;
  }
  return selfPostPostlist;
}

Map<String, dynamic> $SelfPostPostlistToJson(SelfPostPostlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['videourl'] = entity.videourl;
  data['thumbnailurl'] = entity.thumbnailurl;
  data['generatedthumbnail'] = entity.generatedthumbnail;
  data['title'] = entity.title;
  data['description'] = entity.description;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['foodid'] = entity.foodid;
  data['categoryid'] = entity.categoryid;
  data['userid'] = entity.userid;
  data['uloginid'] = entity.uloginid;
  data['status'] = entity.status;
  data['reported'] = entity.reported;
  data['uplodedtime'] = entity.uplodedtime;
  data['uplodeddate'] = entity.uplodeddate;
  data['likescount'] = entity.likescount;
  data['commentcount'] = entity.commentcount;
  data['viewerscount'] = entity.viewerscount;
  data['hlsaspectratio'] = entity.hlsaspectratio;
  data['videoaspectratio'] = entity.videoaspectratio;
  data['videowidth'] = entity.videowidth;
  data['videoheight'] = entity.videoheight;
  data['videosize'] = entity.videosize;
  data['videofilter'] = entity.videofilter;
  data['long'] = entity.long;
  data['lat'] = entity.lat;
  data['createddate'] = entity.createddate;
  data['foodname'] = entity.foodname;
  data['price'] = entity.price;
  data['foodstatus'] = entity.foodstatus;
  data['foodorderstatus'] = entity.foodorderstatus;
  data['category'] = entity.category;
  data['categoryname'] = entity.categoryname;
  data['name'] = entity.name;
  data['profileurl'] = entity.profileurl;
  data['restaurantname'] = entity.restaurantname;
  data['restaurantprofileurl'] = entity.restaurantprofileurl;
  data['city'] = entity.city;
  data['liked'] = entity.liked;
  data['saved'] = entity.saved;
  return data;
}

extension SelfPostPostlistExtension on SelfPostPostlist {
  SelfPostPostlist copyWith({
    int? id,
    String? videourl,
    String? thumbnailurl,
    String? generatedthumbnail,
    String? title,
    String? description,
    String? rid,
    String? rloginid,
    String? foodid,
    String? categoryid,
    String? userid,
    String? uloginid,
    String? status,
    String? reported,
    String? uplodedtime,
    String? uplodeddate,
    String? likescount,
    String? commentcount,
    String? viewerscount,
    String? hlsaspectratio,
    String? videoaspectratio,
    String? videowidth,
    String? videoheight,
    String? videosize,
    String? videofilter,
    String? long,
    String? lat,
    String? createddate,
    String? foodname,
    String? price,
    String? foodstatus,
    String? foodorderstatus,
    String? category,
    String? categoryname,
    String? name,
    String? profileurl,
    String? restaurantname,
    String? restaurantprofileurl,
    String? city,
    bool? liked,
    bool? saved,
  }) {
    return SelfPostPostlist()
      ..id = id ?? this.id
      ..videourl = videourl ?? this.videourl
      ..thumbnailurl = thumbnailurl ?? this.thumbnailurl
      ..generatedthumbnail = generatedthumbnail ?? this.generatedthumbnail
      ..title = title ?? this.title
      ..description = description ?? this.description
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..foodid = foodid ?? this.foodid
      ..categoryid = categoryid ?? this.categoryid
      ..userid = userid ?? this.userid
      ..uloginid = uloginid ?? this.uloginid
      ..status = status ?? this.status
      ..reported = reported ?? this.reported
      ..uplodedtime = uplodedtime ?? this.uplodedtime
      ..uplodeddate = uplodeddate ?? this.uplodeddate
      ..likescount = likescount ?? this.likescount
      ..commentcount = commentcount ?? this.commentcount
      ..viewerscount = viewerscount ?? this.viewerscount
      ..hlsaspectratio = hlsaspectratio ?? this.hlsaspectratio
      ..videoaspectratio = videoaspectratio ?? this.videoaspectratio
      ..videowidth = videowidth ?? this.videowidth
      ..videoheight = videoheight ?? this.videoheight
      ..videosize = videosize ?? this.videosize
      ..videofilter = videofilter ?? this.videofilter
      ..long = long ?? this.long
      ..lat = lat ?? this.lat
      ..createddate = createddate ?? this.createddate
      ..foodname = foodname ?? this.foodname
      ..price = price ?? this.price
      ..foodstatus = foodstatus ?? this.foodstatus
      ..foodorderstatus = foodorderstatus ?? this.foodorderstatus
      ..category = category ?? this.category
      ..categoryname = categoryname ?? this.categoryname
      ..name = name ?? this.name
      ..profileurl = profileurl ?? this.profileurl
      ..restaurantname = restaurantname ?? this.restaurantname
      ..restaurantprofileurl = restaurantprofileurl ?? this.restaurantprofileurl
      ..city = city ?? this.city
      ..liked = liked ?? this.liked
      ..saved = saved ?? this.saved;
  }
}