import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_filter_list_entity.dart';

GetFilterListEntity $GetFilterListEntityFromJson(Map<String, dynamic> json) {
  final GetFilterListEntity getFilterListEntity = GetFilterListEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getFilterListEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getFilterListEntity.message = message;
  }
  final List<GetFilterListFilterlist>? filterlist = (json['filterlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetFilterListFilterlist>(
          e) as GetFilterListFilterlist).toList();
  if (filterlist != null) {
    getFilterListEntity.filterlist = filterlist;
  }
  return getFilterListEntity;
}

Map<String, dynamic> $GetFilterListEntityToJson(GetFilterListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['filterlist'] = entity.filterlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetFilterListEntityExtension on GetFilterListEntity {
  GetFilterListEntity copyWith({
    String? response,
    String? message,
    List<GetFilterListFilterlist>? filterlist,
  }) {
    return GetFilterListEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..filterlist = filterlist ?? this.filterlist;
  }
}

GetFilterListFilterlist $GetFilterListFilterlistFromJson(
    Map<String, dynamic> json) {
  final GetFilterListFilterlist getFilterListFilterlist = GetFilterListFilterlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getFilterListFilterlist.id = id;
  }
  final String? intrestid = jsonConvert.convert<String>(json['intrestid']);
  if (intrestid != null) {
    getFilterListFilterlist.intrestid = intrestid;
  }
  final String? intrestname = jsonConvert.convert<String>(json['intrestname']);
  if (intrestname != null) {
    getFilterListFilterlist.intrestname = intrestname;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getFilterListFilterlist.imageurl = imageurl;
  }
  return getFilterListFilterlist;
}

Map<String, dynamic> $GetFilterListFilterlistToJson(
    GetFilterListFilterlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['intrestid'] = entity.intrestid;
  data['intrestname'] = entity.intrestname;
  data['imageurl'] = entity.imageurl;
  return data;
}

extension GetFilterListFilterlistExtension on GetFilterListFilterlist {
  GetFilterListFilterlist copyWith({
    int? id,
    String? intrestid,
    String? intrestname,
    String? imageurl,
  }) {
    return GetFilterListFilterlist()
      ..id = id ?? this.id
      ..intrestid = intrestid ?? this.intrestid
      ..intrestname = intrestname ?? this.intrestname
      ..imageurl = imageurl ?? this.imageurl;
  }
}