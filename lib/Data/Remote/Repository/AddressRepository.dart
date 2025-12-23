import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/Home/state/FetchLocationState.dart';
import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/get_address_list_entity.dart';
import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';

class AddressRepository {
  Dio _dio = Dio(DioConfig.options);

  Future<GetAddressListEntity?> getAddress(Ref ref) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      final uLoginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio
          .post('apiaddress/getlist', data: {"uid": uId, "uloginid": uLoginId});
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<GetAddressListEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }
  
  Future<GetPostListEntity?>getAddressById(Ref ref,String id)async{
    try{
      final token = ref.read(bearerProvider.notifier).state;
      final uLoginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response=await _dio.post('apiaddress/getbyid',
      data: {
        "id":id,
        "uid":uId,
        "uloginid":uLoginId
      });
      if(response.statusCode==200){
        var data=response.data;
        return JsonConvert.fromJsonAsT<GetPostListEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<ResMessEntity?>deleteAddressById(WidgetRef ref,String id)async{
    try{
      final token = ref.read(bearerProvider.notifier).state;
      final uLoginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response=await _dio.post('apiaddress/delete',
          data: {
            "id":id,
            "uid":uId,
            "uloginid":uLoginId
          });
      if(response.statusCode==200){
        var data=response.data;
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

  Future<ResMessEntity?> addAddress(
    WidgetRef ref,
    String name,
    String address,
      String landmark,
      String contactno,
      String orderfor,
      String addresstype,
      String street1,
      String street2,
      String def,
  ) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      final uLoginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final pincode =
          ref.read(locationProvider.notifier).placemarks![0].postalCode.toString();
      final state =
      ref.read(locationProvider.notifier).placemarks![0].administrativeArea.toString();
      final district =
      ref.read(locationProvider.notifier).placemarks![0].subAdministrativeArea.toString();
      final city =
      ref.read(locationProvider.notifier).placemarks![0].locality.toString();
      final country =
      ref.read(locationProvider.notifier).placemarks![0].country.toString();
      print("addressstate"+state+district+country+city);
      final latLang =
      ref.read(locationProvider.notifier).currentPosition!.latitude.toString()+","+
          ref.read(locationProvider.notifier).currentPosition!.longitude.toString();
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('apiaddress/add', data: {
        "uid": uId,
        "uloginid": uLoginId,
        "name": name,
        "apartment_address": address,
        "street_address_1":street1,
        "street_address_2":street2,
        "landmark":landmark,
        "contactno":contactno,
        "orderfor":orderfor,
        "addresstype":addresstype,
        "default":def,
        "pincode":pincode,
        "lat":ref.read(locationProvider.notifier).latLngCommon!.latitude.toString(),
        "long":ref.read(locationProvider.notifier).latLngCommon!.longitude.toString(),
        "state":state.toString(),
        "district":district.toString(),
        "country":country.toString(),
        "city":city.toString(),
      });
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<GetPostListEntity?> editAddress(
      WidgetRef ref,
      String id,
      String name,
      String address,
      String floor,
      String landmark,
      String location,
      String contactno,
      String orderfor,
      String addresstype,
      String def,
      ) async {
    try {
      final token = ref.read(bearerProvider.notifier).state;
      final uLoginId =
          ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId =
          ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"] = "Bearer $token";
      final response = await _dio.post('apiaddress/edit', data: {
        "id":id,
        "uid": uId,
        "uloginid": uLoginId,
        "name": name,
        "address": address,
        "floor": floor,
        "landmark":landmark,
        "location":location,
        "contactno":contactno,
        "orderfor":orderfor,
        "addresstype":addresstype,
        "default":def,
      });
      if (response.statusCode == 200) {
        var data = response.data;
        return JsonConvert.fromJsonAsT<GetPostListEntity>(data);
      }
    } catch (e) {
      print(e);
    }
  }
}
