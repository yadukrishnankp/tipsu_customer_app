import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/get_followers_entity.dart';
import '../../../Domain/model/get_following_entity.dart';
import '../../../Domain/model/get_restaurant_profile_edit_entity.dart';
import '../../../Domain/model/get_restaurant_profile_entity.dart';
import '../../../Domain/model/other_profile_entity.dart';
import '../../../Domain/model/profile_details_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../../Domain/model/user_profile_details_entity.dart';
import '../../../Domain/model/user_profile_entity.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';

class UserProfileRepository {
  Dio _dio = Dio(DioConfig.options);

  Future<UserProfileEntity?> getUserProfile(Ref ref) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      print("userdata" + uId.toString() + loginId.toString());
      final response = await _dio.post('apiuser/getselfprofile',
          data: {"uloginid": loginId, "uid": uId});
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<UserProfileEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<UserProfileDetailsEntity?> getUserDetails(WidgetRef ref,String uid,String loginId) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('apiuser/getuserprofile',
          data: {"loginid": loginId, "profileid": uid});
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<UserProfileDetailsEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<GetFollowersEntity?> getFollowers(WidgetRef ref,String fId,String fLogInId,bool isSelf) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      Map<String,dynamic> self={
        "uloginid": loginId,
        "uid": uId,
        "fid":fId,
        "floginid":fLogInId,
        "type":""
      };
      Map<String,dynamic> other={
        "uloginid": fLogInId,
        "uid": fId,
        "fid":uId,
        "floginid":loginId,
        "type":"Others"
      };
      final response = await _dio.post('apifollow/getselfFollowers',
      data:isSelf==true?self:other ,
      //     data: {
      //   "uloginid": loginId,
      //       "uid": uId,
      //       "fid":fId,
      //       "floginid":fLogInId,
      //       "type":""
      // }
      );
      if (response.statusCode == 200) {
        var data = response.data;
        print("followers" + data.toString());
        return JsonConvert.fromJsonAsT<GetFollowersEntity>(data);
      }
    } on DioException catch (e) {
      print("followers"+e.response.toString());
    }
  }

  Future<GetFollowingEntity?> getFollowing(WidgetRef ref,String fId,String fLogInId,bool isSelf) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      Map<String,dynamic> self={
        "uloginid": loginId,
        "uid": uId,
        "fid":fId,
        "floginid":fLogInId,
        "type":""
      };
      Map<String,dynamic> other={
        "uloginid": fLogInId,
        "uid": fId,
        "fid":uId,
        "floginid":loginId,
        "type":"Others"
      };
      final response = await _dio.post('apifollow/getselfFollowing',
          data: isSelf==true?self:other,
          // data: {
          //   "uloginid": loginId,
          //   "uid": uId,
          //   "fid":fId,
          //   "floginid":fLogInId,
          //   "type":""
          // }
          );
      if (response.statusCode == 200) {
        var data = response.data;
        print("followers" + data.toString());
        return JsonConvert.fromJsonAsT<GetFollowingEntity>(data);
      }
    } on DioException catch (e) {
      print("followers"+e.response.toString());
    }
  }





  Future<ResMessEntity?> removeFollower(WidgetRef ref,String fUid,String fLoginId,String type)async{
    try {
      final token = ref
          .read(bearerProvider.notifier)
          .state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref
              .read(userDataProvider.notifier)
              .state
              .logindetails!
              .profileid;
      final loginId =
          ref
              .read(userDataProvider.notifier)
              .state
              .logindetails!
              .loginId;
      final response = await _dio.post('apifollow/removeuserfollower',
          data: {
        "uloginid": loginId,
            "uid": uId,
            "fuid":fUid,
            "floginid":fLoginId,
            "type":type
      });
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){

    }
  }

  Future<ResMessEntity?> addFollowing(WidgetRef ref,String fUid,String fLoginId,)async{
    try {
      final token = ref
          .read(bearerProvider.notifier)
          .state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref
              .read(userDataProvider.notifier)
              .state
              .logindetails!
              .profileid;
      final loginId =
          ref
              .read(userDataProvider.notifier)
              .state
              .logindetails!
              .loginId;
      final response = await _dio.post('apifollow/add',
          data: {
            "uloginid": loginId,
            "uid": uId,
            "fuid":fUid,
            "floginid":fLoginId,
          });
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){

    }
  }



  Future<OtherProfileEntity?> getOtherProfile(WidgetRef ref,String fuid,String floginId) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final response = await _dio.post('apiuser/getothersprofile',
          data: {
        "uloginid": loginId,
            "userid": uId,
            "fuid":fuid,
            "floginid":floginId
      });
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<OtherProfileEntity>(data);
      }
    } on DioException catch (e) {
      print("profileData" +e.response.toString());
    }
  }

  Future<SelfPostEntity?> getSelfPost(Ref ref,String page ) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('apiuser/get_selfpost',
          data: {"uloginid": loginId, "uid": uId,"page":page});
      if (response.statusCode == 200) {
        var data = response.data;
        print("seltfPost" + data.toString());
        return JsonConvert.fromJsonAsT<SelfPostEntity>(data);
      }
    } on DioException catch (e) {
      print("seltfPost"+e.response.toString());
    }
  }

  Future<SelfPostEntity?> getOtherPost(WidgetRef ref,String page,String uid,String loginId ) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('apiuser/get_selfpost',
          data: {"uloginid": loginId, "uid": uid,"page":page});
      if (response.statusCode == 200) {
        var data = response.data;
        print("seltfPost" + data.toString());
        return JsonConvert.fromJsonAsT<SelfPostEntity>(data);
      }
    } on DioException catch (e) {
      print("seltfPost"+e.response.toString());
    }
  }
  Future<SelfPostEntity?> getTagedPost(WidgetRef ref,String page,String uid,String loginId ) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('api_restaurant/gettaggedrestaurantposts',
          data: {"rloginid": loginId, "rid": uid,"page":page});
      if (response.statusCode == 200) {
        var data = response.data;
        print("seltfPost" + data.toString());
        return JsonConvert.fromJsonAsT<SelfPostEntity>(data);
      }
    } on DioException catch (e) {
      print("seltfPost"+e.response.toString());
    }
  }
  Future<SelfPostEntity?> getTagedPostRest(Ref ref,String page,) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final response = await _dio.post('api_restaurant/gettaggedrestaurantposts',
          data: {"rloginid": loginId, "rid": uId,"page":page});
      if (response.statusCode == 200) {
        var data = response.data;
        print("seltfPost" + data.toString());
        return JsonConvert.fromJsonAsT<SelfPostEntity>(data);
      }
    } on DioException catch (e) {
      print("seltfPost"+e.response.toString());
    }
  }

  Future<SelfPostEntity?> getSavedPost(Ref ref,String page ) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('savedvideos/get',
          data: {"loginid": loginId, "userid": uId,"page":page});
      if (response.statusCode == 200) {
        var data = response.data;
        print("savedPost" + data.toString());
        return JsonConvert.fromJsonAsT<SelfPostEntity>(data);
      }
    } on DioException catch (e) {
      print("savedPost"+e.response.toString());
    }
  }


  Future<GetRestaurantProfileEntity?> getRestaurantProfile(Ref ref) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      print("userdata" + uId.toString() + loginId.toString());
      final response = await _dio.post('api_restaurant/getrestaurantselfprofile',
          data: {"rloginid": loginId, "rid": uId});
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<GetRestaurantProfileEntity>(data);
      }
    } catch (e) {
      // print(e);
    }
  }

  Future<ProfileDetailsEntity?> getUserProfileEdit(WidgetRef ref) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      print("userdata" + uId.toString() + loginId.toString());
      final response = await _dio
          .post('apiuser/getbyid', data: {"uloginid": loginId, "uid": uId});
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<ProfileDetailsEntity>(data);
      }
    } catch (e) {
      // print(e);
    }
  }

  Future<GetRestaurantProfileEditEntity?> getRestaurantProfileEdit(WidgetRef ref) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      print("userdata" + uId.toString() + loginId.toString());
      final response = await _dio
          .post('api_restaurant/get_restaurantprofilebyid', data: {"rloginid": loginId, "rid": uId});
      if (response.statusCode == 200) {
        var data = response.data;
        print("profileData" + data.toString());
        return JsonConvert.fromJsonAsT<GetRestaurantProfileEditEntity>(data);
      }
    } catch (e) {
      // print(e);
    }
  }

  Future<ResMessEntity?> editUserProfile(WidgetRef ref,
      String email,
      String name,
      String gender,
      String dob,
      String phone,
      String bio,
      String username
      ) async {
    try{
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      FormData data=FormData.fromMap({
        "uid":uId,
        "uloginid":loginId,
        "email":email,
        "name":name,
        "gender":gender,
        "dob":dob,
        "phone":phone,
        "profile":"undefined",
        "bio":bio,
        "username":username
      });
      final response=await _dio.post('apiuser/editprofile',
      data:data );
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<ResMessEntity?> editRestaurantProfile(WidgetRef ref,
      String name,
      String phone,
      String bio,
      String username,
      String website
      ) async {
    try{
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;

      final response=await _dio.post('api_restaurant/edit_restaurantprofile',
          data:{
            "rid":uId,
            "rloginid":loginId,
            "profilename":name,
            "profile_contactno":phone,
            "bio":bio,
            "username":username,
            "website":website,
          } );
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<ResMessEntity?>changeProfileImage(WidgetRef ref,File file)async{
    try{
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      FormData data=FormData.fromMap({
        "uid":uId,
        "uloginid":loginId,
        "profile":await MultipartFile.fromFile(file.path, filename: file.path.split('/').last)
      });
      final response=await _dio.post('apiuser/updateprofileimage',data: data);
      if(response.statusCode==200){
        var data=response.data;
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }
  Future<ResMessEntity?>changeProfileRestaurantImage(WidgetRef ref,File file)async{
    try{
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      FormData data=FormData.fromMap({
        "rid":uId,
        "rloginid":loginId,
        "profile":await MultipartFile.fromFile(file.path, filename: file.path.split('/').last)
      });
      final response=await _dio.post('api_restaurant/updaterestaurantprofile',data: data);
      if(response.statusCode==200){
        var data=response.data;
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }
}
