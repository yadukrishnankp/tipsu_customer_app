

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/SearchRepository.dart';
import '../../../Domain/model/search_results_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final searchRestaurantProvider = StateNotifierProvider<
    SearchRestaurantNotifier,
    SearchRestaurantState>((ref) {
  ref.watch(bearerProvider);
  return SearchRestaurantNotifier(ref: ref);
});


abstract class SearchRestaurantState {}

class SearchRestaurantInitial extends SearchRestaurantState {}

class SearchRestaurantLoading extends SearchRestaurantState {}

class SearchRestaurantResult extends SearchRestaurantState {
  final SearchResultsEntity entity;

  SearchRestaurantResult({required this.entity});
}

class SearchRestaurantError extends SearchRestaurantState {}

class SearchRestaurantNotifier extends StateNotifier<SearchRestaurantState> {
  final Ref ref;
  SearchResultsEntity? entity;
  SearchRepository repository = SearchRepository();

  SearchRestaurantNotifier({required this.ref}) : super(SearchRestaurantInitial()) {


  }


  getSearchResult(WidgetRef ref,String key) async {
    try{
      state = SearchRestaurantLoading();
      entity = await repository.homeSearch(ref, key, "Restaurant");
      if (entity != null) {
        state = SearchRestaurantResult(entity: entity!);
      }
    }
    catch(e){
      // state=SearchRestaurantError();
    }
  }

  reset()=>state=SearchRestaurantInitial();

}