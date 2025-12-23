

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Domain/model/get_category_entity.dart';


final getCategoryMenuProvider = StateNotifierProvider<GetCategoryNotifier,GetCategoryState >((ref) {
  return GetCategoryNotifier(ref: ref);
});

abstract class GetCategoryState{}

class GetCategoryInitial extends GetCategoryState{}

class GetCategoryLoading extends GetCategoryState{}

class GetCategoryResults extends GetCategoryState{
  final GetCategoryEntity entity;

  GetCategoryResults({required this.entity});
}

class GetCategoryNotifier extends StateNotifier<GetCategoryState> {
  final Ref ref;
  GetCategoryEntity? entity;
  MenuRepository repository=MenuRepository();
  GetCategoryNotifier({required this.ref}) : super(GetCategoryInitial()){
    getCategory();
  }

  void getCategory()async{
    try{
      state =GetCategoryLoading();
      entity=await repository.getCategory(ref);
      if(entity!=null && entity!.response=="Success"){
        state=GetCategoryResults(entity: entity!);
      }
    }
    catch(e){
      print(e);
    }
  }


}