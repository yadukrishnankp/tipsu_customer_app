import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:lottie/lottie.dart';

import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../Data/Local/SharedPreferenceUser.dart';
import '../../Helper/NavigationHelper.dart';
import '../Auth/ui/LoginOrSignup.dart';
import '../OnBoard/controller/SplashScreenController.dart';

class CustomDialog {

  sessionExpireDialog(Ref ref){
    Get.defaultDialog(
        barrierDismissible: false,
        onWillPop: ()async {
          return false;
        },
        content: Container(
          height: 10.h,
          child: Center(
            child:  Padding(
              padding: EdgeInsets.only(left: 2.h,right: 2.h),
              child: Text("Login Session expired or invalid token",
                textAlign: TextAlign.center,
                style: GoogleFonts.ptSansCaption(color: Colors.grey,
                  fontSize: 11.sp
                ),),
            ),

          ),
        ),
        backgroundColor: ColorConstants.darkGery,
        title: "Session Expired",
        middleText:"Login Session expired or invalid token" ,
        confirm:  Container(
          margin: EdgeInsets.only(left: 4.h,right: 4.h,bottom: 2.h),
          width: double.infinity,
          height: 4.h,
          child: ElevatedButton(onPressed: () async{
            Navigator.of(Get.overlayContext!, rootNavigator: true).pop();
            SharedPreferenceUser userPref =
            SharedPreferenceUser();
            ref.invalidate(userDataProvider);
            ref.read(bearerProvider.notifier).state ="";
            await userPref.remove();
            Get.offAll(LoginOrSignUp());
            },
              style: ElevatedButton.styleFrom(
                  backgroundColor: ColorConstants.secondaryColorLight,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3.h)
                  )
              ),
              child: Text("Okay",style: GoogleFonts.ptSansCaption(color: ColorConstants.primaryColorDark),)),
        ),
        titleStyle: GoogleFonts.ptSansCaption(
          color: ColorConstants.secondaryColorLight,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600
        ),
        titlePadding: EdgeInsets.only(top: 2.h),
        middleTextStyle: TextStyle(color: Colors.white),
        radius: 3.h
    );
  }
  loadingDialog(BuildContext context) {
    showDialog(
        // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          return WillPopScope(
            onWillPop: () async {
              print("backClicked");
              return false;
            },
            child: Padding(
              padding: EdgeInsets.only(
                  left: 13.h, right: 13.h, top: 41.h, bottom: 41.h),
              child: Dialog(
                // The background color
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(1.5.h)),
                child: Container(
                  // width: MediaQuery.of(context).size.width*0.45,
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 0.8.h,
                      color: ColorConstants.primaryColorDark,
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }

  addedToCartDialog(BuildContext context) {
    showDialog(
      // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          Future.delayed(Duration(seconds: 2), () {
            Navigator.of(context).pop(true);
          });
          return WillPopScope(
              onWillPop: () async {
                print("backClicked");
                return false;
              },
              child: Padding(
                padding: EdgeInsets.only(left: 10.w, right: 10.w),
                child: Dialog(
                  // The background color
                    backgroundColor: ColorConstants.darkGery,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(2.h)),
                    child: Container(
                      height: 30.h,
                      // width: 10.w,
                      decoration: BoxDecoration(
                          color: ColorConstants.darkGery,
                          borderRadius: BorderRadius.circular(2.h)),
                      // width: MediaQuery.of(context).size.width*0.45,

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                              height: 20.h,
                              child: Lottie.asset('Assets/addtocartanim.json',
                                  fit: BoxFit.fill)),
                          Text(
                            'Added to cart successfully',
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 12.sp),
                          )
                        ],
                      ),
                    )),
              ));
        });
  }


  orderSuccessDialog(BuildContext context) {
    showDialog(
        // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          Future.delayed(Duration(seconds: 3), () {
            Navigator.of(context).pop(true);
            print("popupdown");
          });
          return WillPopScope(
              onWillPop: () async {
                print("backClicked");
                return false;
              },
              child: Padding(
                padding: EdgeInsets.only(left: 10.w, right: 10.w),
                child: Dialog(
                    // The background color
                    backgroundColor: ColorConstants.darkGery,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(2.h)),
                    child: Container(
                      height: 30.h,
                      // width: 10.w,
                      decoration: BoxDecoration(
                          color: ColorConstants.darkGery,
                          borderRadius: BorderRadius.circular(2.h)),
                      // width: MediaQuery.of(context).size.width*0.45,

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                              height: 20.h,
                              child: Lottie.asset('Assets/successlottie.json',
                                  fit: BoxFit.fill)),
                          Text(
                            'Order Placed Successfully',
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 12.sp),
                          )
                        ],
                      ),
                    )),
              ));
        });
  }


  successDialog(BuildContext context,String message,String root) {
    NavigatorHelperInterface interface=NavigatorHelperInterface();
    showDialog(
      // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {

          return WillPopScope(
              onWillPop: () async {
                print("backClicked");
                return false;
              },
              child: Dialog(
                // The background color
                  backgroundColor: ColorConstants.darkGery,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.h)),
                  child: Container(
                    height: 22.h,
                    // width: 10.w,
                    decoration: BoxDecoration(
                        color: ColorConstants.darkGery,
                        borderRadius: BorderRadius.circular(2.h)),
                    // width: MediaQuery.of(context).size.width*0.45,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.only(top: 2.h),
                            child: Text('Success',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15.sp)),
                          ),
                        ),
                        Expanded(
                          flex: 7,
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.only(left: 2.h,right: 2.h),
                              child: Text(
                                message,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.ptSansCaption(
                                    color: Colors.grey,
                                    fontSize: 12.sp),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: SizedBox(
                            width: double.infinity,
                            child: Padding(
                              padding: EdgeInsets.only(left: 15.w,right: 15.w,bottom: 2.h),
                              child: ElevatedButton(onPressed: () {
                                if(root=='login'){
                                  interface.getOffAllLogin();
                                }
                                else if(root=="home"){
                                  interface.getOffAllHome();
                                }
                                else if(root=="back"){
                                  interface.getBack();
                                }
                                else if(root=='pop'){
                                  interface.pop();
                                }
                              },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: ColorConstants.secondaryColorLight,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(3.h)
                                      )
                                  ),
                                  child: Text('Okay',
                                    style: GoogleFonts.ptSansCaption(
                                        color: ColorConstants.primaryColorDark
                                    ),)),
                            ),
                          ),
                        )
                      ],
                    ),
                  )));
        });
  }

  paymentDialog(BuildContext context,String message) {
    showDialog(
      // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          Future.delayed(Duration(seconds: 3), () {

          });
          return WillPopScope(
              onWillPop: () async {
                print("backClicked");
                return false;
              },
              child: Dialog(
                // The background color
                  backgroundColor: ColorConstants.darkGery,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(2.h),),
                  child: Container(
                    height: 22.h,
                    // width: 10.w,
                    decoration: BoxDecoration(
                        color: ColorConstants.darkGery,
                        borderRadius: BorderRadius.circular(2.h)),
                    // width: MediaQuery.of(context).size.width*0.45,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.only(top: 2.h),
                            child: Text('Payment Processing',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15.sp)),
                          ),
                        ),
                        Expanded(
                          flex: 7,
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.only(left: 2.h,right: 2.h),
                              child: CircularProgressIndicator(
                                color: ColorConstants.secondaryColorLight,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: SizedBox(
                            width: double.infinity,
                            child: Padding(
                              padding: EdgeInsets.only(left: 8.w,right: 8.w,bottom: 2.h),
                              child: Text(
                                "Do not close This app or this page",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.ptSansCaption(
                                  color: Colors.grey
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  )));
        });
  }



  messageDialog(BuildContext context,String message) {
    showDialog(
        // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {
          Future.delayed(Duration(seconds: 3), () {

          });
          return WillPopScope(
              onWillPop: () async {
                print("backClicked");
                return false;
              },
              child: Dialog(
                  // The background color
                  backgroundColor: ColorConstants.darkGery,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.h),),
                  child: Container(
                    height: 22.h,
                    // width: 10.w,
                    decoration: BoxDecoration(
                        color: ColorConstants.darkGery,
                        borderRadius: BorderRadius.circular(2.h)),
                    // width: MediaQuery.of(context).size.width*0.45,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.only(top: 2.h),
                            child: Text('Message',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15.sp)),
                          ),
                        ),
                        Expanded(
                          flex: 7,
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.only(left: 2.h,right: 2.h),
                              child: Text(
                                message,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.ptSansCaption(
                                    color: Colors.grey,
                                    fontSize: 12.sp),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: SizedBox(
                            width: double.infinity,
                            child: Padding(
                              padding: EdgeInsets.only(left: 15.w,right: 15.w,bottom: 2.h),
                              child: ElevatedButton(onPressed: () {
                                // Navigator.of(context).pop();

                                Navigator.of(context).pop(true);
                              },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ColorConstants.secondaryColorLight,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(3.h)
                                    )
                                  ),
                                  child: Text('Okay',
                                  style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.primaryColorDark
                                  ),)),
                            ),
                          ),
                        )
                      ],
                    ),
                  )));
        });
  }


}


