

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/SearchRepository.dart';
import '../../../Domain/model/search_results_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final searchFoodProvider = StateNotifierProvider<
    SearchFoodNotifier,
    SearchFoodState>((ref) {
  ref.watch(bearerProvider);
  return SearchFoodNotifier(ref: ref);
});


abstract class SearchFoodState {}

class SearchFoodInitial extends SearchFoodState {}

class SearchFoodLoading extends SearchFoodState {}

class SearchFoodResult extends SearchFoodState {
  final SearchResultsEntity entity;

  SearchFoodResult({required this.entity});
}

class SearchFoodError extends SearchFoodState {}

class SearchFoodNotifier extends StateNotifier<SearchFoodState> {
  final Ref ref;
  SearchResultsEntity? entity;
  SearchRepository repository = SearchRepository();

  SearchFoodNotifier({required this.ref}) : super(SearchFoodInitial()) {


  }


  getSearchResult(WidgetRef ref,String key) async {
    try{
      state = SearchFoodLoading();
      entity = await repository.homeSearch(ref, key, "Food");
      if (entity != null) {
        state = SearchFoodResult(entity: entity!);
      }
    }
    catch(e){
      // state=SearchRestaurantError();
    }
  }
  reset()=>state=SearchFoodInitial();


}