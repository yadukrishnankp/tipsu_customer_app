import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_post_list_entity.dart';

GetPostListEntity $GetPostListEntityFromJson(Map<String, dynamic> json) {
  final GetPostListEntity getPostListEntity = GetPostListEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getPostListEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getPostListEntity.message = message;
  }
  final List<GetPostListPostlist>? postlist = (json['postlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetPostListPostlist>(e) as GetPostListPostlist)
      .toList();
  if (postlist != null) {
    getPostListEntity.postlist = postlist;
  }
  final int? totalPages = jsonConvert.convert<int>(json['total_pages']);
  if (totalPages != null) {
    getPostListEntity.totalPages = totalPages;
  }
  final dynamic previouspage = json['previouspage'];
  if (previouspage != null) {
    getPostListEntity.previouspage = previouspage;
  }
  final int? nextpage = jsonConvert.convert<int>(json['nextpage']);
  if (nextpage != null) {
    getPostListEntity.nextpage = nextpage;
  }
  return getPostListEntity;
}

Map<String, dynamic> $GetPostListEntityToJson(GetPostListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['postlist'] = entity.postlist?.map((v) => v.toJson()).toList();
  data['total_pages'] = entity.totalPages;
  data['previouspage'] = entity.previouspage;
  data['nextpage'] = entity.nextpage;
  return data;
}

extension GetPostListEntityExtension on GetPostListEntity {
  GetPostListEntity copyWith({
    String? response,
    String? message,
    List<GetPostListPostlist>? postlist,
    int? totalPages,
    dynamic previouspage,
    int? nextpage,
  }) {
    return GetPostListEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..postlist = postlist ?? this.postlist
      ..totalPages = totalPages ?? this.totalPages
      ..previouspage = previouspage ?? this.previouspage
      ..nextpage = nextpage ?? this.nextpage;
  }
}

GetPostListPostlist $GetPostListPostlistFromJson(Map<String, dynamic> json) {
  final GetPostListPostlist getPostListPostlist = GetPostListPostlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getPostListPostlist.id = id;
  }
  final String? videourl = jsonConvert.convert<String>(json['videourl']);
  if (videourl != null) {
    getPostListPostlist.videourl = videourl;
  }
  final String? thumbnailurl = jsonConvert.convert<String>(
      json['thumbnailurl']);
  if (thumbnailurl != null) {
    getPostListPostlist.thumbnailurl = thumbnailurl;
  }
  final String? generatedthumbnail = jsonConvert.convert<String>(
      json['generatedthumbnail']);
  if (generatedthumbnail != null) {
    getPostListPostlist.generatedthumbnail = generatedthumbnail;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getPostListPostlist.title = title;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    getPostListPostlist.description = description;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getPostListPostlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getPostListPostlist.rloginid = rloginid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getPostListPostlist.foodid = foodid;
  }
  final String? categoryid = jsonConvert.convert<String>(json['categoryid']);
  if (categoryid != null) {
    getPostListPostlist.categoryid = categoryid;
  }
  final String? userid = jsonConvert.convert<String>(json['userid']);
  if (userid != null) {
    getPostListPostlist.userid = userid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getPostListPostlist.uloginid = uloginid;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getPostListPostlist.status = status;
  }
  final String? reported = jsonConvert.convert<String>(json['reported']);
  if (reported != null) {
    getPostListPostlist.reported = reported;
  }
  final String? uplodedtime = jsonConvert.convert<String>(json['uplodedtime']);
  if (uplodedtime != null) {
    getPostListPostlist.uplodedtime = uplodedtime;
  }
  final String? uplodeddate = jsonConvert.convert<String>(json['uplodeddate']);
  if (uplodeddate != null) {
    getPostListPostlist.uplodeddate = uplodeddate;
  }
  final String? likescount = jsonConvert.convert<String>(json['likescount']);
  if (likescount != null) {
    getPostListPostlist.likescount = likescount;
  }
  final String? commentcount = jsonConvert.convert<String>(
      json['commentcount']);
  if (commentcount != null) {
    getPostListPostlist.commentcount = commentcount;
  }
  final String? viewerscount = jsonConvert.convert<String>(
      json['viewerscount']);
  if (viewerscount != null) {
    getPostListPostlist.viewerscount = viewerscount;
  }
  final String? hlsaspectratio = jsonConvert.convert<String>(
      json['hlsaspectratio']);
  if (hlsaspectratio != null) {
    getPostListPostlist.hlsaspectratio = hlsaspectratio;
  }
  final String? videoaspectratio = jsonConvert.convert<String>(
      json['videoaspectratio']);
  if (videoaspectratio != null) {
    getPostListPostlist.videoaspectratio = videoaspectratio;
  }
  final String? videowidth = jsonConvert.convert<String>(json['videowidth']);
  if (videowidth != null) {
    getPostListPostlist.videowidth = videowidth;
  }
  final String? videoheight = jsonConvert.convert<String>(json['videoheight']);
  if (videoheight != null) {
    getPostListPostlist.videoheight = videoheight;
  }
  final String? videosize = jsonConvert.convert<String>(json['videosize']);
  if (videosize != null) {
    getPostListPostlist.videosize = videosize;
  }
  final String? videofilter = jsonConvert.convert<String>(json['videofilter']);
  if (videofilter != null) {
    getPostListPostlist.videofilter = videofilter;
  }
  final String? long = jsonConvert.convert<String>(json['long']);
  if (long != null) {
    getPostListPostlist.long = long;
  }
  final String? lat = jsonConvert.convert<String>(json['lat']);
  if (lat != null) {
    getPostListPostlist.lat = lat;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getPostListPostlist.createddate = createddate;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getPostListPostlist.foodname = foodname;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getPostListPostlist.price = price;
  }
  final String? foodstatus = jsonConvert.convert<String>(json['foodstatus']);
  if (foodstatus != null) {
    getPostListPostlist.foodstatus = foodstatus;
  }
  final String? foodorderstatus = jsonConvert.convert<String>(
      json['foodorderstatus']);
  if (foodorderstatus != null) {
    getPostListPostlist.foodorderstatus = foodorderstatus;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getPostListPostlist.category = category;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    getPostListPostlist.categoryname = categoryname;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    getPostListPostlist.name = name;
  }
  final dynamic profileurl = json['profileurl'];
  if (profileurl != null) {
    getPostListPostlist.profileurl = profileurl;
  }
  final String? restaurantname = jsonConvert.convert<String>(
      json['restaurantname']);
  if (restaurantname != null) {
    getPostListPostlist.restaurantname = restaurantname;
  }
  final String? restaurantprofileurl = jsonConvert.convert<String>(
      json['restaurantprofileurl']);
  if (restaurantprofileurl != null) {
    getPostListPostlist.restaurantprofileurl = restaurantprofileurl;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getPostListPostlist.city = city;
  }
  final bool? liked = jsonConvert.convert<bool>(json['liked']);
  if (liked != null) {
    getPostListPostlist.liked = liked;
  }
  final bool? saved = jsonConvert.convert<bool>(json['saved']);
  if (saved != null) {
    getPostListPostlist.saved = saved;
  }
  return getPostListPostlist;
}

Map<String, dynamic> $GetPostListPostlistToJson(GetPostListPostlist entity) {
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

extension GetPostListPostlistExtension on GetPostListPostlist {
  GetPostListPostlist copyWith({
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
    dynamic profileurl,
    String? restaurantname,
    String? restaurantprofileurl,
    String? city,
    bool? liked,
    bool? saved,
  }) {
    return GetPostListPostlist()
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