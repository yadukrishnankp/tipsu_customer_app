
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/RestaurantMenuRepository.dart';
import '../../../Domain/model/get_menu_restaurant_entity.dart';


final getRestaurantSingleProvider = StateNotifierProvider.autoDispose.family<GetRestaurantSingleNotifier,GetRestaurantSingleState, RestaurantFamily>((ref,family) {
  return GetRestaurantSingleNotifier(ref:  ref,family: family);
});

abstract class GetRestaurantSingleState{}

class GetRestaurantSingleInitial extends GetRestaurantSingleState{}

class GetRestaurantSingleLoading extends GetRestaurantSingleState{

}

class GetRestaurantSingleResult extends GetRestaurantSingleState{
  final GetMenuRestaurantEntity entity;

  GetRestaurantSingleResult({required this.entity});
}

class GetRestaurantSingleNotifier extends StateNotifier<GetRestaurantSingleState> {
  final Ref ref;
  final RestaurantFamily family;
  RestaurantMenuRepository repository=RestaurantMenuRepository();
  GetMenuRestaurantEntity? entity;
  GetRestaurantSingleNotifier({required this.family, required this.ref}) : super(GetRestaurantSingleInitial()){
    getRestaurantSingle();
  }

  getRestaurantSingle()async{
    try{
      state=GetRestaurantSingleLoading();
      // entity=await repository.getRestaurantSingle(ref,family.rid , family.rLogid);
      if(entity!=null && entity!.response=="Success"){
        state=GetRestaurantSingleResult(entity: entity!);
      }
    }
    catch(e){
      print(e);
    }
  }


}

class RestaurantFamily{
  final String rid;
  final String rLogid;

  RestaurantFamily({required this.rid, required this.rLogid});
}