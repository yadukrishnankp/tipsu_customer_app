

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/HomeFeedRepository.dart';
import 'package:tipsu_user_app/Presntation/ShortVideo/ui/content_screen.dart';

import '../../../Domain/model/get_post_home_entity.dart';
import '../../../Domain/model/get_post_list_entity.dart';
import '../controller/TipsuShortController.dart';



final TipsuShortProvider = StateNotifierProvider.autoDispose.family<TipsuShortNotifier,TipsuShortState,String>((ref,str) {
  return TipsuShortNotifier(ref: ref);
});

abstract class TipsuShortState {

}

class TipsuShortInitial extends TipsuShortState{}
class TipsuShortLoading extends TipsuShortState{}
class TipsuShortResult extends TipsuShortState{
  final GetPostListEntity entity;

  TipsuShortResult({required this.entity});
}

class TipsuShortError extends TipsuShortState{}

class TipsuShortNotifier extends StateNotifier<TipsuShortState> {
  final Ref ref;
  GetPostListEntity? entity;
  List<Widget> list=[];
  String page="1";
  String totalpage="0";
   WidgetRef? widgetref;
  TipsuShortNotifier({required this.ref}) : super(TipsuShortInitial()){
    print("onconstructor");
  }
  HomeFeedRepository repository=HomeFeedRepository();
  getPostDetails(String postId,String rid,String rLoginId)async{
    print("heyvideo");
    state=TipsuShortLoading();
    entity=await repository.getPostDetails(widgetref!, postId, rid, rLoginId,);
    if(entity!.response=="Success"){
      state=TipsuShortResult(entity: entity!);
      getMorePost();
    }
  }

  getMorePost()async{
    try{
      print("gettingmorepost");
      List<GetPostListPostlist>? oldData=entity!.postlist;
      GetPostListEntity? moreEntity=await repository.getPostList(widgetref!,page);
      if(moreEntity!.response=="Success"){
        page=moreEntity.nextpage.toString();
        totalpage=moreEntity.totalPages.toString();
        List<GetPostListPostlist>? newData=moreEntity!.postlist;
        print("oldCount"+entity!.postlist!.length.toString());
       entity= entity!.copyWith(postlist: [...oldData!,...newData!]);
        print("newCount"+entity!.postlist!.length.toString());
        state=TipsuShortResult(entity: entity!);
      }

    }
    catch(e){
      print(e);
    }
  }


}