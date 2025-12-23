
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Domain/model/get_category_entity.dart';
import '../../../Domain/model/menu_deals_of_the_day_entity.dart';
import '../../../Domain/model/top_rated_restaurant_entity.dart';
import '../ui/deals_of_the_day_tile.dart';

final topRatedRestaurantMenuProvider = StateNotifierProvider<TopRatedRestaurantNotifier,TopRatedRestaurantState >((ref) {
  return TopRatedRestaurantNotifier(ref: ref);
});

abstract class TopRatedRestaurantState{}

class TopRatedRestaurantInitial extends TopRatedRestaurantState{}

class TopRatedRestaurantLoading extends TopRatedRestaurantState{}

class TopRatedRestaurantResults extends TopRatedRestaurantState{
  final TopRatedRestaurantEntity entity;


  TopRatedRestaurantResults({ required this.entity});
}

class TopRatedRestaurantNotifier extends StateNotifier<TopRatedRestaurantState> {
  final Ref ref;
  TopRatedRestaurantEntity? entity;
  MenuRepository repository=MenuRepository();
  TopRatedRestaurantNotifier({required this.ref}) : super(TopRatedRestaurantInitial()){
    getTopRatedRestaurant();
  }

  void getTopRatedRestaurant()async {
    try {
      state = TopRatedRestaurantLoading();
      entity = await repository.topRatedRestaurants(ref);
      if (entity != null && entity!.response == "Success") {
        state = TopRatedRestaurantResults(entity: entity!);
      }
      // state=GetDealsOfTheDayResults(entity: entity!);
    }

    catch (e) {
      print(e);
    }
  }

}