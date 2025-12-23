

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getTagedPostRestaurantProfileProvider = StateNotifierProvider<
    GetTagedPostRestaurantProfileNotifier,
    GetTagedPostRestaurantProfileState>((ref) {
  ref.watch(bearerProvider);
  return  GetTagedPostRestaurantProfileNotifier(ref: ref);
});


abstract class GetTagedPostRestaurantProfileState {}

class  GetTagedPostRestaurantProfileInitial extends  GetTagedPostRestaurantProfileState {}

class  GetTagedPostRestaurantProfileLoading extends  GetTagedPostRestaurantProfileState {}

class  GetTagedPostRestaurantProfileResult extends GetTagedPostRestaurantProfileState {
  final SelfPostEntity entity;

  GetTagedPostRestaurantProfileResult({required this.entity});
}

class  GetTagedPostRestaurantProfileError extends  GetTagedPostRestaurantProfileState {}

class  GetTagedPostRestaurantProfileNotifier extends StateNotifier< GetTagedPostRestaurantProfileState> {
  final Ref ref;
  SelfPostEntity? entity;
  UserProfileRepository repository = UserProfileRepository();
  String page="1";
  String totalPage="0";

  GetTagedPostRestaurantProfileNotifier({required this.ref}) : super( GetTagedPostRestaurantProfileInitial()) {
    ref.watch(bearerProvider);
    getUserPost();
  }


  getUserPost() async {
    try{
      state =  GetTagedPostRestaurantProfileLoading();
      entity = await repository.getTagedPostRest(ref, page);
      if (entity != null) {
        state =  GetTagedPostRestaurantProfileResult(entity: entity!);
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
      SelfPostEntity? selfPostEntity = await repository.getTagedPostRest(ref, page);
      if (selfPostEntity != null) {
        List<SelfPostPostlist> oldList=entity!.postlist!;
        if(selfPostEntity!.response=="Success"){
          List<SelfPostPostlist> newList=selfPostEntity!.postlist!;
          entity=entity!.copyWith(postlist: [...oldList,...newList]);
          page=selfPostEntity!.nextpage.toString();
          totalPage=selfPostEntity!.totalPages.toString();
        }
        state =  GetTagedPostRestaurantProfileResult(entity: entity!);
      }
    }
    catch(e){
      // state=GetPostUserProfileError();
    }
  }

}
