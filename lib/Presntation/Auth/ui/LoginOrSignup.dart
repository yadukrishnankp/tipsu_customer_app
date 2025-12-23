import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/services.dart';
import '../../../app constant/ColorConstants.dart';
import '../../Cart/state/GetCartState.dart';
import '../../Home/state/HomeFeedPostState.dart';
import '../../OnBoard/ui/PrivacyPolicies.dart';
import '../../UserProfile/state/GetUserProfileState.dart';
import 'Login.dart';
import 'SignUp.dart';
class LoginOrSignUp extends HookConsumerWidget {
  LoginOrSignUp({Key? key}) : super(key: key);
  DateTime? currentBackPressTime;
  String pathPDF = "";



  Future<File> fromAsset(String asset, String filename) async {
    // To open from assets, you can copy them to the app storage folder, and the access them "locally"
    Completer<File> completer = Completer();

    try {
      var dir = await getApplicationDocumentsDirectory();
      File file = File("${dir.path}/$filename");
      var data = await rootBundle.load(asset);
      var bytes = data.buffer.asUint8List();
      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
      pathPDF=file.path.toString();
      print("hey"+file.path.toString());
    } catch (e) {
      print(e.toString());
      throw Exception('Error parsing asset file!');
    }

    return completer.future;
  }


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(
        () => () {
              ref.invalidate(getcartProvider);
              ref.invalidate(getUserProfileProvider);
              ref.invalidate(homeFeedPostProvider);
            },
        []);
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
        body: Container(
          height: double.infinity,
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  child: Padding(
                    padding: EdgeInsets.only(top: 8.h, left: 5.h),
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Hello',
                            style: GoogleFonts.ptSansCaption(
                                textStyle: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 18.sp)),
                          ),
                        ),
                        SizedBox(
                          height: 0.5.h,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Welcome To Tipsu',
                            style: GoogleFonts.ptSansCaption(
                                textStyle: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 13.sp)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 8,
                child: Container(
                  child: Center(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Hero(
                          tag: "login",
                          child: Material(
                            color: Colors.transparent,
                            child: Container(
                              margin: EdgeInsets.only(left: 3.h, right: 3.h),
                              child: InkWell(
                                onTap: () {
                                  Get.to(Login());

                                  // Future.delayed(Duration(milliseconds: 600), () {
                                  //   Get.to(()=>Login(),duration:Duration(seconds: 1) );
                                  //
                                  //   // Trigger Hero animation here
                                  //   // Navigator.push(
                                  //   //     context,
                                  //   //     PageRouteBuilder(
                                  //   //         transitionDuration: Duration(seconds: 1),
                                  //   //         pageBuilder: (_, __, ___) => Login()));
                                  // });

                                },
                                child: Padding(
                                  padding: EdgeInsets.only(left: 1.h),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Container(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Login',
                                                style: GoogleFonts.ptSansCaption(
                                                    textStyle: TextStyle(
                                                        color: ColorConstants
                                                            .primaryColorDark,
                                                        fontSize: 17.sp,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                              ),
                                              SizedBox(
                                                height: 0.5.h,
                                              ),
                                              Text('Already Registered ?',
                                                  style: GoogleFonts.ptSansCaption(
                                                      textStyle: TextStyle(
                                                          color: Colors.grey,
                                                          fontSize: 11.sp,
                                                          fontWeight:
                                                              FontWeight.w400)))
                                            ],
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          child: Stack(
                                            // fit: StackFit.expand,
                                            children: [
                                              Image.asset(
                                                'Assets/loginimg1.jpg',
                                                fit: BoxFit.fill,
                                                height: double.infinity,
                                                width: double.infinity,
                                              ),
                                              Align(
                                                alignment: Alignment.center,
                                                child: Container(
                                                  child: CircleAvatar(
                                                    backgroundColor: ColorConstants
                                                        .primaryColorDark,
                                                    radius: 2.h,
                                                    child: Icon(
                                                      Icons
                                                          .arrow_forward_ios_rounded,
                                                      size: 2.h,
                                                      color: ColorConstants
                                                          .secondaryColorLight,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2.h),
                                color: ColorConstants.secondaryColorLight,
                              ),
                              height: 22.h,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        InkWell(
                          onTap: () {
                            // Navigator.push(
                            //     context,
                            //     PageRouteBuilder(
                            //         transitionDuration: Duration(seconds: 1),
                            //         pageBuilder: (_, __, ___) => SignUp()));
                            Get.to(SignUp());
                          },
                          child: Container(
                            margin: EdgeInsets.only(left: 3.h, right: 3.h),
                            child: Padding(
                              padding: EdgeInsets.only(left: 1.h),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Container(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'SignUp',
                                            style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    color: ColorConstants
                                                        .primaryColorDark,
                                                    fontSize: 17.sp,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ),
                                          SizedBox(
                                            height: 0.5.h,
                                          ),
                                          Text('New To Tipsu ?',
                                              style: GoogleFonts.ptSansCaption(
                                                  textStyle: TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 11.sp,
                                                      fontWeight:
                                                          FontWeight.w400)))
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      child: Stack(
                                        // fit: StackFit.expand,
                                        children: [
                                          Image.asset(
                                            'Assets/loginimg2.jpg',
                                            fit: BoxFit.fill,
                                            height: double.infinity,
                                            width: double.infinity,
                                          ),
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              child: CircleAvatar(
                                                backgroundColor: ColorConstants
                                                    .primaryColorDark,
                                                radius: 2.h,
                                                child: Icon(
                                                  Icons
                                                      .arrow_forward_ios_rounded,
                                                  size: 2.h,
                                                  color: ColorConstants
                                                      .secondaryColorLight,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2.h),
                              color: ColorConstants.secondaryColorLight,
                            ),
                            height: 22.h,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Center(
                        child: InkWell(
                          onTap: ()async {
                           await fromAsset("Assets/privacypolicy.pdf", "privacypolicy.pdf");
                            Get.to(PrivacyPolocies(path:pathPDF,title: "Privacy & Policies",));
                          },
                          child: Text(
                            'Privacy & Policies',
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 12.sp),
                          ),
                        ),
                      ),
                      Center(
                        child: InkWell(
                          onTap: ()async {
                            await fromAsset("Assets/Termsconditions.pdf", "Termsconditions.pdf");
                            Get.to(PrivacyPolocies(path:pathPDF,title: "Terms & Conditions",));
                          },
                          child: Text(
                            'Terms & Conditions',
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 12.sp),
                          ),
                        ),
                      ),
                      Center(
                        child: InkWell(
                          onTap: ()async {
                            await fromAsset("Assets/cancellationrefundpolicy.pdf", "cancellationrefundpolicy.pdf");
                            Get.to(PrivacyPolocies(path:pathPDF,title: "Cancellation & Refund Policy",));
                          },
                          child: Text(
                            'Cancellation & Refund Policy',
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 12.sp),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
