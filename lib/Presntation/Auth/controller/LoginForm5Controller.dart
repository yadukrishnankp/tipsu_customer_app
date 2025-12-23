

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/Auth/state/SentOtpState.dart';

import '../state/AuthRegState.dart';
import 'LoginForm2Controller.dart';
import 'LoginForm3Controller.dart';
import 'LoginForm4Controller.dart';
import 'LoginUserNameController.dart';

final passwordProvider = StateProvider<TextEditingController>((ref) {
  return TextEditingController();
});
final confirmPasswordProvider = StateProvider<TextEditingController>((ref) {
  return TextEditingController();
});

class LoginForm5Controller{
  final formGlobalKey = GlobalKey < FormState > ();

  void sendOTP(WidgetRef ref,BuildContext context){
    // ref.read(sendOtpProvider.notifier).sendOtp(ref.read(emailProvider.notifier).state.text.toString(), context);
  }


}