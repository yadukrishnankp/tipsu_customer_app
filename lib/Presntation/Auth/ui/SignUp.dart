import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm2Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm3Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginUserNameController.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';

import '../../../app constant/ColorConstants.dart';
import '../controller/LoginForm5Controller.dart';
import '../controller/SingUpController.dart';
import 'LoginOrSignup.dart';
import 'SignUpEmailScreen.dart';
import 'SignUpPassword.dart';
import 'SingUpNameScreen.dart';
import 'package:email_validator/email_validator.dart';

class SignUp extends HookConsumerWidget {
  SignUp({Key? key}) : super(key: key);


  SingUpController singUpController = SingUpController();
  List<Widget> _list = [
    SingUpNameScreen(),
    SignUpEmailScreen(),
    SignUpPasswordScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = useState(0);
    PageController controller = PageController(
      viewportFraction: 0.9,
      initialPage: currentIndex.value,
    );

    return WillPopScope(
      onWillPop: () async {
        ref.watch(userNameProvider.notifier).state.text='';
        ref.watch(nameProvider.notifier).state.text='';
        ref.watch(emailProvider.notifier).state.text='';
        ref.watch(genderProvider.notifier).state='';
        ref.read(passwordProvider.notifier).state.text='';
        ref.watch(confirmPasswordProvider.notifier).state.text='';
        Get.back();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: ColorConstants.primaryColorDark,
          centerTitle: true,
          title: Text(
            'SignUp',
            style: GoogleFonts.ptSansCaption(
                color: ColorConstants.secondaryColorLight),
          ),
          leading: InkWell(
            onTap: () {
              ref.watch(userNameProvider.notifier).state.text='';
              ref.watch(nameProvider.notifier).state.text='';
              ref.watch(emailProvider.notifier).state.text='';
              ref.watch(genderProvider.notifier).state='';
              ref.read(passwordProvider.notifier).state.text='';
              ref.watch(confirmPasswordProvider.notifier).state.text='';
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios_new,
              color: ColorConstants.secondaryColorLight,
            ),
          ),
        ),
        backgroundColor: ColorConstants.primaryColorDark,
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                SizedBox(
                  height: 12.h,
                ),
                Container(
                  height: 45.h,
                  child: PageView(
                    // physics: NeverScrollableScrollPhysics(),
                    allowImplicitScrolling: false,
                    children: _list!,
                    pageSnapping: true,
                    scrollDirection: Axis.horizontal,
                    // reverse: true,
                    // physics: BouncingScrollPhysics(),
                    controller: controller,
                    onPageChanged: (num) {
                      // print("conchange" + num.toString());
                      //
                      currentIndex.value = num;
                    },
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 3.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [

                      SizedBox(
                        width: 3.h,
                      ),
                      Container(
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 0.6.h,
                              backgroundColor: ColorConstants
                                  .secondaryColorLight,
                              child: CircleAvatar(
                                radius: 0.4.h,
                                backgroundColor: currentIndex.value == 0
                                    ? ColorConstants.secondaryColorLight
                                    : ColorConstants.primaryColorDark,
                              ),
                            ),
                            SizedBox(
                              width: 1.h,
                            ),
                            CircleAvatar(
                              radius: 0.6.h,
                              backgroundColor: ColorConstants
                                  .secondaryColorLight,
                              child: CircleAvatar(
                                radius: 0.4.h,
                                backgroundColor: currentIndex.value == 1
                                    ? ColorConstants.secondaryColorLight
                                    : ColorConstants.primaryColorDark,
                              ),
                            ),
                            SizedBox(
                              width: 1.h,
                            ),
                            CircleAvatar(
                              radius: 0.6.h,
                              backgroundColor: ColorConstants
                                  .secondaryColorLight,
                              child: CircleAvatar(
                                radius: 0.4.h,
                                backgroundColor: currentIndex.value == 2
                                    ? ColorConstants.secondaryColorLight
                                    : ColorConstants.primaryColorDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 3.h,
                      ),
                      Container(
                        // child:
                        // SizedBox(
                        //   height: 3.5.h,
                        child: ElevatedButton(
                            onPressed: () {
                              if (currentIndex.value == 0) {
                                if (ref
                                    .read(signupNameGlobalKeyProvider.notifier)
                                    .state
                                    .currentState!
                                    .validate()) {
                                  ref
                                      .read(
                                      signupNameGlobalKeyProvider.notifier)
                                      .state
                                      .currentState!
                                      .save();
                                  if (_list.length != currentIndex.value + 1) {
                                    controller.animateToPage(
                                        currentIndex.value + 1,
                                        duration: Duration(milliseconds: 500),
                                        curve: currentIndex.value == 0
                                            ? Curves.easeIn
                                            : Curves.easeInBack);
                                    currentIndex.value = currentIndex.value + 1;
                                  }
                                }
                              }
                              else if (currentIndex.value == 1) {
                                if (ref
                                    .read(signupEmailGlobalKeyProvider.notifier)
                                    .state
                                    .currentState!
                                    .validate()) {
                                  ref
                                      .read(
                                      signupEmailGlobalKeyProvider.notifier)
                                      .state
                                      .currentState!
                                      .save();
                                  if (_list.length != currentIndex.value + 1) {
                                    controller.animateToPage(
                                        currentIndex.value + 1,
                                        duration: Duration(milliseconds: 500),
                                        curve: currentIndex.value == 0
                                            ? Curves.easeIn
                                            : Curves.easeInBack);
                                    currentIndex.value = currentIndex.value + 1;
                                  }
                                }
                              } else if (currentIndex.value == 2) {
                                print("curr" + currentIndex.value.toString());
                                if (!ref
                                    .read(signupNameGlobalKeyProvider.notifier)
                                    .state
                                    .currentState!
                                    .validate()) {
                                  ref
                                      .read(
                                      signupNameGlobalKeyProvider.notifier)
                                      .state
                                      .currentState!
                                      .save();
                                  // if (_list.length != currentIndex.value + 1) {
                                  // controller.animateToPage(
                                  //     currentIndex.value + 1,
                                  //     duration: Duration(milliseconds: 500),
                                  //     curve: currentIndex.value == 0
                                  //         ? Curves.easeIn
                                  //         : Curves.easeInBack);
                                  // currentIndex.value = currentIndex.value + 1;
                                  controller.jumpToPage(0);
                                  currentIndex.value = 0;
                                  // }
                                }


                                else if (!ref
                                    .read(signupEmailGlobalKeyProvider.notifier)
                                    .state
                                    .currentState!
                                    .validate()) {
                                  ref
                                      .read(
                                      signupEmailGlobalKeyProvider.notifier)
                                      .state
                                      .currentState!
                                      .save();
                                  // if (_list.length != currentIndex.value + 1) {
                                  // controller.animateToPage(
                                  //     currentIndex.value + 1,
                                  //     duration: Duration(milliseconds: 500),
                                  //     curve: currentIndex.value == 0
                                  //         ? Curves.easeIn
                                  //         : Curves.easeInBack);
                                  // currentIndex.value = currentIndex.value + 1;
                                  controller.jumpToPage(1);
                                  currentIndex.value = 1;
                                  // }
                                }
                                else if (ref
                                    .read(
                                    signuppasswordGlobalKeyProvider.notifier)
                                    .state
                                    .currentState!
                                    .validate()) {
                                  ref
                                      .read(
                                      signuppasswordGlobalKeyProvider.notifier)
                                      .state
                                      .currentState!
                                      .save();
                                  singUpController.sendOtp(context, ref);
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor:
                                ColorConstants.secondaryColorLight,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(2.h))),
                            child: Padding(
                              padding: EdgeInsets.only(left: 1.h, right: 1.h),
                              child: Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: ColorConstants.primaryColorDark,
                              ),
                            )),
                        // ),
                      ),
                      SizedBox(
                        width: 3.h,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
