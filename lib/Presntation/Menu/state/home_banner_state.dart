


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/Menu/ui/home_banner_tile.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Domain/model/home_banner_entity.dart';

final homeBannerProvider = StateNotifierProvider<HomeBannerNotifier,HomeBannerState >((ref) {
  return HomeBannerNotifier(ref: ref);
});

abstract class HomeBannerState{}

class HomeBannerInitial extends HomeBannerState{}

class HomeBannerLoading extends HomeBannerState{}

class HomeBannerResults extends HomeBannerState{
  final HomeBannerEntity entity;
  final List<Widget> itemList;

  HomeBannerResults({required this.itemList, required this.entity});
}

class HomeBannerNotifier extends StateNotifier<HomeBannerState> {
  final Ref ref;
  HomeBannerEntity? entity;
  MenuRepository repository=MenuRepository();
  HomeBannerNotifier({required this.ref}) : super(HomeBannerInitial()){
    getDealsOfTheDay();
  }

  void getDealsOfTheDay()async{
    try{
      List<Widget> itemList=[];
      state =HomeBannerLoading();
      entity=await repository.getHomeBanner(ref);
      if(entity!=null && entity!.response=="Success"){
        if(entity!.banners!.length!=0){
          entity!.banners!.forEach((element) {
            itemList.add(HomeBannerTile(entity: element,));
          });
          state=HomeBannerResults(itemList: itemList, entity: entity!);
        }
        // state=GetDealsOfTheDayResults(entity: entity!);
      }
    }
    catch(e){
      print(e);
    }
  }


}