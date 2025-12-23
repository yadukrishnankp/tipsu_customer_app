
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Domain/model/get_category_entity.dart';
import '../../../Domain/model/menu_deals_of_the_day_entity.dart';
import '../ui/deals_of_the_day_tile.dart';

final getDealsOfTheDayMenuProvider = StateNotifierProvider<GetDealsOfTheDayNotifier,GetDealsOfTheDayState >((ref) {
  return GetDealsOfTheDayNotifier(ref: ref);
});

abstract class GetDealsOfTheDayState{}

class GetDealsOfTheDayInitial extends GetDealsOfTheDayState{}

class GetDealsOfTheDayLoading extends GetDealsOfTheDayState{}

class GetDealsOfTheDayResults extends GetDealsOfTheDayState{
  final MenuDealsOfTheDayEntity entity;
  final List<Widget> itemList;

  GetDealsOfTheDayResults({required this.itemList, required this.entity});
}

class GetDealsOfTheDayNotifier extends StateNotifier<GetDealsOfTheDayState> {
  final Ref ref;
  MenuDealsOfTheDayEntity? entity;
  MenuRepository repository=MenuRepository();
  GetDealsOfTheDayNotifier({required this.ref}) : super(GetDealsOfTheDayInitial()){
    getDealsOfTheDay();
  }

  void getDealsOfTheDay()async{
    try{
       List<Widget> itemList=[];
      state =GetDealsOfTheDayLoading();
      entity=await repository.dealsOfTheDay(ref);
      if(entity!=null && entity!.response=="Success"){
        if(entity!.dealslidt!.length!=0){
          entity!.dealslidt!.forEach((element) {
            itemList.add(DealsOfTheDayTile(entity: element,));
          });
          state=GetDealsOfTheDayResults(itemList: itemList, entity: entity!);
        }
        // state=GetDealsOfTheDayResults(entity: entity!);
      }
    }
    catch(e){
      print(e);
    }
  }


}