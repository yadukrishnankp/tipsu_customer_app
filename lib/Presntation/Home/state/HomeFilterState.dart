
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/HomeFeedRepository.dart';
import '../../../Domain/model/get_filter_list_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';
import 'HomeFeedPostState.dart';

final filterProvider = StateNotifierProvider<FilterNotifier,FilterState >((ref) {
  ref.watch(bearerProvider);
  return FilterNotifier(ref);
});

abstract class FilterState{}

class FilterInitial extends FilterState{

}
class FilterLoading extends FilterState{}
class FilterResult extends FilterState{
  final GetFilterListEntity entity;
  final String selected;

  FilterResult({required this.selected, required this.entity});
}
class FilterError extends FilterState{}


class FilterNotifier extends StateNotifier<FilterState> {
  GetFilterListEntity? entity;

  final Ref ref;
  String selectedId="";
  bool isGettingMorePost=false;
  FilterNotifier(this.ref) : super(FilterInitial()){
    getFilter();
  }

  HomeFeedRepository repository=HomeFeedRepository();

  getFilter()async{
    try{
      state=FilterLoading();
      entity=await repository.getFilter(ref);
      if(entity!=null){
        if(entity!.response=="Success" && entity!.filterlist!.length!=0){
          state=FilterResult(entity: entity!,selected: selectedId);
        }

      }
    }
    catch(e){
      print(e);
      state=FilterError();
    }

  }
   onSelectChip(String id)async{
    state=FilterResult(selected: id, entity: entity!);
    ref.read(homeFeedPostProvider.notifier).currentPage=await "1";
    ref.read(homeFeedPostProvider.notifier).totalPage= await "0";
    ref.read(homeFeedPostProvider.notifier).type=await "Filter";
    ref.read(homeFeedPostProvider.notifier).interestId=await id.toString();
    ref.read(homeFeedPostProvider.notifier).getPost();
   }




}