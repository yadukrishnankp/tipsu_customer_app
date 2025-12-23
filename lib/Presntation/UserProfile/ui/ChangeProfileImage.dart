import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../controller/ChangeProfileImageController.dart';

class ChangeProfileImage extends ConsumerWidget {
   ChangeProfileImage({Key? key, required this.file}) : super(key: key);
  final File file;
  ChangeProfileImageController controller=ChangeProfileImageController();

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        title: Text(
          'Edit Profile Picture',
          style: GoogleFonts.ptSansCaption(
              color: ColorConstants.secondaryColorLight),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: (){
            Get.back();
          },
            child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: ColorConstants.secondaryColorLight,
        )),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 2.h),
            child: InkWell(
              onTap: (){
                if(ref.read(userDataProvider.notifier).state.logindetails!.type=="Restaurant"){
                  controller.changeRestaurantProfile(ref, context, file);
                }
                else{
                  controller.changeUserProfile(ref, context, file);
                }

              },
              child: Align(
                alignment: Alignment.center,
                child: Icon(
                  Icons.done,
                  color: ColorConstants.secondaryColorLight,
                ),
              ),
            ),
          )
        ],
      ),
      body: Container(
        child: Center(
          child: Image.file(file,fit: BoxFit.fill,),
        ),
      ),
    );
  }
}
