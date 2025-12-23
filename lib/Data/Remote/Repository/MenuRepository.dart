import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Domain/model/get_foo_by_category_entity.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/get_category_entity.dart';
import '../../../Domain/model/get_restaurant_menu_entity.dart';
import '../../../Domain/model/get_search_by_id_entity.dart';
import '../../../Domain/model/home_banner_entity.dart';
import '../../../Domain/model/menu_deals_of_the_day_entity.dart';
import '../../../Domain/model/menu_search_result_entity.dart';
import '../../../Domain/model/top_rated_restaurant_entity.dart';
import '../../../Presntation/Home/state/FetchLocationState.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../../generated/json/base/json_convert_content.dart';

class MenuRepository{
  Dio _dio = Dio(DioConfig.options);

  Future<GetCategoryEntity?>getCategory(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apimenu/get_whatsonyourmind');
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<GetCategoryEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<HomeBannerEntity?>getHomeBanner(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('get_banners/');
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<HomeBannerEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<GetRestaurantMenuEntity?>getRestaurant(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apimenu/getrestaurantlist',
      data: {
        "lat":lat,
        "long":lng
      });
      if(response.statusCode==200){
        var data=response.data;
        print("categorydata"+data.toString());
        return JsonConvert.fromJsonAsT<GetRestaurantMenuEntity>(data);
      }
    }
   on DioException catch(e){
      print("categorydata"+e.response.toString());
    }
  }

  Future<MenuDealsOfTheDayEntity?>dealsOfTheDay(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('dealsoftheday/getlist',
      data: {
        "lat":lat,
        "long":lng
      });
      if(response.statusCode==200){
        var data=response.data;
        log("dealsoftheday"+data.toString());
        return JsonConvert.fromJsonAsT<MenuDealsOfTheDayEntity>(data);
      }
    }
   on DioException catch(e){
      log("dealsoftheday"+e.response.toString());
    }
  }
  Future<TopRatedRestaurantEntity?>topRatedRestaurants(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('toprated/getrestaurants',data: {
        "lat":lat,
        "long":lng
      });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<TopRatedRestaurantEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<GetFooByCategoryEntity?>getFoodByCategory(WidgetRef ref,String categoryId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apimenu/getfoodbyintrest',data: {
        "intrestid":categoryId,
        "lat":lat,
        "long":lng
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

  Future<MenuSearchResultEntity?>searchMenu(WidgetRef ref,String key)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('menu/search',data: {
        "key":key,
        "lat":lat,
        "long":lng
      });
      if(response.statusCode==200){
        var data=response.data;
        print("foodList"+data.toString());
        return JsonConvert.fromJsonAsT<MenuSearchResultEntity>(data);
      }
    }
    on DioException catch(e){
      print("foodList"+e.response.toString());
    }
  }

  Future<GetSearchByIdEntity?>searchItemById(Ref ref,String categoryid)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
      final lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('getmenusearchbyid',data: {
        "categoryid":categoryid,
        "lat":lat,
        "long":lng
      });
      if(response.statusCode==200){
        var data=response.data;
        print("foodList"+data.toString());
        return JsonConvert.fromJsonAsT<GetSearchByIdEntity>(data);
      }
    }
    on DioException catch(e){
      print("foodList"+e.response.toString());
    }
  }




}