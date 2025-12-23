import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/map_adress_details_entity.dart';
import '../../../Domain/model/map_place_entity.dart';
import '../../../Domain/model/map_prediction_entity.dart';
import '../../../Presntation/Home/state/FetchLocationState.dart';

class GoogleMapRepository{
  Dio _dio = Dio(DioConfig.options);
  
  Future<MapPredictionEntity?>searchPlace(String value,Ref ref)async{
    try{
    String lat=  ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
    String lng =ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      final response=await _dio.get('https://maps.googleapis.com/maps/api/place/autocomplete/json?input=${value}'
      '&location=$lat,$lng'
      '&radius=1000000'
      '&strictbounds=false'
      '&types=establishment'
          '&key=${ApiConstant.MAP_API_KEY}');
      if(response.statusCode==200){
        var data=response.data;
        print("mapval"+data.toString());
        return JsonConvert.fromJsonAsT<MapPredictionEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }
  Future<MapPlaceEntity?>findPlace(String placeId)async{
    try{
      final response=await _dio.get('https://maps.googleapis.com/maps/api/place/details/json?placeid=${placeId}&key=${ApiConstant.MAP_API_KEY}');
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<MapPlaceEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }
  Future<MapAdressDetailsEntity?>findAddressDetalis(String latlang)async{
    try{
      final response=await _dio.get('https://maps.googleapis.com/maps/api/geocode/json?latlng=${latlang}&sensor=true&key=${ApiConstant.MAP_API_KEY}&callback=initialize');
      if(response.statusCode==200){
        var data=response.data;
        print("mapalldata"+data.toString());
        return JsonConvert.fromJsonAsT<MapAdressDetailsEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }
}