

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getPostRestaurantProfileProvider = StateNotifierProvider<
    GetPostRestaurantProfileNotifier,
    GetPostRestaurantProfileState>((ref) {
  ref.watch(bearerProvider);
  return  GetPostRestaurantProfileNotifier(ref: ref);
});


abstract class GetPostRestaurantProfileState {}

class  GetPostRestaurantProfileInitial extends  GetPostRestaurantProfileState {}

class  GetPostRestaurantProfileLoading extends  GetPostRestaurantProfileState {}

class  GetPostRestaurantProfileResult extends  GetPostRestaurantProfileState {
  final SelfPostEntity entity;

  GetPostRestaurantProfileResult({required this.entity});
}

class  GetPostRestaurantProfileError extends  GetPostRestaurantProfileState {}

class  GetPostRestaurantProfileNotifier extends StateNotifier< GetPostRestaurantProfileState> {
  final Ref ref;
  SelfPostEntity? entity;
  UserProfileRepository repository = UserProfileRepository();
  String page="1";
  String totalPage="0";

  GetPostRestaurantProfileNotifier({required this.ref}) : super( GetPostRestaurantProfileInitial()) {
    ref.watch(bearerProvider);
    getUserPost();
  }


  getUserPost() async {
    try{
      state =  GetPostRestaurantProfileLoading();
      entity = await repository.getSelfPost(ref, page);
      if (entity != null) {
        state =  GetPostRestaurantProfileResult(entity: entity!);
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
      SelfPostEntity? selfPostEntity = await repository.getSelfPost(ref, page);
      if (selfPostEntity != null) {
        List<SelfPostPostlist> oldList=entity!.postlist!;
        if(selfPostEntity!.response=="Success"){
          List<SelfPostPostlist> newList=selfPostEntity!.postlist!;
          entity=entity!.copyWith(postlist: [...oldList,...newList]);
          page=selfPostEntity!.nextpage.toString();
          totalPage=selfPostEntity!.totalPages.toString();
        }
        state =  GetPostRestaurantProfileResult(entity: entity!);
      }
    }
    catch(e){
      // state=GetPostUserProfileError();
    }
  }

}
