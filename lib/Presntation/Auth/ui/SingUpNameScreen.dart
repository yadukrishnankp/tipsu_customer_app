import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/SingUpController.dart';

import '../../../app constant/ColorConstants.dart';
import '../controller/LoginUserNameController.dart';

class SingUpNameScreen extends StatefulWidget  {

   SingUpNameScreen({Key? key}) : super(key: key);
  @override
  State<SingUpNameScreen> createState() => _SingUpNameScreenState();
}

class _SingUpNameScreenState extends State<SingUpNameScreen> with  AutomaticKeepAliveClientMixin{
bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Consumer(builder: (context, ref, child) {
      return Container(
        // height: 60.h,
        child: Container(
          margin: EdgeInsets.only(left: 0.5.h, right: 0.5.h),
          // height: 30.h,
          decoration: BoxDecoration(
              color: ColorConstants.secondaryColorLight,
              borderRadius: BorderRadius.circular(2.h)),
          child: Form(
            key: ref.watch(signupNameGlobalKeyProvider),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: 2.h,
                    top: 2.h,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Whats your Name',
                      style: GoogleFonts.ptSansCaption(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w400,
                          color: ColorConstants.primaryColorDark),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 2.h, right: 2.h),
                  child: TextFormField(
                      validator: (value){
                        if(value.toString().isEmpty){
                          return "Enter your name";
                        }
                        else {
                          return null;
                        }
                      },
                      controller:  ref.watch(nameProvider),
                      style: GoogleFonts.ptSansCaption(
                          color: ColorConstants.primaryColorDark),
                      decoration: InputDecoration(
                          hintText: 'Type your name',
                          hintStyle: GoogleFonts.ptSansCaption(color: Colors.grey),
                          contentPadding: EdgeInsets.only(bottom: 0, top: 1.h),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color: ColorConstants
                                    .secondaryColorLight), //<-- SEE HERE
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color:
                                ColorConstants.primaryColorDark), //<-- SEE HERE
                          ))),
                ),
                // Padding(
                //   padding: EdgeInsets.only(left: 2.h),
                //   child: Align(
                //     alignment: Alignment.centerLeft,
                //     child: Text(ref.watch(nameErrorProvider),style: GoogleFonts.ptSansCaption(
                //       color: ColorConstants.appThemeColorRed
                //     ),),
                //   ),
                // ),
                // SizedBox(
                //   height: 1.h,
                // ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 2.h,
                    // top: 4.h,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Username',
                      style: GoogleFonts.ptSansCaption(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w400,
                          color: ColorConstants.primaryColorDark),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 2.h, right: 2.h),
                  child: TextFormField(
                      validator: (value){
                        if(value.toString().isEmpty){
                          return "Enter username";
                        }
                        else{
                          return null;
                        }
                      },
                      controller:  ref.watch(userNameProvider),
                      keyboardType: TextInputType.emailAddress,
                      style: GoogleFonts.ptSansCaption(
                          color: ColorConstants.primaryColorDark),
                      decoration: InputDecoration(
                          hintText: 'Type your username',
                          hintStyle: GoogleFonts.ptSansCaption(color: Colors.grey),
                          contentPadding: EdgeInsets.only(top: 1.h),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color: ColorConstants
                                    .secondaryColorLight), //<-- SEE HERE
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color:
                                ColorConstants.primaryColorDark), //<-- SEE HERE
                          ))),
                ),

                SizedBox(height: 1.h,),
                Container(
                  height: 17.3.h,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(2.h),bottomLeft: Radius.circular(2.h)),
                    child: Image.asset('Assets/signupimg1.jpg',fit: BoxFit.cover,
                      height: double.infinity,
                      width: double.infinity,
                    ),
                  ),
                )

              ],
            ),
          ),
        ),
      );
    },);
  }
}
