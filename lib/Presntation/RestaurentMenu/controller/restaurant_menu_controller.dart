import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/RestaurantMenuRepository.dart';
import '../../../Domain/model/food_search_result_entity.dart';
import '../../../Domain/model/get_menu_restaurant_entity.dart';
import '../ui/deals_of_the_day_restaurant_tile.dart';

class RestaurantMenuController{
  ValueNotifier<List<GetMenuRestaurantRestaurantlist>> restaurantList=ValueNotifier<List<GetMenuRestaurantRestaurantlist>>([]);
  ValueNotifier<List<GetMenuRestaurantDealslist>> dealstList=ValueNotifier<List<GetMenuRestaurantDealslist>>([]);
  ValueNotifier<List<GetMenuRestaurantCategorylist>> categoryList=ValueNotifier<	List<GetMenuRestaurantCategorylist>>([]);
  ValueNotifier<List<GetMenuRestaurantFoodlist>> foodList=ValueNotifier<	List<GetMenuRestaurantFoodlist>>([]);
  ValueNotifier<List<FoodSearchResultFoodlist>> searchResultList=ValueNotifier<	List<FoodSearchResultFoodlist>>([]);

  ValueNotifier<bool> loading=ValueNotifier(false);
  ValueNotifier<GetMenuRestaurantEntity> restaurantEntity=ValueNotifier(GetMenuRestaurantEntity());
  ValueNotifier<FoodSearchResultEntity>searchEntity=ValueNotifier(FoodSearchResultEntity());
  List<Widget> itemList=[];



  RestaurantMenuRepository repository=RestaurantMenuRepository();
  getRestaurantSingle(WidgetRef ref,String rId,String rLoginId)async{
    try{
      loading.value=true;
      GetMenuRestaurantEntity? entity=await repository.getRestaurantSingle(ref,rId,rLoginId);
      loading.value=false;
      if(entity!=null){
        restaurantEntity.value=entity;
      }
      if(entity!=null && entity!.response=="Success"){
        if(entity.restaurantlist!.length!=0){
          restaurantList.value=entity.restaurantlist!;
        }
         if(entity.dealslist!.length!=0){
           entity.dealslist!.forEach((element) {
             itemList.add(DealsOfTheDayRestaurant(entity: element,));
           });
          dealstList.value=entity.dealslist!;
        }
         if(entity.categorylist!.length!=0){
           categoryList.value=entity.categorylist!;
      }
         if(entity.foodlist!.length!=0){
           foodList.value=entity.foodlist!;
         }
      }
    }
    catch(e){
      print(e);
    }
  }
  searchFood(WidgetRef ref,String key,String rId,String rLoginId)async{
    try{
      FoodSearchResultEntity? entity=await repository.getFoodSearchResults(ref, key, rId, rLoginId);
      if(entity!=null){
        searchEntity.value=entity;
      }
    }
    catch(e){
      print(e);
    }
  }
}