import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AuthRepository.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';

import '../../../Domain/model/verify_otp_entity.dart';
import '../../../main.dart';
import '../state/VerifyOtpState.dart';
import '../ui/ChangePasswordScreen.dart';

class OtpAuthForgotPasswordController{
  AuthRepostory _repostory=AuthRepostory();
  verifyOtp(String otp,String key,String email,BuildContext context)async{
    try{
      print("attp"+otp.toString());
      CustomDialog().loadingDialog(context);
      VerifyOtpEntity? entity=await _repostory.verifyOtp(otp, key, email);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        Get.to(ChangePasswordScreen(email: email,));

        // CustomSnackBar().messageSnackBar(context,"OTP Successfully Verified");
      }
      else if(entity.response=="Error" ||entity.response=="Warning"){
        CustomDialog().messageDialog(context, 'Invalid Otp');
      }


    }
    catch(e){

    }
  }
}