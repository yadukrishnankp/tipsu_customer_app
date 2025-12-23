

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/WalletRepository.dart';
import '../../../Domain/model/get_bank_status_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getBankStatusProvider = StateNotifierProvider.autoDispose<
    BankStatusNotifier,
    BankStatusState>((ref) {
  ref.watch(bearerProvider);
  return BankStatusNotifier(ref: ref);
});


abstract class BankStatusState {}

class  BankStatusInitial extends  BankStatusState {}

class  BankStatusLoading extends  BankStatusState {}

class  BankStatusResult extends BankStatusState {
  final GetBankStatusEntity entity;

  BankStatusResult({required this.entity});
}

class BankStatusError extends BankStatusState {}

class  BankStatusNotifier extends StateNotifier< BankStatusState> {
  final Ref ref;
  GetBankStatusEntity? entity;
  WalletRepository repository = WalletRepository();

  BankStatusNotifier({required this.ref}) : super( BankStatusInitial()) {

    getBank();
  }


  getBank() async {
    try{
      state =  BankStatusLoading();
      entity = await repository.getBankStatus(ref);
      if (entity != null) {
        state =  BankStatusResult(entity: entity!);
      }
    }
    catch(e){
      state= BankStatusError();
    }
  }

}