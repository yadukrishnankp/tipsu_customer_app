
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/HomeFeedRepository.dart';
import 'package:tipsu_user_app/Presntation/Dialog/custom_toast.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Domain/model/get_post_home_entity.dart';

final homeFeedPostProvider = StateNotifierProvider<HomeFeedPostNotifier,HomeFeedPostState >((ref) {
  ref.watch(bearerProvider);
  return HomeFeedPostNotifier(ref);
});

abstract class HomeFeedPostState{}

class HomeFeedPostInitial extends HomeFeedPostState{

}
class HomeFeedPostLoading extends HomeFeedPostState{}
class HomeFeedPostResult extends HomeFeedPostState{
  final GetPostHomeEntity entity;

  HomeFeedPostResult({required this.entity});
}
class HomeFeedPostError extends HomeFeedPostState{}


class HomeFeedPostNotifier extends StateNotifier<HomeFeedPostState> {
  GetPostHomeEntity? entity;

  final Ref ref;
   String currentPage="1";
   String totalPage="0";
   String type="";
   String interestId="";
   bool isGettingMorePost=false;
  HomeFeedPostNotifier(this.ref) : super(HomeFeedPostInitial()){
    getPost();
  }

  HomeFeedRepository repository=HomeFeedRepository();

  getPost()async{
    try{
      state=HomeFeedPostLoading();
      entity=await repository.getPost(ref,currentPage,type,interestId);
      if(entity!=null){
        if(entity!.response=="Success"){
          currentPage=entity!.nextpage.toString();
          totalPage=entity!.totalPages.toString();
        }
        else if(entity!.response.toString()=="Error"||entity!.response.toString()=="Warning"){
          if(entity!.message.toString()=="no data found"){
            CustomToast().messageToast("No posts found for this location");
          }
          else{
            CustomToast().messageToast(entity!.message.toString());
          }
        }
        state=HomeFeedPostResult(entity: entity!);
      }
    }
    catch(e){
      print(e);
      state=HomeFeedPostError();
    }

  }
  getMorePost()async{
    try{
      List<GetPostHomePostlist>? oldPostList=entity!.postlist;
      isGettingMorePost=true;
      GetPostHomeEntity? moreEntity=await repository.getPost(ref,currentPage,type,interestId);
      isGettingMorePost=false;
      if(moreEntity!=null){
        if(moreEntity!.response=="Success"){
          List<GetPostHomePostlist>? newPostList=moreEntity!.postlist;
          entity=entity!.copyWith(postlist: [...oldPostList!,...newPostList!]);
          currentPage=moreEntity!.nextpage.toString();
          totalPage=moreEntity!.totalPages.toString();
        }
        else if(entity!.response.toString()=="Error"||entity!.response.toString()=="Warning"){
          CustomToast().messageToast(entity!.message.toString());
        }
        state=HomeFeedPostResult(entity: entity!);
      }
    }
    catch(e){
      print(e);
      state=HomeFeedPostError();
    }

  }




}