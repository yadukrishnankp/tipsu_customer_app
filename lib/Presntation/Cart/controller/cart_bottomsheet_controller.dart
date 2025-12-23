import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/CartRepository.dart';

import '../../../Domain/model/get_cart_single_entity.dart';

class CartBottomSheetController{
  GetCartSingleEntity getCartEntity=GetCartSingleEntity();

  CartRepository repository=CartRepository();

  getCart(WidgetRef ref,String foodId,String loginId,String rId)async{
    try{

      GetCartSingleEntity? entity=await repository.getCartSingle(ref, foodId, loginId, rId);
      if(entity!=null){
        getCartEntity=entity;
      }
    }
    catch(e){

    }
  }
  getCartUpdate(WidgetRef ref,String foodId,String loginId,String rId)async{
    try{
      GetCartSingleEntity? entity=await repository.getCartSingle(ref, foodId, loginId, rId);
      if(entity!=null){
        getCartEntity=entity;
      }
    }
    catch(e){

    }
  }

}