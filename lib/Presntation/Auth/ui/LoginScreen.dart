import 'dart:io';

import 'package:connection_notifier/connection_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginScreenController.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/LoginUsername.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';

import '../../../app constant/ColorConstants.dart';

class LoginScreen extends ConsumerWidget {
  LoginScreen({Key? key}) : super(key: key);
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  LoginScreenController _controller = LoginScreenController();
  DateTime? currentBackPressTime;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return WillPopScope(
      onWillPop: () {
        DateTime now = DateTime.now();
        if (currentBackPressTime == null ||
            now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
          currentBackPressTime = now;
          // CustomSnackbar().InfoSnackBar('Exit', 'Press Back Again To Exit');
          return Future.value(false);
        }
        SystemNavigator.pop();
        return Future.value(true);
      },
      child: Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        body: SingleChildScrollView(
          child: Column(children: [
            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 15.h),
                child: Container(
                  width: double.infinity,
                  height: 24.5.h,
                  child: Image.asset('Assets/vector.png'),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: 0.h,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Center(
                  child: Text(
                    'LOGIN',
                    style: TextStyle(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.bold,
                        color: ColorConstants.secondaryColorLight),
                  ),
                ),
              ),
            ),
            // CustomTextFormFiled(controller: _usernameController, hint: 'username', textInputAction: TextInputAction.done),
            Container(
              margin: EdgeInsets.fromLTRB(5.h, 2.h, 5.h, 1.h),
              child: TextFormField(
                controller: usernameController,
                style: TextStyle(color: ColorConstants.secondaryColorLight),
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Username";
                  }
                },
                decoration: InputDecoration(
                    // label: Text('Username'),
                    hintText: 'Username',
                    hintStyle:
                        TextStyle(color: ColorConstants.secondaryColorLight),
                    // labelStyle: TextStyle(
                    //   color: ColorConstants.secondaryColorLight,
                    // ),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.8.h),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.secondaryColorLight,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: Colors.black12,
                        width: 0.5,
                      ),
                    ),
                    // border: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(10),
                    //     borderSide:
                    //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                    prefixIcon: Icon(Icons.person, color: Colors.grey),
                    filled: true,
                    fillColor: ColorConstants.darkGery),
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
              child: TextFormField(
                controller: passwordController,
                style: TextStyle(color: ColorConstants.secondaryColorLight),
                obscureText: true,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.name,
                // obscureText: _obsecurepassword,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Password";
                  }
                },
                decoration: InputDecoration(
                    // label: Text('Password'),
                    hintText: 'Enter Password..!',
                    hintStyle:
                        TextStyle(color: ColorConstants.secondaryColorLight),
                    // labelStyle: TextStyle(
                    //   color: Colors.black26,
                    // ),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.8.h),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.secondaryColorLight,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: Colors.black12,
                        width: 0.5,
                      ),
                    ),
                    // border: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(10),
                    //     borderSide:
                    //     const BorderSide(width: 0, style: BorderStyle.none)),
                    prefixIcon: Icon(Icons.lock, color: Colors.grey),
                    // suffixIcon: IconButton(
                    //   color: Colors.grey,
                    //   icon: Icon(_obsecurepassword
                    //       ? Icons.visibility
                    //       : Icons.visibility_off),
                    //   onPressed: () {
                    //     setState(() {
                    //       _obsecurepassword = !_obsecurepassword;
                    //     });
                    //   },
                    // ),
                    filled: true,
                    fillColor: ColorConstants.darkGery),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 5.h, top: .5.h, right: 5.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Remember me?",
                        style: TextStyle(
                            color: ColorConstants.secondaryColorLight,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold),
                      ),
                      Icon(
                        Icons.verified,
                        size: 13.sp,
                        color: ColorConstants.secondaryColorLight,
                      ),
                    ],
                  ),
                  Text(
                    'Forgot Password? ',
                    style: TextStyle(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),

            SizedBox(
              height: 3.h,
            ),
            Center(
              child: Container(
                height: 5.h,
                  margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
                  width: double.infinity,
                  child: ElevatedButton(
                onPressed: () {
                  // print("username" + usernameController.text.toString());
                  // _controller.userAuth(context, ref, passwordController.text,
                  //     usernameController.text);
                },
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 3.h,
                    right: 3.h,
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(color: ColorConstants.primaryColorDark, fontSize: 13.sp),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                    backgroundColor: ColorConstants.secondaryColorLight,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3.h)
                    ),
                    textStyle: TextStyle(
                        fontSize: 10.sp, fontWeight: FontWeight.bold,
                    color: ColorConstants.primaryColorDark)),
              )),
            ),
            SizedBox(
              height: 2.h,
            ),
            Padding(
                padding: EdgeInsets.only(left: 5.h, top: .5.h, right: 5.h),
                child: Row(children: <Widget>[
                  Expanded(
                      child: Divider(
                    color: ColorConstants.secondaryColorLight,
                    thickness: .05.h,
                  )),
                  Padding(
                    padding: EdgeInsets.only(left: .5.h, right: .5.h),
                    child: Text(
                      "or",
                      style:
                          TextStyle(color: ColorConstants.secondaryColorLight),
                    ),
                  ),
                  Expanded(
                      child: Divider(
                    color: ColorConstants.secondaryColorLight,
                    thickness: .05.h,
                  )),
                ])),
            SizedBox(
              height: 2.h,
            ),
            Padding(
              padding: EdgeInsets.only(left: 15.h, right: 15.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      // _controller.signIn(context);
                      if (Platform.isIOS) {
                        _controller.signInIos(context);
                      } else if (Platform.isAndroid) {
                        _controller.signIn(context,ref);
                      }
                    },
                    child: Image.asset(
                      'Assets/googlelogo.png',
                      height: 5.h,
                    ),
                  ),
                  Image.asset(
                    'Assets/fblogo.png',
                    height: 3.6.h,
                  ),
                  Image.asset(
                    'Assets/Login_applelogo.png',
                    height: 3.8.h,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 4.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account?',
                  style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12.sp,
                    color: ColorConstants.lightGrey,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(LoginUsername());
                  },
                  child: Padding(
                    padding: EdgeInsets.only(left: 1.h, right: 1.h),
                    child: Text(
                      'Sign up',
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorConstants.secondaryColorLight,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ]),
        ),
        // child: formKey,
      ),
    );
  }
}
