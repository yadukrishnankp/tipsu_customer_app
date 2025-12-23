import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AuthRepository.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import '../../../Config/GoogleSignInApi.dart';
import '../../../Domain/model/user_auth_entity.dart';
import '../../Home/state/HomeFeedPostState.dart';

final userAuthProvider = StateNotifierProvider<UserAuthNotifier,UserAuthState >((ref) {
  ref.watch(homeFeedPostProvider);
  return UserAuthNotifier();
});


@immutable
abstract class UserAuthState{}

class AuthStateInitial extends UserAuthState{}
class AuthStateLoading extends UserAuthState{}
class AuthStateResult extends UserAuthState{
  final UserAuthEntity userAuthEntity;

  AuthStateResult({required this.userAuthEntity});
}
class AuthStateError extends UserAuthState{
  final String error;
  AuthStateError({required this.error});
}

class UserAuthNotifier extends StateNotifier<UserAuthState>{
  UserAuthNotifier():super(AuthStateInitial());
  AuthRepostory _repository=AuthRepostory();
  UserAuthEntity? entity;


   userAuth(BuildContext context,String username,String password)async{
    try{
      CustomDialog().loadingDialog(context);
      state=AuthStateLoading();
      entity=await _repository.userAuthIn(username, password);
      Navigator.pop(context);
      state=AuthStateResult(userAuthEntity: entity!);
      if(entity!.response=="Success"){
        // CustomSnackBar().messageSnackBar(context, "Login Successfully");
      }
      else if(entity!.response=="Error"){
        CustomDialog().messageDialog(context,entity!.message.toString());
        // CustomSnackBar().messageSnackBar(context, "Invalid Username or Password");
      }
      else{
        CustomDialog().messageDialog(context, entity!.message.toString());

        // CustomSnackBar().messageSnackBar(context, "Invalid Username or Password");
      }
    }
    catch(e){
      print("api error");
      state=AuthStateError(error: "api Error");
      // Navigator.pop(context);
    }
  }


}
