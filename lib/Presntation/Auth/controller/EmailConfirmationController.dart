import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../Data/Remote/Repository/AuthRepository.dart';
import '../../../Domain/model/otp_sent_entity.dart';
import '../../../Domain/model/verify_otp_entity.dart';
import '../../Dialog/CustomDialog.dart';
import '../ui/OTPAuthForgotPassowrd.dart';

class EmailConfirmationController{

  AuthRepostory _repostory=AuthRepostory();
  String? status;


  sendOtp(String email,BuildContext context)async{
    try{
      CustomDialog().loadingDialog(context);
      OtpSentEntity? entity=await _repostory.sendForgotPasswordOtp(email);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        Get.to(OTPAuthForgotPassowrd(
          otpKey: entity.key.toString(),
          email: email,
        ));

        // CustomSnackBar().messageSnackBar(context,"OTP Sent To your E-mail");
        // Navigator.push(context, MaterialPageRoute(builder: (context) => OTPAuthScreen(
        //   otpKey: entity.key.toString(),
        //   email: email,
        // ),));
      }
      else if (entity.response=="Error"||entity.response=="Warning"){
      CustomDialog().messageDialog(context,"This Email id not belongs to any tipsu user");
      }

    }
    catch(e){

    }
  }
}