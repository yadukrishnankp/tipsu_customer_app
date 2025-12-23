import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/UserProfileRepository.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Domain/model/user_profile_entity.dart';

final getUserProfileProvider = StateNotifierProvider<
    GetUserProfileNotifier,
    GetUserProfileState>((ref) {
  ref.watch(bearerProvider);
  return GetUserProfileNotifier(ref: ref);
});


abstract class GetUserProfileState {}

class GetUserProfileInitial extends GetUserProfileState {}

class GetUserProfileLoading extends GetUserProfileState {}

class GetUserProfileResult extends GetUserProfileState {
  final UserProfileEntity entity;

  GetUserProfileResult({required this.entity});
}

class GetUserProfileError extends GetUserProfileState {}

class GetUserProfileNotifier extends StateNotifier<GetUserProfileState> {
  final Ref ref;
  UserProfileEntity? entity;
  UserProfileRepository repository = UserProfileRepository();

  GetUserProfileNotifier({required this.ref}) : super(GetUserProfileInitial()) {
    ref.watch(bearerProvider);
    getUserProfile();
  }


  getUserProfile() async {
    try{
    state = GetUserProfileLoading();
    entity = await repository.getUserProfile(ref);
    if (entity != null) {
      state = GetUserProfileResult(entity: entity!);
    }
    }
    catch(e){
      state=GetUserProfileError();
    }
  }

}
