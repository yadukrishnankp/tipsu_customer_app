import 'dart:convert';

import 'package:connection_notifier/connection_notifier.dart';
import 'package:connection_notifier/connection_notifier.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tipsu_user_app/Data/Remote/firebase/FirebaseAuthRepository.dart';
import 'package:tipsu_user_app/Presntation/Auth/state/UserAuthState.dart';
import 'package:get/get.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/HomePage.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../../Config/GoogleSignInApi.dart';
import 'dart:convert';
import '../../../Data/Local/SharedPreferenceUser.dart';
import '../../../Data/Remote/Repository/AuthRepository.dart';
import '../../../Domain/model/user_auth_entity.dart';
import '../../Dialog/CustomDialog.dart';
import '../ui/LoginScreen.dart';

class LoginScreenController{

  AuthRepostory _repository=AuthRepostory();
  UserAuthEntity? entity;

  userAuthentication(BuildContext context,String username,String password,WidgetRef ref)async {
    // try {
      CustomDialog().loadingDialog(context);
      entity = (await _repository.userAuthIn(username, password));
      Navigator.pop(context);
      if (entity!.response == "Success") {
        SharedPreferenceUser sharedPreferenceUser=SharedPreferenceUser();
        ref.read(userDataProvider.notifier).state=entity!;
        ref.read(bearerProvider.notifier).state=entity!.logindetails!.token.toString();
        await sharedPreferenceUser.saveUser(ref.read(userDataProvider.notifier).state);
        if(await FirebaseAuthRepository().userExist(ref)){
          if(await FirebaseAuthRepository.notificationExist(ref,ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString())){
            Get.offAll(HomePage());
          }
          else{
           await FirebaseAuthRepository.addNotificationDoc(ref);
            Get.offAll(HomePage());

          }

        }
        else{
          FirebaseAuthRepository.createUser(ref).then((value)async{
            await FirebaseAuthRepository.addNotificationDoc(ref);
            Get.offAll(HomePage());
          });
        }

      }
      else if (entity!.response == "Error") {
        CustomDialog().messageDialog(context, entity!.message.toString());
      }
      else {
        CustomDialog().messageDialog(context, entity!.message.toString());

      }
    // }
    // catch(e){
    //   CustomDialog().messageDialog(context,"Server Error");
    //   print(e);
    // }
  }


  signInWithGoogle(BuildContext context,String name,String email,String key,WidgetRef ref)async{
    try{
      CustomDialog().loadingDialog(context);
      UserAuthEntity? userAuthEntity=(await _repository.signInWithGoogle(name, email, key));
      Navigator.pop(context);
      if(userAuthEntity!=null){
        if( userAuthEntity !=null && userAuthEntity!.response=="Success"){
          CustomDialog().loadingDialog(context);
          SharedPreferenceUser sharedPreferenceUser=SharedPreferenceUser();
          await sharedPreferenceUser.saveUser(userAuthEntity);
          ref.read(userDataProvider.notifier).state=userAuthEntity;
          ref.read(bearerProvider.notifier).state=userAuthEntity.logindetails!.token.toString();
          if(await FirebaseAuthRepository().userExist(ref)){
            Navigator.pop(context);
            Get.offAll(HomePage());
          }
          else{
            FirebaseAuthRepository.createUser(ref).then((value){
              Navigator.pop(context);
              Get.offAll(HomePage());
            });
          }
          // Get.offAll(HomePage());
        }
        else if (entity!.response == "Error") {
          CustomDialog().messageDialog(context, entity!.message.toString());
        }
        else {
          await GoogleSignInApi.logout();
          CustomDialog().messageDialog(context, entity!.message.toString());

        }
      }



    }
    catch(e){
      print("api error");
      await GoogleSignInApi.logout();
      // CustomDialog().messageDialog(context,"Server Error");
    }
  }

   saveUser(UserAuthEntity entity)async{
     final prefs = await SharedPreferences.getInstance();
     prefs.setString('user_data', json.encode(entity));
   }

  Future signIn(BuildContext context,WidgetRef ref) async {
    var user = await GoogleSignInApi.login();
    if(user ==null) {
       await GoogleSignInApi.logout();
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sign in failed")));
    }else{
      print(user.id);
      signInWithGoogle(context, user.displayName.toString(), user.email.toString(), user.id.toString(), ref,);
    }
  }


  Future signInIos(BuildContext context) async {

    GoogleSignIn googleSignIn=GoogleSignIn(
      clientId:"337562223397-a0boi7evknl0nuracjj1lh7cj9l6n70f.apps.googleusercontent.com"
    );
    googleSignIn.signIn();
    var user = await GoogleSignInApi.login();
    if(user ==null) {

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sign in failed")));
    }else{
      print(user.email);
      Get.to(HomePage());

    }
  }

  logOut(WidgetRef ref)async{
    SharedPreferenceUser userPref=SharedPreferenceUser();
    ref.invalidate(userDataProvider);
    await userPref.remove();
    Get.offAll(LoginScreen());
  }
}