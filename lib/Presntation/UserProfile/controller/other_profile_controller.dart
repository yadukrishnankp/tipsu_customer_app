import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/NotificationRepository.dart';
import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/other_profile_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

class OtherProfileController{
  UserProfileRepository repository=UserProfileRepository();
  String type="";
  ValueNotifier<String> typeNotifier=ValueNotifier("");
  bool profileLoading=false;
  bool selfPostLoading=false;
  bool tagPostLoading=false;
  String selfPostPage="1";
  String selfPostTotalPage="0";
  String tagPostPage="1";
  String tagPostTotalPage="0";
  ValueNotifier<OtherProfileEntity> otherProfileData=ValueNotifier(OtherProfileEntity());
  ValueNotifier<SelfPostEntity> selfPostData=ValueNotifier(SelfPostEntity());
  ValueNotifier<SelfPostEntity> tagedPostData=ValueNotifier(SelfPostEntity());
  NotificationRepo notificationRepo=NotificationRepo();

  getProfile(WidgetRef ref,String uid,String loginId)async{
    try{
      profileLoading=true;
      OtherProfileEntity? entity=await repository.getOtherProfile(ref, uid, loginId);
      profileLoading=false;
      if(entity!=null){
        if(entity.response=="Success"){
          if(entity.userprofiledetails!.length!=0){
            type="user";
            typeNotifier.value="user";
            getPost(uid, loginId, ref);
          }
          else if(entity.restprofiledetails!.length!=0){
            type="restaurant";
            typeNotifier.value="restaurant";
            getPost(uid, loginId, ref);
            getTagedPost(uid, loginId, ref);
          }
        }
        otherProfileData.value=entity;
      }
    }
    catch(e){
      print(e);
    }
  }

 Future<bool> addFollowing(WidgetRef ref,String fuid,String floginId)async{
    bool val=false;
    try{
      ResMessEntity? entity= await repository.addFollowing(ref, fuid, floginId);
      if(entity!=null){
        if(entity.response=="Success" && entity.message=="Followed successfully"){
          val=true;
        }
      }
    }
    catch(e){

    }
    return val;
  }

  Future<bool> removeFollowing(WidgetRef ref,String fuid,String floginId)async{
    bool val=false;
    try{
      ResMessEntity? entity= await repository.removeFollower(ref, fuid, floginId,"Following");
      if(entity!=null){
        if(entity.response=="Success" && entity.message=="Removed successfully"){
          val=true;
        }
      }
    }
    catch(e){

    }
    return val;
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
          ref, reid, reLoginId, "Started Following You", "Started Following You", "user", "user", rid, rlLoginId, postId, "", "");
      if(entity!=null && entity.response.toString()=="Success"){
        ChatUserModel? userModel=await getUser(reLoginId.toString());
        if(userModel!=null){
          String from=ref.read(userDataProvider.notifier).state.logindetails!.username.toString();
          String title=" ${from.toString()}"+"Started Follwoing You".toString();
          FirebaseAuthRepository.sendPushNotification(userModel, "Follows you", ref,title);
        }
      }

    }
    catch(e){

    }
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


  getPost(String uid,String loginId,WidgetRef ref)async {
    try{
      selfPostLoading=true;
      SelfPostEntity? entity=await repository.getOtherPost(ref, selfPostPage,uid,loginId);
      selfPostLoading=false;
      if(entity!=null){
        if(entity!.response=="Success"){
          selfPostPage=entity!.nextpage.toString();
          selfPostTotalPage=entity!.totalPages.toString();
        }
        selfPostData.value=entity;
      }
    }
    catch(e){
      print(e);
    }
  }
  getMorePost(String uid,String loginId,WidgetRef ref)async {
    try{
      selfPostLoading=true;
      SelfPostEntity? entity=await repository.getOtherPost(ref, selfPostPage,uid,loginId);
      selfPostLoading=false;
      List<SelfPostPostlist> oldList=selfPostData.value.postlist!;
      if(entity!=null){
        if(entity!.response=="Success"){
          List<SelfPostPostlist> newList=entity.postlist!;
         selfPostData.value= selfPostData.value.copyWith(postlist: [...oldList,...newList]);
          selfPostPage=entity!.nextpage.toString();
          selfPostTotalPage=entity!.totalPages.toString();
        }

      }
    }
    catch(e){
      print(e);
    }
  }

  getTagedPost(String uid,String loginId,WidgetRef ref)async {
    try{
      tagPostLoading=true;
      SelfPostEntity? entity=await repository.getTagedPost(ref, selfPostPage,uid,loginId);
      tagPostLoading=false;
      if(entity!=null){
        if(entity!.response=="Success"){
          tagPostPage=entity!.nextpage.toString();
          tagPostTotalPage=entity!.totalPages.toString();
        }
        tagedPostData.value=entity;
      }
    }
    catch(e){
      print(e);
    }
  }
  getTagedMorePost(String uid,String loginId,WidgetRef ref)async {
    try{
      tagPostLoading=true;
      SelfPostEntity? entity=await repository.getTagedPost(ref, tagPostPage,uid,loginId);
      tagPostLoading=false;
      List<SelfPostPostlist> oldList=tagedPostData.value.postlist!;
      if(entity!=null){
        if(entity!.response=="Success"){
          List<SelfPostPostlist> newList=entity.postlist!;
          tagedPostData.value= tagedPostData.value.copyWith(postlist: [...oldList,...newList]);
          tagPostPage=entity!.nextpage.toString();
          tagPostTotalPage=entity!.totalPages.toString();
        }

      }
    }
    catch(e){
      print(e);
    }
  }
}