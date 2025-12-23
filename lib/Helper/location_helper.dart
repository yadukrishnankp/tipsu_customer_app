import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tuple/tuple.dart';

class LocationHelper {
  Future<Tuple2<List<String>,List<String>>> getAddress(LatLng position)async {
    List<String> locality=[];
    List<String> subLocality=[];
    List<Placemark>? placemarks;
    placemarks = await placemarkFromCoordinates(
        position.latitude, position.longitude);
    placemarks!.forEach((element) {
      locality!.add(element.locality.toString());
      if(!element.street!.contains("+")&& element.street!="Unnamed Road"){
        subLocality!.add(element.street.toString());
      }
    });
    return Tuple2(locality, subLocality);
  }
}