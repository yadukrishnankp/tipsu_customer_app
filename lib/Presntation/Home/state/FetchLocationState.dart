import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/GetCartState.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/ui/GoogleMapScreen.dart';
import 'package:tipsu_user_app/Presntation/Home/state/HomeFeedPostState.dart';
import '../../../Data/Local/SharedPreferenceUser.dart';
import '../../../Data/Remote/GoogleMap/GoogleMapRepository.dart';
import '../../../Data/Remote/Repository/CartRepository.dart';
import '../../../Domain/model/get_cart_entity.dart';
import '../../../Domain/model/map_adress_details_entity.dart';
import '../../AppHome/ui/AppHome.dart';
import '../../GoogleMap/controller/GoogleMapController.dart';

final locationProvider =
StateNotifierProvider<FetchLocationNotifier, FetchLocationState>((ref) {
  return FetchLocationNotifier(ref:  ref);
});
final locationEnableProvider = StateProvider<bool>((ref) {
  return false;
});


@immutable
abstract class FetchLocationState {}

class FetchLocationInitial extends FetchLocationState {}

class FetchLocationResult extends FetchLocationState {
  final LatLng position;
  final List<Placemark> placeList;


  FetchLocationResult({required this.placeList, required this.position});
}

class FetchLocationError extends FetchLocationState {
  final String error;

  FetchLocationError({required this.error});
}

class FetchLocationNotifier extends StateNotifier<FetchLocationState> {
  final Ref ref;
  Position? currentPosition;
  List<Placemark>? placemarks;
  MapAdressDetailsEntity? entity;
  List? locality=[];
  List? subLocality=[];
  List? street=[];
  LatLng? latLngCommon;
  GoogleMapRepository repository=GoogleMapRepository();
  SharedPreferenceUser sharedPreferenceUser=SharedPreferenceUser();
  CartRepository cartRepository=CartRepository();

  FetchLocationNotifier({required this.ref}) : super(FetchLocationInitial()) {
    getCurrentPosition();
  }

