import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Data/Remote/Repository/RestaurantMenuRepository.dart';
import '../../../Domain/model/get_foo_by_category_entity.dart';

class FoodByCategoryRestaurantController{
  ValueNotifier<GetFooByCategoryEntity> foodEntity=ValueNotifier<GetFooByCategoryEntity>(GetFooByCategoryEntity());
  RestaurantMenuRepository repository=RestaurantMenuRepository();
  ValueNotifier<bool> loading=ValueNotifier(false);

  getFood(WidgetRef ref,String categoryId,String rId,String rLoginId)async{
    try{
      loading.value=true;
      GetFooByCategoryEntity? entity=await repository.getFoodByCategory(ref, categoryId,rId,rLoginId);
      loading.value=false;
      if(entity!=null){
        foodEntity.value=entity;
      }
    }
    catch(e){
      print(e);
    }
  }
}