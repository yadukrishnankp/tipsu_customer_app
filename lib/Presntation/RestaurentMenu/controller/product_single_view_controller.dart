import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Domain/model/get_food_single_entity.dart';

import '../../../Data/Remote/Repository/RestaurantMenuRepository.dart';
import '../../../Domain/model/self_post_entity.dart';

class ProductSingleViewController{
  RestaurantMenuRepository repository=RestaurantMenuRepository();
  ValueNotifier<GetFoodSingleEntity> foodEntity=ValueNotifier(GetFoodSingleEntity());
  ValueNotifier<bool> loading=ValueNotifier(false);
  bool selfPostLoading=false;
  String selfPostPage="1";
  String selfPostTotalPage="0";
  bool? veg;
  ValueNotifier<SelfPostEntity> selfPostData=ValueNotifier(SelfPostEntity());


  getFoodSingle(WidgetRef ref,String rId,String rLoginId,String foodId)async{
    try{
      loading.value=true;
      GetFoodSingleEntity? entity; entity=await repository.getFoodSingle(ref, rId, rLoginId, foodId);
      loading.value=false;
      if(entity!=null){
        foodEntity.value=entity;

        if(foodEntity.value!.foodlist![0].type.toString()=="Non veg"){
          veg=false;
        }
        else{
          veg=true;
        }

      }
    }
    catch(e){

    }
  }

  getPost(String uid,String loginId,WidgetRef ref,String foodId)async {
    try{
      selfPostLoading=true;
      SelfPostEntity? entity=await repository.getFoodPost(ref, selfPostPage,uid,loginId,foodId);
      selfPostLoading=false;
      if(entity!=null){
        if(entity!.response=="Success"){
          selfPostPage=entity!.nextpage.toString();
          selfPostTotalPage=entity!.totalPages.toString();
        }
        selfPostData.value=entity;
      }
    }
    catch(e){
      print(e);
    }
  }
  getMorePost(String uid,String loginId,WidgetRef ref,String foodId)async {
    try{
      selfPostLoading=true;
      SelfPostEntity? entity=await repository.getFoodPost(ref, selfPostPage,uid,loginId,foodId);
      selfPostLoading=false;
      List<SelfPostPostlist> oldList=selfPostData.value.postlist!;
      if(entity!=null){
        if(entity!.response=="Success"){
          List<SelfPostPostlist> newList=entity.postlist!;
          selfPostData.value= selfPostData.value.copyWith(postlist: [...oldList,...newList]);
          selfPostPage=entity!.nextpage.toString();
          selfPostTotalPage=entity!.totalPages.toString();
        }

      }
    }
    catch(e){
      print(e);
    }
  }
}