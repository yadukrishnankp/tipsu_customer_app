

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/get_restaurant_profile_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';


final getRestaurantProfileProvider = StateNotifierProvider<GetRestaurantNotifier,GetRestaurantProfileState >((ref) {
  ref.watch(bearerProvider);
  return GetRestaurantNotifier(ref: ref);
});

abstract class GetRestaurantProfileState{}

class GetRestaurantProfileInitial extends GetRestaurantProfileState{}
class GetRestaurantProfileLoading extends GetRestaurantProfileState{}
class GetRestaurantProfileResults extends GetRestaurantProfileState{
  final GetRestaurantProfileEntity entity;

  GetRestaurantProfileResults({required this.entity});
}

class GetRestaurantNotifier extends StateNotifier<GetRestaurantProfileState> {
  final Ref ref;
  GetRestaurantProfileEntity? entity;
  UserProfileRepository repository=UserProfileRepository();
  GetRestaurantNotifier({required this.ref}) : super(GetRestaurantProfileInitial()){
    getUserProfile();

  }

  getUserProfile()async{
    try{
    state=GetRestaurantProfileLoading();
    entity=await repository.getRestaurantProfile(ref);
    if(entity!=null){
      state=GetRestaurantProfileResults(entity: entity!);
    }
    }
    catch(e){
      print(e);
    }
  }


}