


import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Domain/model/get_search_by_id_entity.dart';

final searchResultProvider = StateNotifierProvider.autoDispose.family<SearchResultNotifier,SearchResultState,String >((ref,categoryId) {
  return SearchResultNotifier(ref: ref,categoryId: categoryId);
});

abstract class SearchResultState{}

class SearchResultInitial extends SearchResultState{}

class SearchResultLoading extends SearchResultState{}

class SearchResultResults extends SearchResultState{
  final GetSearchByIdEntity entity;

  SearchResultResults({required this.entity});
}

class SearchResultNotifier extends StateNotifier<SearchResultState> {
  final Ref ref;
  final String categoryId;
  GetSearchByIdEntity? entity;
  MenuRepository repository=MenuRepository();
  SearchResultNotifier({required this.categoryId, required this.ref}) : super(SearchResultInitial()){
    resultById(ref,categoryId);
  }

  void resultById(Ref ref,String categoryId)async{
    try{
      state =SearchResultLoading();
      entity=await repository.searchItemById(ref, categoryId);
      if(entity!=null ){
        state=SearchResultResults(entity: entity!);
      }
    }
    catch(e){
      print(e);
    }
  }


}