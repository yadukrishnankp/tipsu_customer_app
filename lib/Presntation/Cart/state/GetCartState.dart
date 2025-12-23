import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/CartRepository.dart';
import 'package:tipsu_user_app/Presntation/AppHome/ui/AppHome.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Domain/model/get_cart_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';

final getcartProvider = StateNotifierProvider<GetCartNotifier,GetCartState >((ref) {
  ref.watch(bearerProvider);
  return GetCartNotifier(ref: ref);
});




abstract class GetCartState {}

class GetCartInitial extends GetCartState {}

class GetCartLoading extends GetCartState {}

class GetCartResults extends GetCartState {
  final GetCartEntity entity;

  GetCartResults({required this.entity});
}

class GetCartError extends GetCartState {}

class GetCartNotifier extends StateNotifier<GetCartState> {
  final Ref ref;
  CartRepository repository = CartRepository();


  GetCartNotifier({required this.ref}) : super(GetCartInitial()) {
    print("cartConsutructor");
    getCart();
  }

  getCart() async {
    try {
      state = GetCartLoading();
      GetCartEntity? entity = await repository.getCart(ref);
      if(entity!=null){
        if((entity!.response=="Success" ||entity.response=="Error")&&(entity.cartlist!.length!=0)){
          ref.read(fabVisibilityProvider.notifier).state=true;
          ref.read(cartVisibleProvider.notifier).state=true;
        }
      }
      state = GetCartResults(entity: entity!);
    } catch (e) {
      print(e);
    }
  }


  updateCart(BuildContext context,String qty,String id,)async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await repository.updateCart(ref, id, qty);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){

        cartRefresh();
      }


    }
    catch(e){

    }
  }

  cartRefresh()async{
    GetCartEntity? entity = await repository.getCart(ref);
    if(entity!.response=="Success" || entity!.response=="Warning" ||entity!.response=="Error" ){
      if((entity.response=="Success" ||entity.response=="Error")&&(entity.cartlist!.length!=0)){
        // ref.read(fabVisibilityProvider.notifier).state=true;
        ref.read(cartVisibleProvider.notifier).state=true;
        if(ref.read(cartVisibleProvider.notifier).state==true){
          ref.read(fabVisibilityProvider.notifier).state=false;
          ref.read(containerVisibleProvider.notifier).state=false;
        }
      }
      else{
        ref.read(fabVisibilityProvider.notifier).state=false;
        ref.read(cartVisibleProvider.notifier).state=false;
      }
      state=GetCartResults(entity: entity);
    }
  }
}
