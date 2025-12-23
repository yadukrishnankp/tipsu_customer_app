

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../Home/state/FetchLocationState.dart';


final mapStateProvider = StateNotifierProvider<MapLocationNotifier, MapLocationState>((ref) {
  return MapLocationNotifier(ref: ref);
});

abstract class MapLocationState{}

class MapLocationInitial extends MapLocationState{}

class MapLocationLoading extends MapLocationState{}

class MapLocationResult extends MapLocationState{
  final LatLng position;
  final List<Placemark> placeList;
  final List locality;
  final List subLocality;
  MapLocationResult({required this.locality, required this.subLocality, required this.position, required this.placeList});
}

class MapLocationNotifier extends StateNotifier<MapLocationState> {

  final Ref ref;
  List<Placemark>? placemarks;
   List locality=[];
   List subLocality=[];



  MapLocationNotifier({required this.ref}) : super(MapLocationInitial()){

  }



}