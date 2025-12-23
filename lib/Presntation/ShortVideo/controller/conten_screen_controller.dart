import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/NotificationRepository.dart';
import '../../../Data/Remote/Repository/post_inter_repo.dart';
import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

class ContentScreenController{
  final GetPostListPostlist entity;

  ContentScreenController({required this.entity});
  PostInterRepository postInterRepository=PostInterRepository();
  NotificationRepo notificationRepo=NotificationRepo();



  Future<bool> likePost(WidgetRef ref,String postId)async{
    bool val =false;
    try{
      ResMessEntity? entity=await postInterRepository.postLike(ref, postId);
      if(entity!=null){
        if(entity.response=="Success" && entity.message=="Liked successfully"){
          val=true;
        }
        else if(entity.response=="Success" && entity.message=="Unliked successfully"){
          val=false;
        }
        else{
          val=false;
        }
      }
      return val;
    }
    catch(e){

    }
    return val;
  }

  Future<ChatUserModel?> getUser(String id)async{
    try{
      ChatUserModel? chatUserModel=await FirebaseAuthRepository.getUser(id);
      return chatUserModel;
    }
    catch(e){
      print(e.toString());
    }
  }

  addNotification(
      WidgetRef ref,
      String reid,
      String reLoginId,
      String rid,
      String rlLoginId,
      String postId
      )async{
    try{

      ResMessEntity? entity =await notificationRepo.sendNotification(
          ref, reid, reLoginId, "Liked your post", "Liked your post", "post", "user", rid, rlLoginId, postId, "", "");
      if(entity!=null && entity.response.toString()=="Success"){
        ChatUserModel? userModel=await getUser(reLoginId.toString());
        if(userModel!=null){
          String from=ref.read(userDataProvider.notifier).state.logindetails!.username.toString();
          String title=" ${from.toString()}"+"Liked your post".toString();
          FirebaseAuthRepository.sendPushNotification(userModel, "Liked your post", ref,title);
        }
      }

    }
    catch(e){

    }
  }
}