import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Domain/model/get_address_list_entity.dart';
import '../../Domain/model/user_auth_entity.dart';
import '../../generated/json/base/json_convert_content.dart';

class SharedPreferenceUser{

  saveLocation(LatLng position)async{
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("lat", position.latitude.toString());
    prefs.setString("lng",position.longitude.toString());
  }

  Future<LatLng> getLocation()async{
    final prefs = await SharedPreferences.getInstance();
    String? lat=await prefs.getString("lat");
    String? lng=await prefs.getString("lng");
    LatLng latLng=LatLng(double.parse(lat.toString()), double.parse(lng.toString()));
    return latLng;
  }
  saveUser(UserAuthEntity? entity)async{
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('user_data', json.encode(entity));
    prefs.setString('auth_status','true');
    print("success");
  }

  saveAddress(GetAddressListAddresslist?entity)async{
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('user_address', json.encode(entity));
    prefs.setString('address_status','true');
  }
  Future<GetAddressListAddresslist?>readAddress() async {
    final prefs = await SharedPreferences.getInstance();
    if(prefs.getString("address_status")=="true"){
      Map<String, dynamic>? json;
      json = jsonDecode(prefs.getString('user_address').toString());
      var address = JsonConvert.fromJsonAsT<GetAddressListAddresslist>(json);
      return address ;
    }
    return null;
  }

  removeAddress() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('user_address');
    prefs.setString('address_status', 'false');
    ;
  }

  Future<UserAuthEntity?>read() async {
    final prefs = await SharedPreferences.getInstance();
    if(prefs.getString("auth_status")=="true"){
      Map<String, dynamic>? json;
      json = jsonDecode(prefs.getString('user_data')!);
      var user = JsonConvert.fromJsonAsT<UserAuthEntity>(json);
      return user ;
    }
    return null;

  }
  remove() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('auth_status', 'false');
    prefs.remove('user_data');
  }
  removeLocation()async{
    final prefs = await SharedPreferences.getInstance();
    prefs.remove("lat");
    prefs.remove("lng");
  }
}