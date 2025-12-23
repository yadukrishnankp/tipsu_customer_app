import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ColorConstants.dart';
import '../controller/ChangePasswordController.dart';
import '../controller/SingUpController.dart';
class ChangePasswordScreen extends StatefulHookConsumerWidget {
  final String email;
  const ChangePasswordScreen({required this.email, Key? key}) : super(key: key);

  @override
  ConsumerState<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController cPasswordController = TextEditingController();
  SingUpController singUpController=SingUpController();
  ChangePasswordController controller=ChangePasswordController();

  // EmailConfirmationController controller = EmailConfirmationController();
  final formGlobalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final _obsecure=useState(true);
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        centerTitle: true,
        title: Text(
          'Change password',
          style: GoogleFonts.ptSansCaption(
              color: ColorConstants.secondaryColorLight),
        ),
        leading: InkWell(
          onTap: () {
            Get.back();

          },
          child: Icon(
            Icons.arrow_back_ios_new,
            color: ColorConstants.secondaryColorLight,
          ),
        ),
      ),
      body:       SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 20.h,
            ),
           Container(
      // height: 60.h,
      child: Container(
      margin: EdgeInsets.only(left: 2.5.h, right: 2.5.h),
      // height: 30.h,
      decoration: BoxDecoration(
          color: ColorConstants.secondaryColorLight,
          borderRadius: BorderRadius.circular(2.h)),
      child: Form(
        key: formGlobalKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // SizedBox(
            //   height: 2.h,
            // ),
            Padding(
              padding: EdgeInsets.only(
                left: 2.h,
                top: 2.h,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Password',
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
                  keyboardType: TextInputType.visiblePassword,
                  validator: (value){
                    if(singUpController.isPasswordValid(value.toString())==false){
                      return "pass word is too weak";
                    }
                    else{
                      return null;
                    }
                  },
                  controller: passwordController,
                  obscureText: _obsecure.value,
                  style: GoogleFonts.ptSansCaption(
                      color: ColorConstants.primaryColorDark),
                  decoration: InputDecoration(
                      suffixIcon: Tooltip(
                        triggerMode: TooltipTriggerMode.tap,
                        message:"* password should be more than 8 characters long\n* at least one Uppercase ( Capital ) letter\n"
                            "* at least one lowercase character\n* at least a digit \n* at least special character",
                        child: Icon(Icons.info_outline,color: ColorConstants.primaryColorDark,),
                      ),
                      hintText: 'Type your password',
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
            //     child: Text(ref.watch(passwordErrorProvider),style: GoogleFonts.ptSansCaption(
            //         color: ColorConstants.appThemeColorRed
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
                  'Confirm Password',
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
                    if(passwordController.text.toString()!=value){
                      return "password mismatch";
                    }
                    else{
                      return null;
                    }
                  },
                  controller:cPasswordController,
                  obscureText: _obsecure.value,
                  keyboardType: TextInputType.visiblePassword,
                  style: GoogleFonts.ptSansCaption(
                      color: ColorConstants.primaryColorDark),
                  decoration: InputDecoration(
                      suffixIcon: InkWell(
                        onTap: (){
                          if(_obsecure.value){
                            _obsecure.value=false;
                          }
                          else if(!_obsecure.value){
                            _obsecure.value=true;
                          }
                        },
                        child: Container(
                          child: _obsecure.value?Icon(Icons.visibility,color: ColorConstants.primaryColorDark,):
                          Icon(Icons.visibility_off,color: ColorConstants.primaryColorDark,),
                        ),
                      ),
                      hintText: 'Confirm Your Password',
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
            Padding(
              padding: EdgeInsets.only(right: 2.h),
              child: Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                    onPressed: () {
                      if (formGlobalKey.currentState!.validate()) {
                        formGlobalKey.currentState!.save();
                        controller.changePassowrd(passwordController.text.toString(), widget.email, context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor:
                        ColorConstants.primaryColorDark,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(2.h))),
                    child: Padding(
                      padding: EdgeInsets.only(left: 1.h, right: 1.h),
                      child: Icon(Icons.arrow_forward_ios_rounded),
                    )),
              ),
            ),

            SizedBox(
              height: 3.h,
            ),
            Container(
              height: 17.2.h,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(2.h),
                    bottomLeft: Radius.circular(2.h)),
                child: Image.asset(
                  'Assets/signupimg1.jpg',
                  fit: BoxFit.cover,
                  height: double.infinity,
                  width: double.infinity,
                ),
              ),
            )
          ],
        ),
      ),
    ),
    ),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),

      ),
    );
  }
}
