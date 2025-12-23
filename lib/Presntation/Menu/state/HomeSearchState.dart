

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/MenuRepository.dart';
import '../../../Domain/model/menu_search_result_entity.dart';

final menuSearchProvider = StateNotifierProvider<MenuSearchNotifier,MenuSearchState >((ref) {
  return MenuSearchNotifier(ref: ref);
});

abstract class MenuSearchState{}

class MenuSearchInitial extends MenuSearchState{}

class MenuSearchLoading extends MenuSearchState{}

class MenuSearchResults extends MenuSearchState{
  final MenuSearchResultEntity entity;

  MenuSearchResults({required this.entity});
}

class MenuSearchNotifier extends StateNotifier<MenuSearchState> {
  final Ref ref;
  MenuSearchResultEntity? entity;
  MenuRepository repository=MenuRepository();
  MenuSearchNotifier({required this.ref}) : super(MenuSearchInitial()){

  }

  void search(String key,WidgetRef ref)async{
    try{
      state =MenuSearchLoading();
      entity=await repository.searchMenu(ref, key);
      if(entity!=null){
        state=MenuSearchResults(entity: entity!);
      }
    }
    catch(e){
      print(e);
    }
  }

  setInitial(){
    state=MenuSearchInitial();
  }


}