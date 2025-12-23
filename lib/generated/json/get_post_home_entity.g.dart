import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_post_home_entity.dart';

GetPostHomeEntity $GetPostHomeEntityFromJson(Map<String, dynamic> json) {
  final GetPostHomeEntity getPostHomeEntity = GetPostHomeEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getPostHomeEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getPostHomeEntity.message = message;
  }
  final List<GetPostHomePostlist>? postlist = (json['postlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetPostHomePostlist>(e) as GetPostHomePostlist)
      .toList();
  if (postlist != null) {
    getPostHomeEntity.postlist = postlist;
  }
  final int? totalPages = jsonConvert.convert<int>(json['total_pages']);
  if (totalPages != null) {
    getPostHomeEntity.totalPages = totalPages;
  }
  final dynamic previouspage = json['previouspage'];
  if (previouspage != null) {
    getPostHomeEntity.previouspage = previouspage;
  }
  final int? nextpage = jsonConvert.convert<int>(json['nextpage']);
  if (nextpage != null) {
    getPostHomeEntity.nextpage = nextpage;
  }
  return getPostHomeEntity;
}

Map<String, dynamic> $GetPostHomeEntityToJson(GetPostHomeEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['postlist'] = entity.postlist?.map((v) => v.toJson()).toList();
  data['total_pages'] = entity.totalPages;
  data['previouspage'] = entity.previouspage;
  data['nextpage'] = entity.nextpage;
  return data;
}

extension GetPostHomeEntityExtension on GetPostHomeEntity {
  GetPostHomeEntity copyWith({
    String? response,
    String? message,
    List<GetPostHomePostlist>? postlist,
    int? totalPages,
    dynamic previouspage,
    int? nextpage,
  }) {
    return GetPostHomeEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..postlist = postlist ?? this.postlist
      ..totalPages = totalPages ?? this.totalPages
      ..previouspage = previouspage ?? this.previouspage
      ..nextpage = nextpage ?? this.nextpage;
  }
}

GetPostHomePostlist $GetPostHomePostlistFromJson(Map<String, dynamic> json) {
  final GetPostHomePostlist getPostHomePostlist = GetPostHomePostlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getPostHomePostlist.id = id;
  }
  final String? videourl = jsonConvert.convert<String>(json['videourl']);
  if (videourl != null) {
    getPostHomePostlist.videourl = videourl;
  }
  final String? thumbnailurl = jsonConvert.convert<String>(
      json['thumbnailurl']);
  if (thumbnailurl != null) {
    getPostHomePostlist.thumbnailurl = thumbnailurl;
  }
  final String? generatedthumbnail = jsonConvert.convert<String>(
      json['generatedthumbnail']);
  if (generatedthumbnail != null) {
    getPostHomePostlist.generatedthumbnail = generatedthumbnail;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getPostHomePostlist.title = title;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    getPostHomePostlist.description = description;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getPostHomePostlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getPostHomePostlist.rloginid = rloginid;
  }
  final String? foodid = jsonConvert.convert<String>(json['foodid']);
  if (foodid != null) {
    getPostHomePostlist.foodid = foodid;
  }
  final String? categoryid = jsonConvert.convert<String>(json['categoryid']);
  if (categoryid != null) {
    getPostHomePostlist.categoryid = categoryid;
  }
  final String? userid = jsonConvert.convert<String>(json['userid']);
  if (userid != null) {
    getPostHomePostlist.userid = userid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getPostHomePostlist.uloginid = uloginid;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getPostHomePostlist.status = status;
  }
  final String? reported = jsonConvert.convert<String>(json['reported']);
  if (reported != null) {
    getPostHomePostlist.reported = reported;
  }
  final String? uplodedtime = jsonConvert.convert<String>(json['uplodedtime']);
  if (uplodedtime != null) {
    getPostHomePostlist.uplodedtime = uplodedtime;
  }
  final String? uplodeddate = jsonConvert.convert<String>(json['uplodeddate']);
  if (uplodeddate != null) {
    getPostHomePostlist.uplodeddate = uplodeddate;
  }
  final String? likescount = jsonConvert.convert<String>(json['likescount']);
  if (likescount != null) {
    getPostHomePostlist.likescount = likescount;
  }
  final String? commentcount = jsonConvert.convert<String>(
      json['commentcount']);
  if (commentcount != null) {
    getPostHomePostlist.commentcount = commentcount;
  }
  final String? viewerscount = jsonConvert.convert<String>(
      json['viewerscount']);
  if (viewerscount != null) {
    getPostHomePostlist.viewerscount = viewerscount;
  }
  final String? hlsaspectratio = jsonConvert.convert<String>(
      json['hlsaspectratio']);
  if (hlsaspectratio != null) {
    getPostHomePostlist.hlsaspectratio = hlsaspectratio;
  }
  final String? videoaspectratio = jsonConvert.convert<String>(
      json['videoaspectratio']);
  if (videoaspectratio != null) {
    getPostHomePostlist.videoaspectratio = videoaspectratio;
  }
  final String? videowidth = jsonConvert.convert<String>(json['videowidth']);
  if (videowidth != null) {
    getPostHomePostlist.videowidth = videowidth;
  }
  final String? videoheight = jsonConvert.convert<String>(json['videoheight']);
  if (videoheight != null) {
    getPostHomePostlist.videoheight = videoheight;
  }
  final String? videosize = jsonConvert.convert<String>(json['videosize']);
  if (videosize != null) {
    getPostHomePostlist.videosize = videosize;
  }
  final String? videofilter = jsonConvert.convert<String>(json['videofilter']);
  if (videofilter != null) {
    getPostHomePostlist.videofilter = videofilter;
  }
  final String? long = jsonConvert.convert<String>(json['long']);
  if (long != null) {
    getPostHomePostlist.long = long;
  }
  final String? lat = jsonConvert.convert<String>(json['lat']);
  if (lat != null) {
    getPostHomePostlist.lat = lat;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getPostHomePostlist.createddate = createddate;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getPostHomePostlist.foodname = foodname;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getPostHomePostlist.price = price;
  }
  return getPostHomePostlist;
}

Map<String, dynamic> $GetPostHomePostlistToJson(GetPostHomePostlist entity) {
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
  return data;
}

extension GetPostHomePostlistExtension on GetPostHomePostlist {
  GetPostHomePostlist copyWith({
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
  }) {
    return GetPostHomePostlist()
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
      ..price = price ?? this.price;
  }
}