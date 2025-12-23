import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm2Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm3Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm4Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm5Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginUserNameController.dart';
import 'package:tipsu_user_app/Presntation/Auth/state/AuthRegState.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/utils/InputValidation.dart';

import '../../../app constant/ColorConstants.dart';
import '../state/SentOtpState.dart';
import 'LoginScreen.dart';


class LoginForm5 extends ConsumerWidget with InputValidation {
   LoginForm5({Key? key}) : super(key: key);
  LoginForm5Controller _controller=LoginForm5Controller();

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(Icons.arrow_back_ios, color: ColorConstants.secondaryColorLight,)),
      ),
      backgroundColor: ColorConstants.primaryColorDark,
      body: SingleChildScrollView(
        // physics: NeverScrollableScrollPhysics(),
        child: Form(
          key: _controller.formGlobalKey,
          child: Column(children: [
            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 2.h,bottom: 0.h),
                child: Container(
                  width: double.infinity,
                  height: 46.5.h,
                  child: Image.asset('Assets/7778350-removebg-preview 1.jpg'),
                ),
              ),
            ),

            SizedBox(
              height: 5.h,
            ),
            // CustomTextFormFiled(controller: _usernameController, hint: 'username', textInputAction: TextInputAction.done),
            Container(
              decoration: BoxDecoration(
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.grey.withOpacity(0.3),
                //     spreadRadius: 1,
                //     blurRadius: 5,
                //     offset: Offset(0, 2),
                //   ),
                // ],
              ),
              margin: EdgeInsets.fromLTRB(5.h, 0.h, 5.h, 1.h),
              child: TextFormField(
                controller: ref.watch(passwordProvider),
                textInputAction: TextInputAction.next,
               style: TextStyle(
                    color: ColorConstants.secondaryColorLight
                ),
                obscureText: true,
                validator: (value) {
                  if (isPasswordValid(value.toString())) {
                    return null;
                  }
                  else{
                    return "Enter password";
                  }
                },
                decoration: InputDecoration(
                    // label: Text('Password'),
                    hintText: 'Password',
                    hintStyle: TextStyle(
                      color: ColorConstants.secondaryColorLight
                    ),
                    labelStyle: TextStyle(
                      color: Colors.black26,
                    ),
                    contentPadding:
                    EdgeInsets.symmetric(vertical: 0.h, horizontal: 1.8.h),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                          color: ColorConstants.secondaryColorLight, width: .2.h),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.primaryColorDark,
                        width: 0.9,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.appThemeColorRed,
                        width: 0.9,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.secondaryColorLight,
                        width: 0.9,
                      ),
                    ),
                    // border: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(10),
                    //     borderSide:
                    //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                    filled: true,
                    fillColor: ColorConstants.darkGery),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.grey.withOpacity(0.3),
                //     spreadRadius: 1,
                //     blurRadius: 5,
                //     offset: Offset(0, 2),
                //   ),
                // ],
              ),
              margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
              child: TextFormField(
                textInputAction: TextInputAction.next,
                style: TextStyle(
                  color: ColorConstants.secondaryColorLight
                ),
                obscureText: true,
                validator: (value) {
                  if (isConfrimPasswordValid(ref.read(passwordProvider.notifier).state.text.toString(), value.toString())) {
                    return null;
                  }
                  else{
                    return "Password Mismatch";
                  }
                },
                decoration: InputDecoration(
                    // label: Text('Confirm Password'),
                    hintText: 'Confirm Password',
                    hintStyle: TextStyle(
                      color: ColorConstants.secondaryColorLight,
                    ),
                    contentPadding:
                    EdgeInsets.symmetric(vertical: 0.h, horizontal: 1.8.h),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                          color: ColorConstants.secondaryColorLight, width: 0.2.h),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.primaryColorDark,
                        width: 0.16.h,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3.h),
                borderSide: BorderSide(
                  color: ColorConstants.appThemeColorRed,
                  width: 0.16.h,
                ),
              ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.secondaryColorLight,
                        width: 0.16.h,
                      ),
                    ),
                    filled: true,
                    fillColor: ColorConstants.darkGery),
              ),
            ),
            SizedBox(
              height: 3.h,
            ),
            Padding(
              padding: EdgeInsets.only(right: 5.h),
              child: Align(
                alignment: Alignment.topRight,
                child: Container(
                    height: 5.h,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_controller.formGlobalKey.currentState!.validate()) {
                          _controller.formGlobalKey.currentState!.save();
                          _controller.sendOTP(ref, context);
                        }



                        // Navigator.of(context).push(
                        //     MaterialPageRoute(builder: (context) =>  LoginForm2()));
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 3.h,
                          right: 3.h,
                        ),
                        child: Text(
                          "Register",
                          style: TextStyle(
                              color: Colors.white, fontSize: 13.sp),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: ColorConstants.primaryColorDark,
                          shape: RoundedRectangleBorder(
                              side: BorderSide(color: ColorConstants.secondaryColorLight),
                              borderRadius: BorderRadius.circular(3.h)),
                          textStyle: TextStyle(
                              fontSize: 10.sp, fontWeight: FontWeight.bold)),
                    )),
              ),
            ),
          ]),
        ),
      ),
      // child: formKey,
    );
  }

   authButton(SentOtpState state,WidgetRef ref,BuildContext context){
    if(state is SendOtpResult || state is SendOtpLoading){
      return
        ;
    }
    else if(state is SendOtpInitial || state is SendOtpError){
      return
        Padding(
        padding: EdgeInsets.only(right: 5.h),
        child: Align(
          alignment: Alignment.topRight,
          child: Container(
              child: ElevatedButton(
                onPressed: (){
                  _controller.sendOTP(ref, context);
                },
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 3.h,
                    right: 3.h,
                  ),
                  child: Text(
                    'Register',
                    style: TextStyle(color: Colors.white, fontSize: 13.sp),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                    backgroundColor: ColorConstants.appThemeColorRed,
                    shape: ContinuousRectangleBorder(
                        borderRadius: BorderRadius.circular(2.h)),
                    textStyle: TextStyle(
                        fontSize: 10.sp, fontWeight: FontWeight.bold)),
              )),
        ),
      );
    }
  }
}
