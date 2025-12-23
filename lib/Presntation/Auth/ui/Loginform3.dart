import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm3Controller.dart';
import 'package:tipsu_user_app/utils/InputValidation.dart';

import '../../../app constant/ColorConstants.dart';
import 'Loginform4.dart';

class Loginform3 extends ConsumerWidget with InputValidation {
   Loginform3({Key? key}) : super(key: key);
   LoginForm3Controller _controller=LoginForm3Controller();

  @override
  Widget build(BuildContext context,WidgetRef ref) {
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
                padding: EdgeInsets.only(top: 7.h, bottom: 2.h),
                child: Container(
                  width: double.infinity,
                  height: 26.5.h,
                  child: Image.asset('Assets/8002250-removebg-preview 1.jpg'),
                ),
              ),
            ),
            Center(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 5.h, right: 5.h),
                    child: Text(
                      'Lorem ipsum dolor sit amet, consecteturadipiscing elit, sed do eiusmod temporincididunt ut labore et dolore magna. ',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 17.sp,
                      ),
                    ),
                  ),
                  // Padding(
                  //   padding: EdgeInsets.only(top: 1.h),
                  //   child: Text(
                  //     'TIPSU',
                  //     style: TextStyle(
                  //         color: ColorConstants.appThemeColorRed,
                  //         fontWeight: FontWeight.w800,
                  //         fontSize: 18.sp),
                  //   ),
                  // )
                ],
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
              margin: EdgeInsets.fromLTRB(5.h, 2.h, 5.h, 1.h),
              child: TextFormField(
                controller: ref.watch(phoneProvider),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.phone,
                style: TextStyle(
                  color: ColorConstants.secondaryColorLight
                ),
                onChanged: (value){
                 // _controller.onPhoneChange(value, ref);
                },
                validator: (value) {
                  if (isMobileValid(value.toString())) {
                    return null;
                  }
                  else{
                    return "enter valid phone number";
                  }
                },
                decoration: InputDecoration(
                    // label: Text('Phone'),
                  hintStyle: TextStyle(
                    color: ColorConstants.secondaryColorLight
                  ),
                    hintText: 'Phone',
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
                controller: ref.watch(emailProvider),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(
                    color: ColorConstants.secondaryColorLight
                ),
                onChanged: (value){

                },
                validator: (value) {
                  if (isEmailValid(value.toString())) {
                    return null;
                  }
                  else{
                    return "Enter valid email address";
                  }
                },
                decoration: InputDecoration(
                    // label: Text('Email'),
                    hintText: 'Email',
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
                          color: ColorConstants.secondaryColorLight, width: 0.2.h),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.primaryColorDark,
                        width: 0.16.h,
                      ),
                    ),
                    errorBorder:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.appThemeColorRed,
                        width: 0.16.h,
                      ),
                    ) ,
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
                          Get.to(LoginForm4());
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
