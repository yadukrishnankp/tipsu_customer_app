
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/app%20constant/StringConstants.dart';

import '../../../Data/Remote/Repository/AuthRepository.dart';
import '../../../Domain/model/verify_otp_entity.dart';
import '../../Dialog/CustomSnackBar.dart';
final verifyOtpProvider=StateNotifierProvider<VerifyOtpNotifier,VerifyOtpState>((ref) => VerifyOtpNotifier());
abstract class VerifyOtpState{}

class VerifyOtpInitial extends VerifyOtpState{}

class VerifyOtpLoading extends VerifyOtpState{}

class VerifyOtpResult extends VerifyOtpState{
  final VerifyOtpEntity verifyOtpEntity;

  VerifyOtpResult({required this.verifyOtpEntity});
}
class VerifyOtpError extends VerifyOtpState{
  final String error;

  VerifyOtpError({required this.error});
}

class VerifyOtpNotifier extends StateNotifier<VerifyOtpState>{
  VerifyOtpNotifier():super(VerifyOtpInitial());

  AuthRepostory _repostory=AuthRepostory();
  String? status;


}