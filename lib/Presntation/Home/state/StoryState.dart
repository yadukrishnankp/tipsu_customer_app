
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/HomeFeedRepository.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Domain/model/get_post_home_entity.dart';
import '../../../Domain/model/self_post_entity.dart';

final storyProvider = StateNotifierProvider<StoryNotifier,StoryState >((ref) {
  ref.watch(bearerProvider);
  return StoryNotifier(ref);
});

abstract class StoryState{}

class StoryInitial extends StoryState{

}
class StoryLoading extends StoryState{}
class StoryResult extends StoryState{
  final SelfPostEntity entity;

  StoryResult({required this.entity});
}
class StoryError extends StoryState{}


class StoryNotifier extends StateNotifier<StoryState> {
  SelfPostEntity? entity;

  final Ref ref;
  String currentPage="1";
  String totalPage="0";
  bool isGettingMorePost=false;
  StoryNotifier(this.ref) : super(StoryInitial()){
    getPost();
  }

  HomeFeedRepository repository=HomeFeedRepository();

  getPost()async{
    try{
      state=StoryLoading();
      entity=await repository.getStory(ref);
      if(entity!=null){
        if(entity!.response=="Success" && entity!.postlist!.length!=0){
          state=StoryResult(entity: entity!);
        }

      }
    }
    catch(e){
      print(e);
      state=StoryError();
    }

  }




}