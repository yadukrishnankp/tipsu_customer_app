


import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/WalletRepository.dart';
import '../../../Domain/model/get_bank_account_by_id_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getBankInfoProvider = StateNotifierProvider.family.autoDispose<
    BankInfoNotifier,
    BankInfoState,String>((ref,id) {
  ref.watch(bearerProvider);
  return BankInfoNotifier(ref: ref,id: id);
});


abstract class BankInfoState {}

class  BankInfoInitial extends  BankInfoState {}

class  BankInfoLoading extends BankInfoState {}

class  BankInfoResult extends BankInfoState {
  final GetBankAccountByIdEntity entity;

  BankInfoResult({required this.entity});
}

class BankInfoError extends BankInfoState {}

class  BankInfoNotifier extends StateNotifier< BankInfoState> {
  final Ref ref;
  final String id;
  GetBankAccountByIdEntity? entity;
  WalletRepository repository = WalletRepository();

  BankInfoNotifier({required this.id, required this.ref}) : super( BankInfoInitial()) {

    getBank();
  }


  getBank() async {
    try{
      state =  BankInfoLoading();
      entity = await repository.getBankById(ref, id);
      if (entity != null) {
        state =  BankInfoResult(entity: entity!);
      }
    }
    catch(e){
      state= BankInfoError();
    }
  }

}