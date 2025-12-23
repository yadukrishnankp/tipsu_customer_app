import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginUserNameController.dart';

import '../../../Data/Remote/Repository/AuthRepository.dart';
import '../../../Domain/model/otp_sent_entity.dart';
import '../../Dialog/CustomDialog.dart';
import '../state/SentOtpState.dart';
import '../ui/OTPAuthScreen.dart';
import 'LoginForm3Controller.dart';

final nameErrorProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});
final userNameErrorProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});
final emailErrorProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});
final genderErrorProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});
final passwordErrorProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});
final confirmErrorProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});
final currentPageIndexProvider = StateProvider<int>((ref) {
  return 0;
});

final signupNameGlobalKeyProvider = StateProvider<GlobalKey < FormState >>((ref) {

  return GlobalKey() ;
});
final signupEmailGlobalKeyProvider = StateProvider<GlobalKey < FormState >>((ref) {

  return GlobalKey() ;
});

final signuppasswordGlobalKeyProvider = StateProvider<GlobalKey < FormState >>((ref) {

  return GlobalKey() ;
});




class SingUpController{

  AuthRepostory _repostory=AuthRepostory();

  bool isPasswordValid(String password) {
    if (password == null || password.isEmpty) {
      return false;
    }
    int minLength = 6;
    bool hasUppercase = password.contains(new RegExp(r'[A-Z]'));
    bool hasDigits = password.contains(new RegExp(r'[0-9]'));
    bool hasLowercase = password.contains(new RegExp(r'[a-z]'));
    bool hasSpecialCharacters = password.contains(new RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    bool hasMinLength = password.length > minLength;

    return hasDigits & hasUppercase & hasLowercase & hasSpecialCharacters & hasMinLength;
  }




  sendOtp(BuildContext context,WidgetRef ref)async{
    try{
      CustomDialog().loadingDialog(context);
      OtpSentEntity? entity=await _repostory.sendOtp(
        email: ref.read(emailProvider.notifier).state.text.toString(),
        name: ref.read(nameProvider.notifier).state.text.toString(),
      );
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        Navigator.push(context, MaterialPageRoute(builder: (context) => OTPAuthScreen(
          otpKey: entity.key.toString(),
          email: ref.read(emailProvider.notifier).state.text.toString(),
        ),));
      }
      else if (entity.response=="Error"||entity.response=="Warning"){
        CustomDialog().messageDialog(context,entity.message.toString());
      }
      else{
        CustomDialog().messageDialog(context,"Something Went Wrong");
      }

    }
    catch(e){
      CustomDialog().messageDialog(context,"Server Error");
      print(e);
    }
  }
}