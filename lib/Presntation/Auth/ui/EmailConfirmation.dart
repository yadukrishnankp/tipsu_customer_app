import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ColorConstants.dart';
import '../controller/EmailConfirmationController.dart';

class EmailConfirmation extends StatefulWidget {
  const EmailConfirmation({Key? key}) : super(key: key);

  @override
  State<EmailConfirmation> createState() => _EmailConfirmationState();
}

class _EmailConfirmationState extends State<EmailConfirmation> {
  TextEditingController emailController = TextEditingController();
  EmailConfirmationController controller = EmailConfirmationController();
  final formGlobalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        centerTitle: true,
        title: Text(
          'Forgot password',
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
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 20.h,
            ),
            Container(
              height: 40.h,
              child: Container(
                margin: EdgeInsets.only(left: 3.h, right: 3.h),
                // height: 30.h,
                decoration: BoxDecoration(
                    color: ColorConstants.secondaryColorLight,
                    borderRadius: BorderRadius.circular(2.h)),
                child: Form(
                  key: formGlobalKey,
                  autovalidateMode: AutovalidateMode.always,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        height: 2.h,
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: 2.h,
                          top: 2.h,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Email',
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
                            validator: (value) {
                              if (!EmailValidator.validate(value.toString())) {
                                return "enter valid email address";
                              } else {
                                return null;
                              }
                            },
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.primaryColorDark),
                            decoration: InputDecoration(
                                helperText:
                                    "enter email associated with your Tipsu account",
                                helperStyle: GoogleFonts.ptSansCaption(
                                  color: ColorConstants.primaryColorDark,
                                ),
                                hintText: 'Type your email',
                                hintStyle: GoogleFonts.ptSansCaption(
                                    color: Colors.grey),
                                contentPadding:
                                    EdgeInsets.only(bottom: 0, top: 1.h),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: ColorConstants
                                          .secondaryColorLight), //<-- SEE HERE
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: ColorConstants
                                          .primaryColorDark), //<-- SEE HERE
                                ))),
                      ),
                      SizedBox(
                        height: 1.h,
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 2.h),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                              onPressed: () {
                                if (formGlobalKey.currentState!.validate()) {
                                  formGlobalKey.currentState!.save();
                                  controller.sendOtp(
                                      emailController.text.toString(), context);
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
                        height: 2.h,
                      ),
                      Container(
                        height: 14.2.h,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(2.h),
                              bottomLeft: Radius.circular(2.h)),
                          child: Image.asset(
                            'Assets/signupgraphics2.png',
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
              height: 30.h,
            ),
          ],
        ),

//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 // Container(
//                 //   height: 20.h,
//                 //   child: Padding(
//                 //     padding: EdgeInsets.only(top: 8.h, left: 5.h),
//                 //     child: Column(
//                 //       children: [
//                 //         Align(
//                 //           alignment: Alignment.centerLeft,
//                 //           child: Text(
//                 //             'Hello',
//                 //             style: GoogleFonts.ptSansCaption(
//                 //                 textStyle: TextStyle(
//                 //                     fontWeight: FontWeight.w500,
//                 //                     color: ColorConstants.secondaryColorLight,
//                 //                     fontSize: 18.sp)),
//                 //           ),
//                 //         ),
//                 //         SizedBox(
//                 //           height: 0.5.h,
//                 //         ),
//                 //         Align(
//                 //           alignment: Alignment.centerLeft,
//                 //           child: Text(
//                 //             'Welcome To Tipsu',
//                 //             style: GoogleFonts.ptSansCaption(
//                 //                 textStyle: TextStyle(
//                 //                     fontWeight: FontWeight.w400,
//                 //                     color: ColorConstants.secondaryColorLight,
//                 //                     fontSize: 13.sp)),
//                 //           ),
//                 //         ),
//                 //       ],
//                 //     ),
//                 //   ),
//                 // ),
//
// ,
//                 // SizedBox(height: 5.h,),
//                 CircleAvatar(backgroundColor: Colors.grey,
//                     child: InkWell(
//                       onTap: (){
//                         Get.back();
//                       },
//                         child: Icon(Icons.close,color: ColorConstants.secondaryColorLight,)))
//
//               ],
//             ),
      ),
    );
  }
}
