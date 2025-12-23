import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/UserProfileRepository.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/state/GetUserProfileState.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../state/GetRestaurantProfileState.dart';

class ChangeProfileImageController {
  UserProfileRepository repository = UserProfileRepository();

  void changeUserProfile(WidgetRef ref, BuildContext context,File file) async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await repository.changeProfileImage(ref, file);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
       ref.read(getUserProfileProvider.notifier).getUserProfile();
       CustomDialog().successDialog(context, 'Profile Image Changed Succeefully', 'back');
       // CustomSnackBar().messageSnackBar(context, 'Profile Image Changed Succeefully');
      }
      else if(entity.response=="Error"||entity.response=="Warning"){
        CustomDialog().messageDialog(context, entity.message.toString());
        // CustomSnackBar().messageSnackBar(context, entity.message.toString());
      }
      else{
        // CustomSnackBar().messageSnackBar(context, "Something Went Wrong");
      }
      // Get.showSnackbar(GetSnackBar(
      //   snackStyle: SnackStyle.GROUNDED,
      //   backgroundColor: ColorConstants.darkGery,
      //   message: "Error",
      //   duration: Duration(seconds: 2),
      //   messageText: Text('Error',style: GoogleFonts.ptSansCaption(
      //     color: ColorConstants.secondaryColorLight
      //   ),),
      // ));
    }
    catch(e){
      print(e);
    }
  }

  void changeRestaurantProfile(WidgetRef ref, BuildContext context,File file) async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await repository.changeProfileRestaurantImage(ref, file);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        Get.back();
        ref.read(getRestaurantProfileProvider.notifier).getUserProfile();
        CustomSnackBar().messageSnackBar(context, 'Profile Image Changed Succeefully');
      }
      else if(entity.response=="Error"||entity.response=="Warning"){
        CustomSnackBar().messageSnackBar(context, entity.message.toString());
      }
      else{
        CustomSnackBar().messageSnackBar(context, "Something Went Wrong");
      }
      // Get.showSnackbar(GetSnackBar(
      //   snackStyle: SnackStyle.GROUNDED,
      //   backgroundColor: ColorConstants.darkGery,
      //   message: "Error",
      //   duration: Duration(seconds: 2),
      //   messageText: Text('Error',style: GoogleFonts.ptSansCaption(
      //     color: ColorConstants.secondaryColorLight
      //   ),),
      // ));
    }
    catch(e){
      print(e);
    }
  }
}
