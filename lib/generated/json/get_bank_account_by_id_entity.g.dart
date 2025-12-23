import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_bank_account_by_id_entity.dart';

GetBankAccountByIdEntity $GetBankAccountByIdEntityFromJson(
    Map<String, dynamic> json) {
  final GetBankAccountByIdEntity getBankAccountByIdEntity = GetBankAccountByIdEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getBankAccountByIdEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getBankAccountByIdEntity.message = message;
  }
  final List<GetBankAccountByIdBanklist>? banklist = (json['banklist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetBankAccountByIdBanklist>(
          e) as GetBankAccountByIdBanklist).toList();
  if (banklist != null) {
    getBankAccountByIdEntity.banklist = banklist;
  }
  return getBankAccountByIdEntity;
}

Map<String, dynamic> $GetBankAccountByIdEntityToJson(
    GetBankAccountByIdEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['banklist'] = entity.banklist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetBankAccountByIdEntityExtension on GetBankAccountByIdEntity {
  GetBankAccountByIdEntity copyWith({
    String? response,
    String? message,
    List<GetBankAccountByIdBanklist>? banklist,
  }) {
    return GetBankAccountByIdEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..banklist = banklist ?? this.banklist;
  }
}

GetBankAccountByIdBanklist $GetBankAccountByIdBanklistFromJson(
    Map<String, dynamic> json) {
  final GetBankAccountByIdBanklist getBankAccountByIdBanklist = GetBankAccountByIdBanklist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getBankAccountByIdBanklist.id = id;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getBankAccountByIdBanklist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getBankAccountByIdBanklist.rloginid = rloginid;
  }
  final String? bankname = jsonConvert.convert<String>(json['bankname']);
  if (bankname != null) {
    getBankAccountByIdBanklist.bankname = bankname;
  }
  final String? acountnumber = jsonConvert.convert<String>(
      json['acountnumber']);
  if (acountnumber != null) {
    getBankAccountByIdBanklist.acountnumber = acountnumber;
  }
  final String? ifsccode = jsonConvert.convert<String>(json['ifsccode']);
  if (ifsccode != null) {
    getBankAccountByIdBanklist.ifsccode = ifsccode;
  }
  final String? branch = jsonConvert.convert<String>(json['branch']);
  if (branch != null) {
    getBankAccountByIdBanklist.branch = branch;
  }
  final String? accountholdername = jsonConvert.convert<String>(
      json['accountholdername']);
  if (accountholdername != null) {
    getBankAccountByIdBanklist.accountholdername = accountholdername;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getBankAccountByIdBanklist.status = status;
  }
  final String? primaryaccount = jsonConvert.convert<String>(
      json['primaryaccount']);
  if (primaryaccount != null) {
    getBankAccountByIdBanklist.primaryaccount = primaryaccount;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getBankAccountByIdBanklist.createddate = createddate;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getBankAccountByIdBanklist.type = type;
  }
  return getBankAccountByIdBanklist;
}

Map<String, dynamic> $GetBankAccountByIdBanklistToJson(
    GetBankAccountByIdBanklist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['bankname'] = entity.bankname;
  data['acountnumber'] = entity.acountnumber;
  data['ifsccode'] = entity.ifsccode;
  data['branch'] = entity.branch;
  data['accountholdername'] = entity.accountholdername;
  data['status'] = entity.status;
  data['primaryaccount'] = entity.primaryaccount;
  data['createddate'] = entity.createddate;
  data['type'] = entity.type;
  return data;
}

extension GetBankAccountByIdBanklistExtension on GetBankAccountByIdBanklist {
  GetBankAccountByIdBanklist copyWith({
    int? id,
    String? rid,
    String? rloginid,
    String? bankname,
    String? acountnumber,
    String? ifsccode,
    String? branch,
    String? accountholdername,
    String? status,
    String? primaryaccount,
    String? createddate,
    String? type,
  }) {
    return GetBankAccountByIdBanklist()
      ..id = id ?? this.id
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..bankname = bankname ?? this.bankname
      ..acountnumber = acountnumber ?? this.acountnumber
      ..ifsccode = ifsccode ?? this.ifsccode
      ..branch = branch ?? this.branch
      ..accountholdername = accountholdername ?? this.accountholdername
      ..status = status ?? this.status
      ..primaryaccount = primaryaccount ?? this.primaryaccount
      ..createddate = createddate ?? this.createddate
      ..type = type ?? this.type;
  }
}