import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/get_filter_list_entity.dart';
import '../../../Domain/model/get_post_home_entity.dart';
import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../../Presntation/Home/state/FetchLocationState.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';

class HomeFeedRepository{
  Dio _dio = Dio(DioConfig.options);
  Future<GetPostHomeEntity?>getPost(Ref ref,String page,String type,String intrestid)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
     final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
     final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apiviewpost/gethomeposts',
      data: {
        "userid":userId.toString(),
        "uloginid":uLoginId.toString(),
        "long":lng.toString(),
        "lat":lat.toString(),
        "page":page,
        "type":type,
        "intrestid":intrestid,
      });
      if(response.statusCode==200){
        var data=response.data;
        print("postList"+data.toString());
        return JsonConvert.fromJsonAsT<GetPostHomeEntity>(data);
      }
    }
   on DioException catch(e){
     GetPostHomeEntity? entity;
     entity=JsonConvert.fromJsonAsT<GetPostHomeEntity>(e.response!.data);
     if(entity!.response.toString()=="Error" && entity.message=="Token mismatch or Token not found"){
       CustomDialog().sessionExpireDialog(ref);
     }
      print("postList"+e.message.toString());

    }
  }
  Future<GetPostListEntity?>getPostDetails(WidgetRef ref,
      String postid,
      String rid,
      String rloginid,
      )async{
    try{
      print("rid"+rid);
      print("rlogin"+rloginid);
      print("postid"+postid);
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apiviewpost/homepostbyid',
      data: {
        "postid":postid,
        "rid":rid,
        "rloginid":rloginid,
        "userid":userId.toString(),
        "uloginid":uLoginId.toString(),
        "long":lng,
        "lat":lat,
        "page":""
      });
      if(response.statusCode==200){
        var data=response.data;
        print("postList"+data.toString());
        return JsonConvert.fromJsonAsT<GetPostListEntity>(data);
      }
    }
   on DioException catch(e){
      print("postList"+e.response.toString());
    }
  }

  Future<GetPostListEntity?>getPostList(WidgetRef ref,String page
      )async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apiviewpost/homepostbyid',
          data: {
            "postid":"",
            "rid":"",
            "rloginid":"",
            "userid":userId.toString(),
            "uloginid":uLoginId.toString(),
            "long":lng,
            "lat":lat,
            "page":page
          });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<GetPostListEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }
  Future<SelfPostEntity?>getStory(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('story/getstory',
          data: {
            "uid":userId.toString(),
            "uloginid":uLoginId.toString(),
          });
      if(response.statusCode==200){
        var data=response.data;
        print("storydata"+data.toString());
        return JsonConvert.fromJsonAsT<SelfPostEntity>(data);
      }
    }
   on DioException catch(e){
      print("storydata"+e.response.toString());
    }
  }

  Future<GetFilterListEntity?>getFilter(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('home_filter/get');
      if(response.statusCode==200){
        var data=response.data;
        print("filterData"+data.toString());
        return JsonConvert.fromJsonAsT<GetFilterListEntity>(data);
      }
    }
    on DioException catch(e){
      print("filterData"+e.response.toString());
    }
  }

}