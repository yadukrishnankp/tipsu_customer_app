

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/SearchRepository.dart';
import '../../../Domain/model/search_results_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final searchUserProvider = StateNotifierProvider<
    SearchUserNotifier,
    SearchUserState>((ref) {
  ref.watch(bearerProvider);
  return SearchUserNotifier(ref: ref);
});


abstract class SearchUserState {}

class SearchUserInitial extends SearchUserState {}

class SearchUserLoading extends SearchUserState {}

class SearchUserResult extends SearchUserState {
  final SearchResultsEntity entity;

  SearchUserResult({required this.entity});
}

class SearchUserError extends SearchUserState {}

class SearchUserNotifier extends StateNotifier<SearchUserState> {
  final Ref ref;
  SearchResultsEntity? entity;
  SearchRepository repository = SearchRepository();

  SearchUserNotifier({required this.ref}) : super(SearchUserInitial()) {


  }


  getSearchResult(WidgetRef ref,String key) async {
    try{
      state = SearchUserLoading();
      entity = await repository.homeSearch(ref, key, "User");
      if (entity != null) {
        state = SearchUserResult(entity: entity!);
      }
    }
    catch(e){
      // state=SearchRestaurantError();
    }
  }

  reset()=>state=SearchUserInitial();

}