
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/CartRepository.dart';
import '../../../Domain/model/order_details_entity.dart';

final getOrderDetailsProvider = StateNotifierProvider.family.autoDispose<getOrderDetailsNotifier,OrderDetailsState,OrderDetailsFamily >((ref,orderFamily) {
  return getOrderDetailsNotifier(ref: ref ,orderDetailsFamily:orderFamily);
});

abstract class OrderDetailsState{}

class OrderDetailsInitial extends OrderDetailsState{}

class OrderDetailsLoading extends OrderDetailsState{}

class OrderDetailsError extends OrderDetailsState{}

class OrderDetailsResult extends OrderDetailsState{
  final OrderDetailsEntity entity;

  OrderDetailsResult({required this.entity});
}


class getOrderDetailsNotifier extends StateNotifier<OrderDetailsState> {
  final Ref ref;
  final OrderDetailsFamily orderDetailsFamily;
  OrderDetailsEntity? entity;
  CartRepository repository=CartRepository();
  getOrderDetailsNotifier({required this.orderDetailsFamily, required this.ref}) : super(OrderDetailsInitial()){
    getOrderDetails();
  }

  getOrderDetails()async{
   try{
     state=OrderDetailsLoading();
     entity=await repository.getOrderDetails(ref, orderDetailsFamily.orderId,orderDetailsFamily.rid,orderDetailsFamily.rloginId,orderDetailsFamily.rferenceId);
     if(entity!=null){
       state=OrderDetailsResult(entity: entity!);
     }
   }
   catch(e){
     print(e);
   }
  }


}

class OrderDetailsFamily{
  final String orderId;
  final String rid;
  final String rloginId;
  final String rferenceId;

  OrderDetailsFamily({required this.orderId, required this.rid, required this.rloginId, required this.rferenceId});
}