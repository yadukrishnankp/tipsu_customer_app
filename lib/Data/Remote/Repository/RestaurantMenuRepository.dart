import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/food_search_result_entity.dart';
import '../../../Domain/model/get_foo_by_category_entity.dart';
import '../../../Domain/model/get_food_single_entity.dart';
import '../../../Domain/model/get_menu_restaurant_entity.dart';
import '../../../Domain/model/menu_deals_of_the_day_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../../generated/json/base/json_convert_content.dart';

class RestaurantMenuRepository{
  Dio _dio = Dio(DioConfig.options);
  Future<GetMenuRestaurantEntity?>getRestaurantSingle(WidgetRef ref,String rid,String rLogid)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apimenu/getmenu_restaurantbyid',
      data: {
        "rid":rid,
        "rloginid":rLogid
      });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<GetMenuRestaurantEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }


  Future<GetFoodSingleEntity?>getFoodSingle(WidgetRef ref,String rid,String rlogId,String foodId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apimenu/getfoodsingleview',
          data: {
            "rid":rid,
            "rloginid":rlogId,
            "foodid":foodId
          });
      if(response.statusCode==200){
        var data=response.data;
        print("foodSingle"+data.toString());
        return JsonConvert.fromJsonAsT<GetFoodSingleEntity>(data);
      }
    }
   on DioException catch(e){
      print("foodSingle"+e.response.toString());
    }
  }

  Future<GetFooByCategoryEntity?>getFoodByCategory(WidgetRef ref,String categoryId,String rId,String rLoginId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apimenu/getrestaurantfoodbycategory',data: {
        "categoryid":categoryId,
        "rloginid":rLoginId,
        "rid":rId
      });
      if(response.statusCode==200){
        var data=response.data;
        print("foodList"+data.toString());
        return JsonConvert.fromJsonAsT<GetFooByCategoryEntity>(data);
      }
    }
    on DioException catch(e){
      print("foodList"+e.response.toString());
    }
  }

  Future<FoodSearchResultEntity?>getFoodSearchResults(WidgetRef ref,String key,String rId,String rLoginId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apimenu/getrestaurant_foodsearch',data: {
        "key":key,
        "rloginid":rLoginId,
        "rid":rId
      });
      if(response.statusCode==200){
        var data=response.data;
        print("foodSearchList"+data.toString());
        return JsonConvert.fromJsonAsT<FoodSearchResultEntity>(data);
      }
    }
    on DioException catch(e){
      print("foodSearchList"+e.response.toString());
    }
  }

  Future<SelfPostEntity?> getFoodPost(WidgetRef ref,String page,String rid,String rloginId,String foodId ) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('apimenu/get_menufoodposts',
          data: {
        "uloginid": loginId,
            "uid": uId,
            "page":page,
            "rid":rid,
            "rloginid":rloginId,
            "foodid":foodId,
            "page":page
      });
      if (response.statusCode == 200) {
        var data = response.data;
        print("seltfPost" + data.toString());
        return JsonConvert.fromJsonAsT<SelfPostEntity>(data);
      }
    } on DioException catch (e) {
      print("seltfPost"+e.response.toString());
    }
  }



}