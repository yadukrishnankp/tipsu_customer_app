

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/GoogleMap/GoogleMapRepository.dart';
import 'package:tipsu_user_app/app%20constant/StringConstants.dart';

import '../../../Domain/model/map_prediction_entity.dart';

final placeSearchProvider = StateNotifierProvider<MapSearchNotifier,GoogleMapSearchState >((ref) {
  return MapSearchNotifier(ref: ref);
});

abstract class GoogleMapSearchState{
}

class GoogleMapSearchInitial extends GoogleMapSearchState{}
class GoogleMapSearchLoading extends GoogleMapSearchState{}
class GoogleMapSearchResults extends GoogleMapSearchState{
  final MapPredictionEntity mapPredictionEntity;

  GoogleMapSearchResults({required this.mapPredictionEntity});
}
class GoogleMapSearchError extends GoogleMapSearchState{
  final String error;

  GoogleMapSearchError({required this.error});
}

class MapSearchNotifier extends StateNotifier<GoogleMapSearchState>{
  final Ref ref;
  MapSearchNotifier({required this.ref}):super(GoogleMapSearchInitial());

  placeSearch(String value)async{
    try{
      state=GoogleMapSearchLoading();
      MapPredictionEntity? entity=await GoogleMapRepository().searchPlace(value,ref);
      state=GoogleMapSearchResults(mapPredictionEntity: entity!);
    }
    catch(e){
      state=GoogleMapSearchError(error: StringConstants.ApiErrorMessage);
    }
  }

}