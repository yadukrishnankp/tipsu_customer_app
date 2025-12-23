

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/WalletRepository.dart';
import '../../../Domain/model/get_wallet_entity.dart';
import '../../../Domain/model/user_profile_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getWalletProvider = StateNotifierProvider.autoDispose<
    GetWalletNotifier,
    GetWalletState>((ref) {
  ref.watch(bearerProvider);
  return GetWalletNotifier(ref: ref);
});


abstract class GetWalletState {}

class  GetWalletInitial extends  GetWalletState {}

class  GetWalletLoading extends  GetWalletState {}

class  GetWalletResult extends  GetWalletState {
  final GetWalletEntity entity;

  GetWalletResult({required this.entity});
}

class GetWalletError extends GetWalletState {}

class  GetWalletNotifier extends StateNotifier< GetWalletState> {
  final Ref ref;
  GetWalletEntity? entity;
  WalletRepository repository = WalletRepository();

  GetWalletNotifier({required this.ref}) : super( GetWalletInitial()) {

    getWallet();
  }


  getWallet() async {
    try{
      state =  GetWalletLoading();
      entity = await repository.getWallet(ref);
      if (entity != null) {
        state =  GetWalletResult(entity: entity!);
      }
    }
    catch(e){
      state= GetWalletError();
    }
  }

}