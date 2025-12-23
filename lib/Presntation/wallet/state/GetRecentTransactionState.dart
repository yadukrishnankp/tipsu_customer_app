


import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/WalletRepository.dart';
import '../../../Domain/model/recent_transaction_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getRecentTransactionProvider = StateNotifierProvider.autoDispose<
    GetRecentTransactionNotifier,
    GetRecentTransactionState>((ref) {
  ref.watch(bearerProvider);
  return GetRecentTransactionNotifier(ref: ref);
});


abstract class GetRecentTransactionState {}

class  GetRecentTransactionInitial extends  GetRecentTransactionState {}

class  GetRecentTransactionLoading extends  GetRecentTransactionState {}

class GetRecentTransactionResult extends  GetRecentTransactionState {
  final RecentTransactionEntity entity;

  GetRecentTransactionResult({required this.entity});
}

class GetRecentTransactionError extends GetRecentTransactionState {}

class  GetRecentTransactionNotifier extends StateNotifier< GetRecentTransactionState> {
  final Ref ref;
  RecentTransactionEntity? entity;
  WalletRepository repository = WalletRepository();

  GetRecentTransactionNotifier({required this.ref}) : super( GetRecentTransactionInitial()) {

    getTransaction();
  }


  getTransaction() async {
    try{
      state =  GetRecentTransactionLoading();
      entity = await repository.getRecentTransaction(ref);
      if (entity != null) {
        state =  GetRecentTransactionResult(entity: entity!);
      }
    }
    catch(e){
      state= GetRecentTransactionError();
    }
  }

}