import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:tipsu_user_app/Presntation/Auth/state/VerifyOtpState.dart';
import 'package:tipsu_user_app/main.dart';

import '../../../Data/Local/SharedPreferenceUser.dart';
import '../../../Data/Remote/Repository/AuthRepository.dart';
import '../../../Domain/model/user_auth_entity.dart';
import '../../../Domain/model/verify_otp_entity.dart';
import '../../Dialog/CustomDialog.dart';
import '../../Home/ui/HomePage.dart';
import '../../OnBoard/controller/SplashScreenController.dart';
import '../../UserProfile/controller/EditProfileController.dart';
import '../state/AuthRegState.dart';
import 'LoginForm2Controller.dart';
import 'LoginForm3Controller.dart';
import 'LoginForm4Controller.dart';
import 'LoginForm5Controller.dart';
import 'LoginUserNameController.dart';

class OTPAuthController{

  AuthRepostory _repostory=AuthRepostory();

  // String  otp="";



  userRegistration(
      BuildContext context,
      WidgetRef ref) async {
    try {
      CustomDialog().loadingDialog(context);
      UserAuthEntity? entity = await _repostory.userRegistration(
          name: ref.read(nameProvider).text.toString(),
          username: ref.read(userNameProvider).text.toString(),
          password: ref.read(passwordProvider).text.toString(),
          gender: ref.read(genderProvider),
          email: ref.read(emailProvider).text.toString(),
      );
      Navigator.of(context).pop();
      if (entity!.response == "Success") {
        SharedPreferenceUser sharedPreferenceUser = SharedPreferenceUser();
        await sharedPreferenceUser.saveUser(entity);
        ref
            .read(userDataProvider.notifier)
            .state = entity;
        ref
            .read(bearerProvider.notifier)
            .state = entity.logindetails!.token.toString();
        ref
            .read(nameProvider.notifier)
            .state
            .clear();
        ref
            .read(userNameProvider.notifier)
            .state
            .clear();
        ref
            .read(emailProvider.notifier)
            .state
            .clear();
        ref
            .read(passwordProvider.notifier)
            .state
            .clear();
        ref.read(confirmPasswordProvider.notifier).state.clear();
        ref.watch(genderProvider.notifier).state='';
        Get.offAll(HomePage());

      }
      else if (entity.response == "Error" || entity.response=="Warning") {
        CustomDialog().messageDialog(context,entity.message.toString());

      }
      else{
        CustomDialog().messageDialog(context,"Something Went Wrong");

      }
    }
    catch (e) {
      CustomDialog().messageDialog(context,"Server Error");

    }
  }


  verifyOtp(String otp,String key,String email,BuildContext context,WidgetRef ref)async{
    try{
      CustomDialog().loadingDialog(context);
      VerifyOtpEntity? entity=await _repostory.verifyOtp(otp, key, email);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        userRegistration(context, ref);
      }
      else if(entity.response=="Error" || entity.response=="Warning"){

        CustomDialog().messageDialog(context, entity.message.toString());

      }
      else{
        CustomDialog().messageDialog(context, "Something Went Wrong");
      }

    }
    catch(e){
      CustomDialog().messageDialog(context, "Server Error");
    }
  }
}