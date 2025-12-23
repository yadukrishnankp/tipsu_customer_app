import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AddPostRepository.dart';

import '../../../Domain/model/food_list_entity.dart';

final getFoodProvider = StateNotifierProvider.family.autoDispose<GetFoodNotifier,GetFoodState,GetFoodFamily >((ref,family) {
  return GetFoodNotifier(ref: ref,family:family );
});

abstract class GetFoodState{}

class GetFoodInitial extends GetFoodState{}

class GetFoodResults extends GetFoodState{
  final FoodListEntity entity;

  GetFoodResults({required this.entity});
}

class GetFoodLoading extends GetFoodState{}

class GetFoodNotifier extends StateNotifier<GetFoodState> {
  final Ref ref;
  final GetFoodFamily family;

  GetFoodNotifier({required this.family, required this.ref}) : super(GetFoodInitial()){
    getFood();
  }
  FoodListEntity? entity;
  AddPostRepository repository=AddPostRepository();

  getFood()async{
    try{
      state =GetFoodLoading();
      entity=await repository.getFoodList(ref, family.rid, family.logId);
      if(entity!=null){
        state=GetFoodResults(entity: entity!);
      }
    }
    catch(e){
      print(e);
    }
  }


}

class GetFoodFamily{
  final String rid;
  final String logId;

  GetFoodFamily({required this.rid, required this.logId});
}