

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/CartRepository.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Domain/model/get_order_list_entity.dart';


final getOrderListProvider = StateNotifierProvider.autoDispose<GetOrderListNotifier,GetOrderListState >((ref) {
  ref.watch(bearerProvider);
  return GetOrderListNotifier(ref: ref);
});

abstract class GetOrderListState {}

class GetOrderListInitial extends GetOrderListState{}

class GetOrderListLoading extends GetOrderListState{}

class GetOrderListResult extends GetOrderListState{
  final GetOrderListEntity entity;

  GetOrderListResult({required this.entity});

}

class GetOrderListError extends GetOrderListState{}


class GetOrderListNotifier extends StateNotifier<GetOrderListState> {
 final Ref ref;
 GetOrderListEntity? entity;
 CartRepository repository=CartRepository();
  GetOrderListNotifier({required this.ref}) : super(GetOrderListInitial()){
    getOrderList();
  }

  getOrderList()async{
    try{
      state=GetOrderListLoading();
      entity=await repository.getOrderList(ref);
      if(entity!=null){
        state=GetOrderListResult(entity: entity!);
      }
    }
    catch(e){
      state=GetOrderListError();
      print(e);
    }
}


}