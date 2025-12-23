import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_category_entity.dart';

GetCategoryEntity $GetCategoryEntityFromJson(Map<String, dynamic> json) {
  final GetCategoryEntity getCategoryEntity = GetCategoryEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getCategoryEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getCategoryEntity.message = message;
  }
  final List<
      GetCategoryCategorylist>? categorylist = (json['categorylist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetCategoryCategorylist>(
          e) as GetCategoryCategorylist).toList();
  if (categorylist != null) {
    getCategoryEntity.categorylist = categorylist;
  }
  return getCategoryEntity;
}

Map<String, dynamic> $GetCategoryEntityToJson(GetCategoryEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['categorylist'] = entity.categorylist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetCategoryEntityExtension on GetCategoryEntity {
  GetCategoryEntity copyWith({
    String? response,
    String? message,
    List<GetCategoryCategorylist>? categorylist,
  }) {
    return GetCategoryEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..categorylist = categorylist ?? this.categorylist;
  }
}

GetCategoryCategorylist $GetCategoryCategorylistFromJson(
    Map<String, dynamic> json) {
  final GetCategoryCategorylist getCategoryCategorylist = GetCategoryCategorylist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCategoryCategorylist.id = id;
  }
  final String? intrestid = jsonConvert.convert<String>(json['intrestid']);
  if (intrestid != null) {
    getCategoryCategorylist.intrestid = intrestid;
  }
  final String? intrestname = jsonConvert.convert<String>(json['intrestname']);
  if (intrestname != null) {
    getCategoryCategorylist.intrestname = intrestname;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getCategoryCategorylist.status = status;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getCategoryCategorylist.imageurl = imageurl;
  }
  return getCategoryCategorylist;
}

Map<String, dynamic> $GetCategoryCategorylistToJson(
    GetCategoryCategorylist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['intrestid'] = entity.intrestid;
  data['intrestname'] = entity.intrestname;
  data['status'] = entity.status;
  data['imageurl'] = entity.imageurl;
  return data;
}

extension GetCategoryCategorylistExtension on GetCategoryCategorylist {
  GetCategoryCategorylist copyWith({
    int? id,
    String? intrestid,
    String? intrestname,
    String? status,
    String? imageurl,
  }) {
    return GetCategoryCategorylist()
      ..id = id ?? this.id
      ..intrestid = intrestid ?? this.intrestid
      ..intrestname = intrestname ?? this.intrestname
      ..status = status ?? this.status
      ..imageurl = imageurl ?? this.imageurl;
  }
}