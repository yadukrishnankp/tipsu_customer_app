import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/search_results_entity.dart';

SearchResultsEntity $SearchResultsEntityFromJson(Map<String, dynamic> json) {
  final SearchResultsEntity searchResultsEntity = SearchResultsEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    searchResultsEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    searchResultsEntity.message = message;
  }
  final List<SearchResultsRestlist>? restlist = (json['restlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<SearchResultsRestlist>(e) as SearchResultsRestlist)
      .toList();
  if (restlist != null) {
    searchResultsEntity.restlist = restlist;
  }
  final List<SearchResultsUserlist>? userlist = (json['userlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<SearchResultsUserlist>(e) as SearchResultsUserlist)
      .toList();
  if (userlist != null) {
    searchResultsEntity.userlist = userlist;
  }
  final List<SearchResultsFoodlist>? foodlist = (json['foodlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<SearchResultsFoodlist>(e) as SearchResultsFoodlist)
      .toList();
  if (foodlist != null) {
    searchResultsEntity.foodlist = foodlist;
  }
  return searchResultsEntity;
}

Map<String, dynamic> $SearchResultsEntityToJson(SearchResultsEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['restlist'] = entity.restlist?.map((v) => v.toJson()).toList();
  data['userlist'] = entity.userlist?.map((v) => v.toJson()).toList();
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  return data;
}

extension SearchResultsEntityExtension on SearchResultsEntity {
  SearchResultsEntity copyWith({
    String? response,
    String? message,
    List<SearchResultsRestlist>? restlist,
    List<SearchResultsUserlist>? userlist,
    List<SearchResultsFoodlist>? foodlist,
  }) {
    return SearchResultsEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..restlist = restlist ?? this.restlist
      ..userlist = userlist ?? this.userlist
      ..foodlist = foodlist ?? this.foodlist;
  }
}

SearchResultsRestlist $SearchResultsRestlistFromJson(
    Map<String, dynamic> json) {
  final SearchResultsRestlist searchResultsRestlist = SearchResultsRestlist();
  final String? loginid = jsonConvert.convert<String>(json['loginid']);
  if (loginid != null) {
    searchResultsRestlist.loginid = loginid;
  }
  final String? id = jsonConvert.convert<String>(json['id']);
  if (id != null) {
    searchResultsRestlist.id = id;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    searchResultsRestlist.username = username;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    searchResultsRestlist.name = name;
  }
  final String? img = jsonConvert.convert<String>(json['img']);
  if (img != null) {
    searchResultsRestlist.img = img;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    searchResultsRestlist.city = city;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    searchResultsRestlist.type = type;
  }
  return searchResultsRestlist;
}

Map<String, dynamic> $SearchResultsRestlistToJson(
    SearchResultsRestlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['loginid'] = entity.loginid;
  data['id'] = entity.id;
  data['username'] = entity.username;
  data['name'] = entity.name;
  data['img'] = entity.img;
  data['city'] = entity.city;
  data['type'] = entity.type;
  return data;
}

extension SearchResultsRestlistExtension on SearchResultsRestlist {
  SearchResultsRestlist copyWith({
    String? loginid,
    String? id,
    String? username,
    String? name,
    String? img,
    String? city,
    String? type,
  }) {
    return SearchResultsRestlist()
      ..loginid = loginid ?? this.loginid
      ..id = id ?? this.id
      ..username = username ?? this.username
      ..name = name ?? this.name
      ..img = img ?? this.img
      ..city = city ?? this.city
      ..type = type ?? this.type;
  }
}

SearchResultsUserlist $SearchResultsUserlistFromJson(
    Map<String, dynamic> json) {
  final SearchResultsUserlist searchResultsUserlist = SearchResultsUserlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    searchResultsUserlist.id = id;
  }
  final String? loginid = jsonConvert.convert<String>(json['loginid']);
  if (loginid != null) {
    searchResultsUserlist.loginid = loginid;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    searchResultsUserlist.name = name;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    searchResultsUserlist.username = username;
  }
  final String? img = jsonConvert.convert<String>(json['img']);
  if (img != null) {
    searchResultsUserlist.img = img;
  }
  return searchResultsUserlist;
}

Map<String, dynamic> $SearchResultsUserlistToJson(
    SearchResultsUserlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['loginid'] = entity.loginid;
  data['name'] = entity.name;
  data['username'] = entity.username;
  data['img'] = entity.img;
  return data;
}

extension SearchResultsUserlistExtension on SearchResultsUserlist {
  SearchResultsUserlist copyWith({
    int? id,
    String? loginid,
    String? name,
    String? username,
    String? img,
  }) {
    return SearchResultsUserlist()
      ..id = id ?? this.id
      ..loginid = loginid ?? this.loginid
      ..name = name ?? this.name
      ..username = username ?? this.username
      ..img = img ?? this.img;
  }
}

SearchResultsFoodlist $SearchResultsFoodlistFromJson(
    Map<String, dynamic> json) {
  final SearchResultsFoodlist searchResultsFoodlist = SearchResultsFoodlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    searchResultsFoodlist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    searchResultsFoodlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    searchResultsFoodlist.rid = rid;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    searchResultsFoodlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    searchResultsFoodlist.category = category;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    searchResultsFoodlist.imageurl = imageurl;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    searchResultsFoodlist.price = price;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    searchResultsFoodlist.type = type;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    searchResultsFoodlist.categoryname = categoryname;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    searchResultsFoodlist.profilename = profilename;
  }
  return searchResultsFoodlist;
}

Map<String, dynamic> $SearchResultsFoodlistToJson(
    SearchResultsFoodlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['foodname'] = entity.foodname;
  data['category'] = entity.category;
  data['imageurl'] = entity.imageurl;
  data['price'] = entity.price;
  data['type'] = entity.type;
  data['categoryname'] = entity.categoryname;
  data['profilename'] = entity.profilename;
  return data;
}

extension SearchResultsFoodlistExtension on SearchResultsFoodlist {
  SearchResultsFoodlist copyWith({
    int? id,
    String? rloginId,
    String? rid,
    String? foodname,
    String? category,
    String? imageurl,
    String? price,
    String? type,
    String? categoryname,
    String? profilename,
  }) {
    return SearchResultsFoodlist()
      ..id = id ?? this.id
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..foodname = foodname ?? this.foodname
      ..category = category ?? this.category
      ..imageurl = imageurl ?? this.imageurl
      ..price = price ?? this.price
      ..type = type ?? this.type
      ..categoryname = categoryname ?? this.categoryname
      ..profilename = profilename ?? this.profilename;
  }
}