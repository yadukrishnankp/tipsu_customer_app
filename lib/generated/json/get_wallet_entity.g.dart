import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_wallet_entity.dart';

GetWalletEntity $GetWalletEntityFromJson(Map<String, dynamic> json) {
  final GetWalletEntity getWalletEntity = GetWalletEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getWalletEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getWalletEntity.message = message;
  }
  final List<GetWalletWallet>? wallet = (json['wallet'] as List<dynamic>?)
      ?.map(
          (e) => jsonConvert.convert<GetWalletWallet>(e) as GetWalletWallet)
      .toList();
  if (wallet != null) {
    getWalletEntity.wallet = wallet;
  }
  final String? lastupdatedtime = jsonConvert.convert<String>(
      json['lastupdatedtime']);
  if (lastupdatedtime != null) {
    getWalletEntity.lastupdatedtime = lastupdatedtime;
  }
  final String? lastupdateddate = jsonConvert.convert<String>(
      json['lastupdateddate']);
  if (lastupdateddate != null) {
    getWalletEntity.lastupdateddate = lastupdateddate;
  }
  return getWalletEntity;
}

Map<String, dynamic> $GetWalletEntityToJson(GetWalletEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['wallet'] = entity.wallet?.map((v) => v.toJson()).toList();
  data['lastupdatedtime'] = entity.lastupdatedtime;
  data['lastupdateddate'] = entity.lastupdateddate;
  return data;
}

extension GetWalletEntityExtension on GetWalletEntity {
  GetWalletEntity copyWith({
    String? response,
    String? message,
    List<GetWalletWallet>? wallet,
    String? lastupdatedtime,
    String? lastupdateddate,
  }) {
    return GetWalletEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..wallet = wallet ?? this.wallet
      ..lastupdatedtime = lastupdatedtime ?? this.lastupdatedtime
      ..lastupdateddate = lastupdateddate ?? this.lastupdateddate;
  }
}

GetWalletWallet $GetWalletWalletFromJson(Map<String, dynamic> json) {
  final GetWalletWallet getWalletWallet = GetWalletWallet();
  final String? amount = jsonConvert.convert<String>(json['amount']);
  if (amount != null) {
    getWalletWallet.amount = amount;
  }
  return getWalletWallet;
}

Map<String, dynamic> $GetWalletWalletToJson(GetWalletWallet entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['amount'] = entity.amount;
  return data;
}

extension GetWalletWalletExtension on GetWalletWallet {
  GetWalletWallet copyWith({
    String? amount,
  }) {
    return GetWalletWallet()
      ..amount = amount ?? this.amount;
  }
}