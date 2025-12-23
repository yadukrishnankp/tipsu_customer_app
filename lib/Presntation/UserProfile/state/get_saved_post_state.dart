

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getSavedPostUserProfileProvider = StateNotifierProvider<
    GetSavedPostUserProfileNotifier,
    GetSavedPostUserProfileState>((ref) {
  ref.watch(bearerProvider);
  return GetSavedPostUserProfileNotifier(ref: ref);
});


abstract class GetSavedPostUserProfileState {}

class GetSavedPostUserProfileInitial extends GetSavedPostUserProfileState {}

class GetSavedPostUserProfileLoading extends GetSavedPostUserProfileState {}

class GetSavedPostUserProfileResult extends GetSavedPostUserProfileState {
  final SelfPostEntity entity;

  GetSavedPostUserProfileResult({required this.entity});
}

class GetSavedPostUserProfileError extends GetSavedPostUserProfileState {}

class GetSavedPostUserProfileNotifier extends StateNotifier<GetSavedPostUserProfileState> {
  final Ref ref;
  SelfPostEntity? entity;
  UserProfileRepository repository = UserProfileRepository();
  String page="1";
  String totalPage="0";

  GetSavedPostUserProfileNotifier({required this.ref}) : super(GetSavedPostUserProfileInitial()) {
    ref.watch(bearerProvider);
    getUserPost();
  }


  getUserPost() async {
    try{
      state = GetSavedPostUserProfileLoading();
      entity = await repository.getSavedPost(ref, page);
      if (entity != null) {
        state = GetSavedPostUserProfileResult(entity: entity!);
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
        state = GetSavedPostUserProfileResult(entity: entity!);
      }
    }
    catch(e){
      // state=GetPostUserProfileError();
    }
  }

}