  Future<bool> handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    await Geolocator.isLocationServiceEnabled();
    // if (!serviceEnabled) {
    //   //service not enabled
    //   print('notlocation');
    //   return false;
    // }
    permission = await Geolocator.checkPermission();
    print('check');
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // ScaffoldMessenger.of(context).showSnackBar(
        //     const SnackBar(content: Text('Location permissions are denied')));
        print('deniedlocation');
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      //     content: Text('Location permissions are permanently denied, we cannot request permissions.')));
      print('deniedforever');
      return false;
    }
    return true;
  }

  setOnMapLocation(double lat,double lng)async{
    ref.read(onMapLocationProvider.notifier).state=await placemarkFromCoordinates(
        lat, lng);
  }
  getAddressDetails(LatLng position)async{
    String admin="";
    // String locality="";
    String sublocality="";
    locality!.clear();
    subLocality!.clear();
    street!.clear();
    placemarks = await placemarkFromCoordinates(
        position.latitude, position.longitude);
    print("list" + placemarks.toString());
    print("length" + placemarks!.length.toString());
    LatLng latLng = LatLng(position.latitude, position.longitude);
    latLngCommon=LatLng(position.latitude, position.longitude);
    sharedPreferenceUser.saveLocation(latLng);
    placemarks!.forEach((element) {
      locality!.add(element.locality.toString());
      if(!element.street!.contains("+")&& element.street!="Unnamed Road"){
        street!.add(element.street.toString());
      }
      if(element.subLocality.toString().length!=0){
        subLocality!.add(element.subLocality.toString());
      }

    });
  }

  setAddressDetailsFromMap(double lat, double long) async {
    LatLng latLng = LatLng(lat, long);
    locality!.clear();
    subLocality!.clear();
    street!.clear();
    List<Placemark> placemarks = await placemarkFromCoordinates(
        lat, long);
    print("listlength"+placemarks.length.toString());
    print("placemarksOn"+placemarks.toString());
    latLngCommon=LatLng(lat,long);
    sharedPreferenceUser.saveLocation(latLng);
    placemarks.forEach((element) {
      locality!.add(element.locality.toString());
      if(!element.street!.contains("+")&& element.street!="Unnamed Road"){
        street!.add(element.street.toString());
      }
      if(element.subLocality.toString().length!=0){
        subLocality!.add(element.subLocality.toString());
      }
    });

  }

  Future<void> getCurrentPosition() async {
    print('hai');
    final hasPermission = await handleLocationPermission();
    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) async{
      print('binu' + position.latitude.toString());
      currentPosition = position;
      LatLng latLng=LatLng(position.latitude, position.longitude);
      latLngCommon=await LatLng(position.latitude, position.longitude);
      getCartInfo();
      ref.read(locationEnableProvider.notifier).state=true;
      getAddress(latLng);
      ref.read(homeFeedPostProvider.notifier).getPost();


      // print("loaction"+currentPosition!.latitude.toString());
    }).catchError((e)async {
      LatLng? latLng=await sharedPreferenceUser.getLocation();
      if(latLng==null){
        state = FetchLocationError(error: 'Location denied');
      }
      else if(latLng !=null){
        getAddress(latLng);
      }

      // debugPrint(e);
    });
  }

  Future<void> getCurrentPositionToMap() async {
    print('hai');
    final hasPermission = await handleLocationPermission();
    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) async{
      print('binu' + position.latitude.toString());
      print('lol');
      currentPosition = position;
      LatLng latLng=LatLng(position.latitude, position.longitude);
      Get.to(GoogleMapScreen());

      getAddress(latLng);
      print('lol');

      // print("loaction"+currentPosition!.latitude.toString());
    }).catchError((e)async {
      LatLng? latLng=await sharedPreferenceUser.getLocation();
      if(latLng==null){
        state = FetchLocationError(error: 'Location denied');
      }
      else if(latLng !=null){
        getAddress(latLng);
      }
      // debugPrint(e);
    });
  }

  getAddress(LatLng position) async {
    String admin="";
    // String locality="";
    String sublocality="";
    locality!.clear();
    subLocality!.clear();
    street!.clear();
   placemarks = await placemarkFromCoordinates(
        position.latitude, position.longitude);
    print("list" + placemarks.toString());
    print("length" + placemarks!.length.toString());
    LatLng latLng = LatLng(position.latitude, position.longitude);
    latLngCommon=LatLng(position.latitude, position.longitude);
    state = FetchLocationResult(position: latLng!, placeList: placemarks!);
    sharedPreferenceUser.saveLocation(latLng);
    ref.read(homeFeedPostProvider.notifier).getPost();
    placemarks!.forEach((element) {
      locality!.add(element.locality.toString());
      if(!element.street!.contains("+")&& element.street!="Unnamed Road"){
        street!.add(element.street.toString());
      }
      if(element.subLocality.toString().length!=0){
        subLocality!.add(element.subLocality.toString());
      }

    });
    getCartInfo();
    ref.read(locationEnableProvider.notifier).state=true;


  }

  setAddressFromMap(double lat, double long) async {
    LatLng latLng = LatLng(lat, long);
    locality!.clear();
    subLocality!.clear();
    street!.clear();
    List<Placemark> placemarks = await placemarkFromCoordinates(
        lat, long);
    print("listlength"+placemarks.length.toString());
    print("placemarksOn"+placemarks.toString());
    latLngCommon=LatLng(lat,long);
    state = FetchLocationResult(placeList: placemarks, position: latLng);
    sharedPreferenceUser.saveLocation(latLng);
    placemarks.forEach((element) {
      locality!.add(element.locality.toString());
      if(!element.street!.contains("+")&& element.street!="Unnamed Road"){
        street!.add(element.street.toString());
      }
      if(element.subLocality.toString().length!=0){
        subLocality!.add(element.subLocality.toString());
      }
    });

  }

  getCartInfo()async{
    try{
      GetCartEntity? entity = await cartRepository.getCart(ref);
      if(entity!=null){
        if((entity!.response=="Success" ||entity.response=="Error")&&(entity.cartlist!.length!=0)){
          ref.read(fabVisibilityProvider.notifier).state=true;
          ref.read(cartVisibleProvider.notifier).state=true;

        }
      }
    }
    catch(e){

    }
  }


}
