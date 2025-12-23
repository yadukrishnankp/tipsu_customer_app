import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AuthRepository.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm3Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginUserNameController.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/LoginScreen.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/app%20constant/StringConstants.dart';

import '../../../Data/Local/SharedPreferenceUser.dart';
import '../../../Domain/model/registration_entity.dart';
import '../../../Domain/model/user_auth_entity.dart';
import '../../Home/ui/HomePage.dart';
import '../../OnBoard/controller/SplashScreenController.dart';
import '../../UserProfile/controller/EditProfileController.dart';
import '../controller/LoginForm5Controller.dart';

final authRegProvider = StateNotifierProvider<AuthRegNotifier, AuthRegState>((
    ref) => AuthRegNotifier(ref: ref));

@immutable
abstract class AuthRegState {
}

class AuthInitial extends AuthRegState {}

class AuthLoading extends AuthRegState {}

class AuthResult extends AuthRegState {
  final UserAuthEntity registrationEntity;

  AuthResult({required this.registrationEntity});
}

class AuthError extends AuthRegState {
  final String error;

  AuthError({required this.error});
}

class AuthRegNotifier extends StateNotifier<AuthRegState> {
  AuthRegNotifier({required this.ref}) :super(AuthInitial());
  final Ref ref;
  AuthRepostory _repostory = AuthRepostory();


}










