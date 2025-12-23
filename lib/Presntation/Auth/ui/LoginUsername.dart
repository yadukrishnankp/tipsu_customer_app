import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginUserNameController.dart';

import '../../../app constant/ColorConstants.dart';
import 'package:get/get.dart';
import '../../../utils/InputValidation.dart';
import '../state/AuthRegState.dart';
import 'LoginForm2.dart';

class LoginUsername extends ConsumerWidget with InputValidation {
  LoginUsername({Key? key}) : super(key: key);

  LoginUserNameController _controller = LoginUserNameController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(Icons.arrow_back_ios, color: ColorConstants.secondaryColorLight,)),
      ),
      body: SingleChildScrollView(
        // physics: NeverScrollableScrollPhysics(),
        child: Form(
          key: _controller.formGlobalKey,
          child: Column(children: [
            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 5.h, bottom: 1.h),
                child: Container(
                  width: double.infinity,
                  height: 24.5.h,
                  child: Image.asset('Assets/8833046-removebg-preview 1.png'),
                ),
              ),
            ),
            Center(
              child: Column(
                children: [
                  Text(
                    'Hello Welcome to',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 18.sp),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 1.h),
                    child: Text(
                      'TIPSU',
                      style: TextStyle(
                          color: ColorConstants.secondaryColorLight,
                          fontWeight: FontWeight.w800,
                          fontSize: 18.sp),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 9.h,
            ),
            Container(
              decoration: BoxDecoration(
                // boxShadow: [
                //   // BoxShadow(
                //   //   color: Colors.grey.withOpacity(0.3),
                //   //   spreadRadius: 1,
                //   //   blurRadius: 5,
                //   //   offset: Offset(0, 2),
                //   // ),
                // ],
              ),
              margin: EdgeInsets.fromLTRB(5.h, 2.h, 5.h, 1.h),
              child: TextFormField(
                controller: ref.watch(nameProvider),
                textInputAction: TextInputAction.next,
                style: TextStyle(color: ColorConstants.secondaryColorLight),
                onChanged: (value) {},
                validator: (value) {
                  if (nameValid(value.toString())) {
                    return null;
                  } else {
                    return "Enter Name";
                  }
                },
                decoration: InputDecoration(
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                          color: ColorConstants.primaryColorDark,
                          width: 0.15.h),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                          color: ColorConstants.appThemeColorRed,
                          width: 0.15.h),
                    ),
                    // label: Text('Name'),
                    hintText: 'Name',
                    labelStyle: TextStyle(
                      color: Colors.black26,
                      fontSize: 14.sp,
                    ),
                    hintStyle: TextStyle(fontSize: 13.sp,color: ColorConstants.secondaryColorLight),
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
                          width: 0.15.h),
                    ),
                    // border: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(10),
                    //     borderSide:
                    //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                    filled: true,
                    fillColor: ColorConstants.darkGery),
              ),
            ),
            // CustomTextFormFiled(controller: _usernameController, hint: 'username', textInputAction: TextInputAction.done),,
            Container(
              margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
              child: TextFormField(
                controller: ref.watch(userNameProvider),
                style: TextStyle(
                  color: ColorConstants.secondaryColorLight
                ),
                textInputAction: TextInputAction.next,
                onChanged: (value) {},
                validator: (value) {
                  if (nameValid(value.toString())) {
                    return null;
                  }
                  else {
                    return "Enter UserName";
                  }
                },
                decoration: InputDecoration(
                  // label: Text('Username'),
                  hintText: 'Username',
                  hintStyle: TextStyle(
                    color: ColorConstants.secondaryColorLight
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3.h),
                    borderSide: BorderSide(
                        color: ColorConstants.secondaryColorLight, width: 0.2.h),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3.h),
                    borderSide: BorderSide(
                        color: ColorConstants.appThemeColorRed, width: 0.2.h),
                  ),
                  // labelStyle: TextStyle(
                  //   color: Colors.black26,
                  // ),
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
                      width: 0.15.h,
                    ),
                  ),
                  filled: true,
                  fillColor: ColorConstants.darkGery,

                  // BoxShadow(
                  //   offset: Offset(2, 2),
                  //   blurRadius: 12,
                  //   color: Color.fromRGBO(0, 0, 0, 0.13),
                  // )
                ),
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
                        if (_controller.formGlobalKey.currentState!
                            .validate()) {
                          _controller.formGlobalKey.currentState!.save();
                          Get.to(LoginForm2());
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
                          "Next",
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
            // Center(
            //   child: Text('Forgot Password',style: TextStyle(color: Color(0xFFEC4E52), fontSize: 16.sp,fontWeight:FontWeight.bold,),),
            // )
          ]),
        ),
      ),
      // child: formKey,
    );
  }
}
