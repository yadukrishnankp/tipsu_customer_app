import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_category_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetCategoryEntity {
  String? response;
  String? message;
  List<GetCategoryCategorylist>? categorylist;

  GetCategoryEntity();

  factory GetCategoryEntity.fromJson(Map<String, dynamic> json) =>
      $GetCategoryEntityFromJson(json);

  Map<String, dynamic> toJson() => $GetCategoryEntityToJson(this);

  GetCategoryEntity copyWith(
      {String? response,
      String? message,
      List<GetCategoryCategorylist>? categorylist}) {
    return GetCategoryEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..categorylist = categorylist ?? this.categorylist;
  }

  @override
  String toString() {
    return jsonEncode(this);
  }
}

@JsonSerializable()
class GetCategoryCategorylist {
  int? id;
  String? intrestid;
  String? intrestname;
  String? status;
  String? imageurl;

  GetCategoryCategorylist();

  factory GetCategoryCategorylist.fromJson(Map<String, dynamic> json) =>
      $GetCategoryCategorylistFromJson(json);

  Map<String, dynamic> toJson() => $GetCategoryCategorylistToJson(this);

  GetCategoryCategorylist copyWith(
      {int? id,
      String? intrestid,
      String? intrestname,
      String? status,
      String? imageurl}) {
    return GetCategoryCategorylist()
      ..id = id ?? this.id
      ..intrestid = intrestid ?? this.intrestid
      ..intrestname = intrestname ?? this.intrestname
      ..status = status ?? this.status
      ..imageurl = imageurl ?? this.imageurl;
  }

  @override
  String toString() {
    return jsonEncode(this);
  }
}
