

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Domain/model/get_restaurant_menu_entity.dart';


final getRestaurantMenuProvider = StateNotifierProvider<GetRestaurantNotifier,GetRestaurantMenuState >((ref) {
 return GetRestaurantNotifier(ref: ref);
});

abstract class GetRestaurantMenuState{}

class GetRestaurantInitial extends GetRestaurantMenuState{}

class GetRestaurantLoading extends GetRestaurantMenuState{}

class GetRestaurantResult extends GetRestaurantMenuState{
  final GetRestaurantMenuEntity entity;

  GetRestaurantResult({required this.entity});
}

class GetRestaurantNotifier extends StateNotifier<GetRestaurantMenuState> {
  final Ref ref;
  GetRestaurantMenuEntity? entity;
  MenuRepository repository=MenuRepository();
  GetRestaurantNotifier({required this.ref}) : super(GetRestaurantInitial()){
    getRestaurant();
  }

  void getRestaurant()async{
    try{
      state=GetRestaurantLoading();
      entity=await repository.getRestaurant(ref);
      if(entity!=null && entity!.response=="Success"){
        state=GetRestaurantResult(entity:entity!);
      }
    }
    catch(e){
      print(e);
    }

  }


}