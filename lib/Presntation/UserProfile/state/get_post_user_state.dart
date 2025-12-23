

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

final getPostUserProfileProvider = StateNotifierProvider<
    GetPostUserProfileNotifier,
    GetPostUserProfileState>((ref) {
  ref.watch(bearerProvider);
  return GetPostUserProfileNotifier(ref: ref);
});


abstract class GetPostUserProfileState {}

class GetPostUserProfileInitial extends GetPostUserProfileState {}

class GetPostUserProfileLoading extends GetPostUserProfileState {}

class GetPostUserProfileResult extends GetPostUserProfileState {
  final SelfPostEntity entity;

  GetPostUserProfileResult({required this.entity});
}

class GetPostUserProfileError extends GetPostUserProfileState {}

class GetPostUserProfileNotifier extends StateNotifier<GetPostUserProfileState> {
  final Ref ref;
  SelfPostEntity? entity;
  UserProfileRepository repository = UserProfileRepository();
  String page="1";
  String totalPage="0";

  GetPostUserProfileNotifier({required this.ref}) : super(GetPostUserProfileInitial()) {
    ref.watch(bearerProvider);
    getUserPost();
  }


  getUserPost() async {
    try{
      state = GetPostUserProfileLoading();
      entity = await repository.getSelfPost(ref, page);
      if (entity != null) {
        state = GetPostUserProfileResult(entity: entity!);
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
        state = GetPostUserProfileResult(entity: entity!);
      }
    }
    catch(e){
      // state=GetPostUserProfileError();
    }
  }

}
