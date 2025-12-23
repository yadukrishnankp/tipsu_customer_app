

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/Domain/model/otp_sent_entity.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';

import '../../../Data/Remote/Repository/AuthRepository.dart';
import '../../../app constant/StringConstants.dart';
import '../../Dialog/CustomSnackBar.dart';
import '../ui/OTPAuthScreen.dart';
final sendOtpProvider=StateNotifierProvider<SendOtpNotifier,SentOtpState>((ref) => SendOtpNotifier());
@immutable
abstract class SentOtpState{}

class SendOtpInitial extends SentOtpState{}
class SendOtpLoading extends SentOtpState{}
class SendOtpResult extends SentOtpState{
  final OtpSentEntity otpSentEntity;

  SendOtpResult({required this.otpSentEntity});
}
class SendOtpError extends SentOtpState{
  final String error;

  SendOtpError({required this.error});
}

class SendOtpNotifier extends StateNotifier<SentOtpState>{
  SendOtpNotifier():super(SendOtpInitial());

  AuthRepostory _repostory=AuthRepostory();

  // sendOtp(String email,BuildContext context)async{
  //   try{
  //     CustomDialog().loadingDialog(context);
  //     state=SendOtpLoading();
  //     OtpSentEntity? entity=await _repostory.sendOtp(email);
  //     Navigator.of(context).pop();
  //     state=SendOtpResult(otpSentEntity: entity!);
  //     if(entity.response=="Success"){
  //       state=SendOtpInitial();
  //       // CustomSnackBar().messageSnackBar(context,"OTP Sent To your E-mail");
  //       Navigator.push(context, MaterialPageRoute(builder: (context) => OTPAuthScreen(
  //         otpKey: entity.key.toString(),
  //         email: email,
  //       ),));
  //     }
  //     else if (entity.response=="Error"||entity.response=="Warning"){
  //       // CustomSnackBar().errorMessageSnackBar(context,"OTP Not send");
  //       CustomDialog().messageDialog(context, 'OTP Not send');
  //       state=SendOtpInitial();
  //     }
  //
  //   }
  //   catch(e){
  //     state=SendOtpError(error:  StringConstants.ApiErrorMessage);
  //     // Navigator.of(context).pop();
  //     // CustomSnackBar().apiErrorSnackBar(context);
  //     print(e);
  //   }
  // }

}