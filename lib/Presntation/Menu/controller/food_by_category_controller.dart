import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/MenuRepository.dart';

import '../../../Domain/model/get_foo_by_category_entity.dart';

class FoodByCategoryController{
ValueNotifier<GetFooByCategoryEntity> foodEntity=ValueNotifier<GetFooByCategoryEntity>(GetFooByCategoryEntity());
MenuRepository repository=MenuRepository();
ValueNotifier<bool> loading=ValueNotifier(false);

getFood(WidgetRef ref,String categoryId)async{
  try{
    loading.value=true;
    GetFooByCategoryEntity? entity=await repository.getFoodByCategory(ref, categoryId);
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