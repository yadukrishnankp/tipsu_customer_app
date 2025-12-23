import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/chat_user_search_entity.dart';
import '../../../Domain/model/search_results_entity.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../../generated/json/base/json_convert_content.dart';

class SearchRepository{
  Dio _dio = Dio(DioConfig.options);

  Future<SearchResultsEntity?>homeSearch(WidgetRef ref,String key,String type)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('home/search',
          data: {
            "key":key,
            "type":type
          });
      if(response.statusCode==200){
        var data=response.data;
        print("searchresult"+data.toString());
        return JsonConvert.fromJsonAsT<SearchResultsEntity>(data);
      }
    }
   on DioException catch(e){
      print("searchresult"+e.response.toString());
    }
  }

  Future<ChatUserSearchEntity?>chatUserSearch(WidgetRef ref,String key)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final loginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final response=await _dio.post('chatfollowsearch',
          data: {
            "key":key,
            "uid":uId,
            "uloginid":loginId
          });
      if(response.statusCode==200){
        var data=response.data;
        print("searchresult"+data.toString());
        return JsonConvert.fromJsonAsT<ChatUserSearchEntity>(data);
      }
    }
    on DioException catch(e){
      print("searchresult"+e.response.toString());
    }
  }
}