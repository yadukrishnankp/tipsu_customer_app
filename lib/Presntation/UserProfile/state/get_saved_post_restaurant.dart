

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getSavedPostRestaurantProfileProvider = StateNotifierProvider<
    GetSavedPostRestaurantProfileNotifier,
    GetSavedPostRestaurantProfileState>((ref) {
  ref.watch(bearerProvider);
  return  GetSavedPostRestaurantProfileNotifier(ref: ref);
});


abstract class GetSavedPostRestaurantProfileState {}

class  GetSavedPostRestaurantProfileInitial extends  GetSavedPostRestaurantProfileState {}

class  GetSavedPostRestaurantProfileLoading extends  GetSavedPostRestaurantProfileState {}

class  GetSavedPostRestaurantProfileResult extends GetSavedPostRestaurantProfileState {
  final SelfPostEntity entity;

  GetSavedPostRestaurantProfileResult({required this.entity});
}

class  GetSavedPostRestaurantProfileError extends  GetSavedPostRestaurantProfileState {}

class  GetSavedPostRestaurantProfileNotifier extends StateNotifier< GetSavedPostRestaurantProfileState> {
  final Ref ref;
  SelfPostEntity? entity;
  UserProfileRepository repository = UserProfileRepository();
  String page="1";
  String totalPage="0";

  GetSavedPostRestaurantProfileNotifier({required this.ref}) : super( GetSavedPostRestaurantProfileInitial()) {
    ref.watch(bearerProvider);
    getUserPost();
  }


  getUserPost() async {
    try{
      state =  GetSavedPostRestaurantProfileLoading();
      entity = await repository.getSavedPost(ref, page);
      if (entity != null) {
        state =  GetSavedPostRestaurantProfileResult(entity: entity!);
        if(entity!.response=="Success"){
          page=entity!.nextpage.toString();
          totalPage=entity!.totalPages.toString();
        }
      }
    }
    catch(e){
      // print("nextpage"+page.toString());
      // state=GetPostUserProfileError();
    }
  }
  getMoreUserPost() async {
    try{
      SelfPostEntity? selfPostEntity = await repository.getSavedPost(ref, page);
      if (selfPostEntity != null) {
        List<SelfPostPostlist> oldList=entity!.postlist!;
        if(selfPostEntity!.response=="Success"){
          List<SelfPostPostlist> newList=selfPostEntity!.postlist!;
          entity=entity!.copyWith(postlist: [...oldList,...newList]);
          page=selfPostEntity!.nextpage.toString();
          totalPage=selfPostEntity!.totalPages.toString();
        }
        state =  GetSavedPostRestaurantProfileResult(entity: entity!);
      }
    }
    catch(e){
      // state=GetPostUserProfileError();
    }
  }

}
