import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/recent_transaction_entity.dart';

RecentTransactionEntity $RecentTransactionEntityFromJson(
    Map<String, dynamic> json) {
  final RecentTransactionEntity recentTransactionEntity = RecentTransactionEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    recentTransactionEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    recentTransactionEntity.message = message;
  }
  final List<
      RecentTransactionTransactionlist>? transactionlist = (json['transactionlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<RecentTransactionTransactionlist>(
          e) as RecentTransactionTransactionlist).toList();
  if (transactionlist != null) {
    recentTransactionEntity.transactionlist = transactionlist;
  }
  return recentTransactionEntity;
}

Map<String, dynamic> $RecentTransactionEntityToJson(
    RecentTransactionEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['transactionlist'] =
      entity.transactionlist?.map((v) => v.toJson()).toList();
  return data;
}

extension RecentTransactionEntityExtension on RecentTransactionEntity {
  RecentTransactionEntity copyWith({
    String? response,
    String? message,
    List<RecentTransactionTransactionlist>? transactionlist,
  }) {
    return RecentTransactionEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..transactionlist = transactionlist ?? this.transactionlist;
  }
}

RecentTransactionTransactionlist $RecentTransactionTransactionlistFromJson(
    Map<String, dynamic> json) {
  final RecentTransactionTransactionlist recentTransactionTransactionlist = RecentTransactionTransactionlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    recentTransactionTransactionlist.id = id;
  }
  final String? postid = jsonConvert.convert<String>(json['postid']);
  if (postid != null) {
    recentTransactionTransactionlist.postid = postid;
  }
  final String? orderdate = jsonConvert.convert<String>(json['orderdate']);
  if (orderdate != null) {
    recentTransactionTransactionlist.orderdate = orderdate;
  }
  final String? referenceid = jsonConvert.convert<String>(json['referenceid']);
  if (referenceid != null) {
    recentTransactionTransactionlist.referenceid = referenceid;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    recentTransactionTransactionlist.status = status;
  }
  final String? useramount = jsonConvert.convert<String>(json['useramount']);
  if (useramount != null) {
    recentTransactionTransactionlist.useramount = useramount;
  }
  return recentTransactionTransactionlist;
}

Map<String, dynamic> $RecentTransactionTransactionlistToJson(
    RecentTransactionTransactionlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['postid'] = entity.postid;
  data['orderdate'] = entity.orderdate;
  data['referenceid'] = entity.referenceid;
  data['status'] = entity.status;
  data['useramount'] = entity.useramount;
  return data;
}

extension RecentTransactionTransactionlistExtension on RecentTransactionTransactionlist {
  RecentTransactionTransactionlist copyWith({
    int? id,
    String? postid,
    String? orderdate,
    String? referenceid,
    String? status,
    String? useramount,
  }) {
    return RecentTransactionTransactionlist()
      ..id = id ?? this.id
      ..postid = postid ?? this.postid
      ..orderdate = orderdate ?? this.orderdate
      ..referenceid = referenceid ?? this.referenceid
      ..status = status ?? this.status
      ..useramount = useramount ?? this.useramount;
  }
}