import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/WalletRepository.dart';
import '../../../Domain/model/get_pay_out_list_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getPayOutProvider = StateNotifierProvider.autoDispose<
    GetPayOutNotifier,
    GetPayOutState>((ref) {
  ref.watch(bearerProvider);
  return GetPayOutNotifier(ref: ref);
});


abstract class GetPayOutState {}

class  GetPayOutInitial extends  GetPayOutState {}

class  GetPayOutLoading extends  GetPayOutState {}

class  GetPayOutResult extends  GetPayOutState {
  final GetPayOutListEntity entity;

  GetPayOutResult({required this.entity});
}

class GetPayOutError extends GetPayOutState {}

class  GetPayOutNotifier extends StateNotifier< GetPayOutState> {
  final Ref ref;
  GetPayOutListEntity? entity;
  WalletRepository repository = WalletRepository();

  GetPayOutNotifier({required this.ref}) : super( GetPayOutInitial()) {

    getPayOut();
  }


  getPayOut() async {
    try{
      state =  GetPayOutLoading();
      entity = await repository.getPayOutList(ref);
      if (entity != null) {
        state =  GetPayOutResult(entity: entity!);
      }
    }
    catch(e){
      state= GetPayOutError();
    }
  }

}