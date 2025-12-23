import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/report_reason_entity.dart';

ReportReasonEntity $ReportReasonEntityFromJson(Map<String, dynamic> json) {
  final ReportReasonEntity reportReasonEntity = ReportReasonEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    reportReasonEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    reportReasonEntity.message = message;
  }
  final List<ReportReasonReasonlist>? reasonlist = (json['reasonlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<ReportReasonReasonlist>(e) as ReportReasonReasonlist)
      .toList();
  if (reasonlist != null) {
    reportReasonEntity.reasonlist = reasonlist;
  }
  return reportReasonEntity;
}

Map<String, dynamic> $ReportReasonEntityToJson(ReportReasonEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['reasonlist'] = entity.reasonlist?.map((v) => v.toJson()).toList();
  return data;
}

extension ReportReasonEntityExtension on ReportReasonEntity {
  ReportReasonEntity copyWith({
    String? response,
    String? message,
    List<ReportReasonReasonlist>? reasonlist,
  }) {
    return ReportReasonEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..reasonlist = reasonlist ?? this.reasonlist;
  }
}

ReportReasonReasonlist $ReportReasonReasonlistFromJson(
    Map<String, dynamic> json) {
  final ReportReasonReasonlist reportReasonReasonlist = ReportReasonReasonlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    reportReasonReasonlist.id = id;
  }
  final String? complaint = jsonConvert.convert<String>(json['complaint']);
  if (complaint != null) {
    reportReasonReasonlist.complaint = complaint;
  }
  return reportReasonReasonlist;
}

Map<String, dynamic> $ReportReasonReasonlistToJson(
    ReportReasonReasonlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['complaint'] = entity.complaint;
  return data;
}

extension ReportReasonReasonlistExtension on ReportReasonReasonlist {
  ReportReasonReasonlist copyWith({
    int? id,
    String? complaint,
  }) {
    return ReportReasonReasonlist()
      ..id = id ?? this.id
      ..complaint = complaint ?? this.complaint;
  }
}