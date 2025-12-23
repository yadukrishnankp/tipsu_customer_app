import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:tipsu_user_app/Data/Remote/GoogleMap/GoogleMapRepository.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AddressRepository.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/state/GoogleMapSearchState.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Domain/model/map_place_entity.dart';
import '../../Home/state/FetchLocationState.dart';
import '../state/GetAddressListState.dart';
import '../state/map_loaction_state.dart';

final onMapLocationProvider = StateProvider.autoDispose<List<Placemark>>((ref) {
  return [];
});


class GoogleMapsController {
  LatLng? kMapCenter;
  CameraPosition? kInitialPosition;
  GoogleMapController? mapController;
  String location = "Location Name:";
  TextEditingController searchController = TextEditingController();
  bool isSearch = false;
  AddressRepository repository = AddressRepository();

  searchPlace(BuildContext context, WidgetRef ref, String value) {
    ref.read(placeSearchProvider.notifier).placeSearch(value);
  }

  findPlace(String placeId, WidgetRef ref, BuildContext context) async {
    try {
      MapPlaceEntity? entity = await GoogleMapRepository().findPlace(placeId);
      if (entity!.status == "OK") {
        double lat = double.parse(
            entity.result!.geometry!.location!.lat.toString());
        double lng = double.parse(
            entity.result!.geometry!.location!.lng.toString());
        print("latlong=" + lat.toString() + lng.toString());
        LatLng latLng = LatLng(lat, lng);
        mapController?.animateCamera(CameraUpdate.newCameraPosition(
            CameraPosition(target: latLng, zoom: 17)
          //17 is new zoom level
        ));


        ref.read(locationProvider.notifier)
            .setAddressFromMap(lat,lng);
      }
    }
    catch (e) {

    }
  }

 Future<String?> saveAddress(BuildContext context, WidgetRef ref, String name,
      String address,  String landmark, String contactno,
      String orderfor, String addresstype,String street1,String street2, def) async {
    try {
      print("orderforsome" + orderfor.toString());
      print("nameorder" + name.toString());
      if (orderfor == "My self") {
        name = ref.read(userDataProvider.notifier).state.logindetails!.username.toString();
      }
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity = await repository.addAddress(
          ref,
          name,
          address,
          landmark,
          contactno,
          orderfor,
          addresstype,
          street1,
          street2,
          def);
      Navigator.of(context).pop();
      if (entity!.response == "Success") {
        // Navigator.of(context).pop();
        // Navigator.of(context).pop();
        ref.read(getAddressListProvider.notifier).getAddress();
        Get.back();
        // CustomSnackBar().messageSnackBar(context, 'Address added Successfully');
      }
      return entity.response.toString();
    }
    catch (e) {
      print(e);
    }
  }
}
