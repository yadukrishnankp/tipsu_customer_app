import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/UserProfileRepository.dart';

import '../../../Domain/model/get_followers_entity.dart';
import '../../../Domain/model/get_following_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';

class FollowersAndFollowingController{
  ValueNotifier<GetFollowersEntity> followerData=ValueNotifier(GetFollowersEntity());
  ValueNotifier<GetFollowingEntity> followingData=ValueNotifier(GetFollowingEntity());
 bool followerLoading=false;
 bool followingLoading=false;
  UserProfileRepository repository=UserProfileRepository();
  getFollowers(WidgetRef ref,String fId,String fLogInId,bool isSelf)async{
    try{
      followerLoading=true;
      GetFollowersEntity? entity=await repository.getFollowers(ref, fId, fLogInId, isSelf);
      followerLoading=false;
      if(entity!=null){
        followerData.value=entity;
      }
    }
    catch(e){

    }
  }
  getFolloweing(WidgetRef ref,String fId,String fLogInId,bool isSelf)async{
    try{
      followingLoading=true;
      GetFollowingEntity? entity=await repository.getFollowing(ref, fId, fLogInId,isSelf);
      followingLoading=false;
      if(entity!=null){
        followingData.value=entity;
      }
    }
    catch(e){

    }
  }

  Future<bool> addFollowing(WidgetRef ref,String fuid,String floginId,)async{
    bool val=false;
    try{
      ResMessEntity? entity= await repository.addFollowing(ref, fuid, floginId);
      if(entity!=null){
        if(entity.response=="Success" && entity.message=="Followed successfully"){
          val=true;
          return val;
        }
      }
    }
    catch(e){

    }
    return val;
  }

  Future<bool> removeFollowing(WidgetRef ref,String fuid,String floginId,String type)async{
    bool val=false;
    try{
      ResMessEntity? entity= await repository.removeFollower(ref, fuid, floginId,type);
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



}