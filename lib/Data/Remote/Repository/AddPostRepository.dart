import 'dart:io';
import 'package:intl/intl.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/food_list_entity.dart';
import '../../../Domain/model/get_restaurant_address_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/restaurant_list_entity.dart';

class AddPostRepository {
  Dio _dio = Dio(DioConfig.options);
  
  Future<RestaurantListEntity?>getRestaurantList(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apipost/getrestaurantname');
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<RestaurantListEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<GetRestaurantAddressEntity?>getRestaurantAddress(WidgetRef ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uid=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final loginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('api_restaurant/get_locationbyrid',data: {
        "rid":uid,
        "rloginid":loginId
      });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<GetRestaurantAddressEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }


  Future<FoodListEntity?> getFoodList(Ref ref, String rid, String logId) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio
          .post('apipost/getfoodname', data: {"rid": rid, "loginid": logId});
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<FoodListEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<ResMessEntity?>editPost(String postId,String title,String description,WidgetRef ref)async{
    try{
      final uid=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final loginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio
          .post('apipost/editpost', data: {
            "postid": postId,
        "uid": uid,
        "uloginid":loginId,
        "title":title,
        "description":description
          });
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<ResMessEntity?> addPost(
      { required File video,
      required File thumbnail,
      required String title,
      required String description,
      required String rid,
      required String rloginid,
      required String foodid,
      required String categoryid,
      required String userid,
      required String uloginid,
      required String filter,
      required String lat,
      required String lng,
      required WidgetRef ref}) async {
    try {
      var now = DateTime.now();
      FormData formData = FormData.fromMap({
        "video": await MultipartFile.fromFile(video.path.toString()),
        "thumbnail": await MultipartFile.fromFile(thumbnail.path.toString()),
        "title": title,
        "description": description,
        "title": title,
        "rid": rid,
        "rloginid": rloginid,
        "foodid": foodid,
        "categoryid": categoryid,
        "userid": userid,
        "uloginid": uloginid,
        "aspectratio": "1/1",
        "videofilter":filter,
        "long":lng,
        "lat":lat,
        "uplodeddate": DateFormat('dd-MM-yyyy').format(now).toString(),
      });
      final token = ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('apipost/add', data: formData);
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }
}
