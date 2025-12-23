import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_bank_status_entity.dart';

GetBankStatusEntity $GetBankStatusEntityFromJson(Map<String, dynamic> json) {
  final GetBankStatusEntity getBankStatusEntity = GetBankStatusEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getBankStatusEntity.response = response;
  }
  final List<GetBankStatusBanklist>? banklist = (json['banklist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetBankStatusBanklist>(e) as GetBankStatusBanklist)
      .toList();
  if (banklist != null) {
    getBankStatusEntity.banklist = banklist;
  }
  return getBankStatusEntity;
}

Map<String, dynamic> $GetBankStatusEntityToJson(GetBankStatusEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['banklist'] = entity.banklist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetBankStatusEntityExtension on GetBankStatusEntity {
  GetBankStatusEntity copyWith({
    String? response,
    List<GetBankStatusBanklist>? banklist,
  }) {
    return GetBankStatusEntity()
      ..response = response ?? this.response
      ..banklist = banklist ?? this.banklist;
  }
}

GetBankStatusBanklist $GetBankStatusBanklistFromJson(
    Map<String, dynamic> json) {
  final GetBankStatusBanklist getBankStatusBanklist = GetBankStatusBanklist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getBankStatusBanklist.id = id;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getBankStatusBanklist.status = status;
  }
  final String? primaryaccount = jsonConvert.convert<String>(
      json['primaryaccount']);
  if (primaryaccount != null) {
    getBankStatusBanklist.primaryaccount = primaryaccount;
  }
  return getBankStatusBanklist;
}

Map<String, dynamic> $GetBankStatusBanklistToJson(
    GetBankStatusBanklist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['primaryaccount'] = entity.primaryaccount;
  return data;
}

extension GetBankStatusBanklistExtension on GetBankStatusBanklist {
  GetBankStatusBanklist copyWith({
    int? id,
    String? status,
    String? primaryaccount,
  }) {
    return GetBankStatusBanklist()
      ..id = id ?? this.id
      ..status = status ?? this.status
      ..primaryaccount = primaryaccount ?? this.primaryaccount;
  }
}