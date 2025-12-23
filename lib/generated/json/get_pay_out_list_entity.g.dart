import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_pay_out_list_entity.dart';

GetPayOutListEntity $GetPayOutListEntityFromJson(Map<String, dynamic> json) {
  final GetPayOutListEntity getPayOutListEntity = GetPayOutListEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getPayOutListEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getPayOutListEntity.message = message;
  }
  final List<
      GetPayOutListRequestlist>? requestlist = (json['requestlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetPayOutListRequestlist>(
          e) as GetPayOutListRequestlist).toList();
  if (requestlist != null) {
    getPayOutListEntity.requestlist = requestlist;
  }
  return getPayOutListEntity;
}

Map<String, dynamic> $GetPayOutListEntityToJson(GetPayOutListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['requestlist'] = entity.requestlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetPayOutListEntityExtension on GetPayOutListEntity {
  GetPayOutListEntity copyWith({
    String? response,
    String? message,
    List<GetPayOutListRequestlist>? requestlist,
  }) {
    return GetPayOutListEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..requestlist = requestlist ?? this.requestlist;
  }
}

GetPayOutListRequestlist $GetPayOutListRequestlistFromJson(
    Map<String, dynamic> json) {
  final GetPayOutListRequestlist getPayOutListRequestlist = GetPayOutListRequestlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getPayOutListRequestlist.id = id;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getPayOutListRequestlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getPayOutListRequestlist.rloginid = rloginid;
  }
  final String? amount = jsonConvert.convert<String>(json['amount']);
  if (amount != null) {
    getPayOutListRequestlist.amount = amount;
  }
  final String? date = jsonConvert.convert<String>(json['date']);
  if (date != null) {
    getPayOutListRequestlist.date = date;
  }
  final dynamic paiddate = json['paiddate'];
  if (paiddate != null) {
    getPayOutListRequestlist.paiddate = paiddate;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getPayOutListRequestlist.status = status;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getPayOutListRequestlist.createddate = createddate;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getPayOutListRequestlist.type = type;
  }
  return getPayOutListRequestlist;
}

Map<String, dynamic> $GetPayOutListRequestlistToJson(
    GetPayOutListRequestlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['amount'] = entity.amount;
  data['date'] = entity.date;
  data['paiddate'] = entity.paiddate;
  data['status'] = entity.status;
  data['createddate'] = entity.createddate;
  data['type'] = entity.type;
  return data;
}

extension GetPayOutListRequestlistExtension on GetPayOutListRequestlist {
  GetPayOutListRequestlist copyWith({
    int? id,
    String? rid,
    String? rloginid,
    String? amount,
    String? date,
    dynamic paiddate,
    String? status,
    String? createddate,
    String? type,
  }) {
    return GetPayOutListRequestlist()
      ..id = id ?? this.id
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..amount = amount ?? this.amount
      ..date = date ?? this.date
      ..paiddate = paiddate ?? this.paiddate
      ..status = status ?? this.status
      ..createddate = createddate ?? this.createddate
      ..type = type ?? this.type;
  }
}