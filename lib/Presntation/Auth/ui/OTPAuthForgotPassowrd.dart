import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ColorConstants.dart';
import '../../../utils/EmailMasking.dart';
import '../controller/OTPAuthController.dart';
import '../controller/OtpAuthForgotPasswordController.dart';
class OTPAuthForgotPassowrd extends StatefulHookConsumerWidget {
  final String otpKey;
  final String email;
  const OTPAuthForgotPassowrd({required this.otpKey, required this.email, Key? key}) : super(key: key);

  @override
  ConsumerState<OTPAuthForgotPassowrd> createState() => _OTPAuthForgotPassowrdState();
}

class _OTPAuthForgotPassowrdState extends ConsumerState<OTPAuthForgotPassowrd> {
  OtpAuthForgotPasswordController _controller=OtpAuthForgotPasswordController();
  TextEditingController  textEditingController=TextEditingController();
  OtpFieldController  otpFieldController=OtpFieldController();
  @override
  Widget build(BuildContext context) {
    final otp=useState('');
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar:AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(Icons.arrow_back_ios, color: ColorConstants.secondaryColorLight,)),
      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.h,bottom: 4.h),
            child: Container(
              child: Center(
                child: Image.asset('Assets/otpverification.png',
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.only(top: 3.h,bottom: 2.h),
              child: Text('Verification Code',
                style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorConstants.secondaryColorLight
                ),),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Text("Enter The Otp Send To "+EmailMasking().maskEmail(widget.email.toString(),4,"*"),style: TextStyle(
              fontSize: 9.sp,
              color: ColorConstants.lightGrey,
            ),),
          ),
          // Container(
          //   padding: EdgeInsets.only(left: 5.h,right: 5.h,top: 3.h,bottom: 5.h),
          //   child: PinCodeTextField(
          //     controller:textEditingController ,
          //     keyboardType: TextInputType.number,
          //     enableActiveFill: true,
          //     appContext: context,
          //     pinTheme: PinTheme(
          //       shape: PinCodeFieldShape.box,
          //       borderRadius: BorderRadius.circular(1.h),
          //       activeColor: ColorConstants.primaryColorDark,
          //       inactiveColor: ColorConstants.primaryColorDark,
          //       disabledColor: ColorConstants.primaryColorDark,
          //       selectedColor: ColorConstants.secondaryColorLight,
          //       activeFillColor: ColorConstants.darkGery,
          //       selectedFillColor: ColorConstants.darkGery,
          //       inactiveFillColor: ColorConstants.darkGery,
          //     ),
          //     textStyle: GoogleFonts.ptSansCaption(
          //         color: ColorConstants.secondaryColorLight
          //     ) ,
          //     pastedTextStyle: GoogleFonts.ptSansCaption(
          //         color: ColorConstants.secondaryColorLight
          //     ),
          //     length: 6,
          //     onChanged: (val){
          //       print("onchnage"+val.toString());
          //       otp=val;
          //     },
          //     onCompleted: (val){
          //       print("oncompltet"+val.toString());
          //       otp=val;
          //     },
          //   ),
          // ),
          Container(
            padding: EdgeInsets.only(left: 5.h,right: 5.h,top: 3.h,bottom: 5.h),
            child: OTPTextField(
              controller: otpFieldController,
              length: 6,
              width: double.infinity,
              fieldWidth: 4.h,
              spaceBetween: 0,
              contentPadding: EdgeInsets.symmetric(vertical: 0,),
              outlineBorderRadius: 1.h,
              otpFieldStyle: OtpFieldStyle(
                  backgroundColor: ColorConstants.darkGery,
                  // borderColor: Colors.lightBlue,
                  // disabledBorderColor: ColorConstants.appThemeColorRed,
                  focusBorderColor: ColorConstants.secondaryColorLight,
                  enabledBorderColor: ColorConstants.primaryColorDark
              ),
              style: TextStyle(
                  fontSize: 15.sp,
                  color: ColorConstants.secondaryColorLight
              ),
              textFieldAlignment: MainAxisAlignment.spaceAround,
              fieldStyle: FieldStyle.box,
              onCompleted: (pin) {
                _controller.verifyOtp(pin.toString(), widget.otpKey, widget.email, context, );

                // print("Completed: " + pin);
                // _controller.OTP=pin.toString();
                // print("otppin"+_controller.OTP.toString());
                // otp=pin;
                // _controller.VerifyOtp(context, ref, email, otpKey, pin);
              },
              onChanged: (pin){
                print("onchnage"+pin);
                otp.value=pin.toString();


                // _controller.OTP=pin.toString();

              },
            ),
          ),
          Center(
            child: Container(
                height: 5.h,
                margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    print("otpPin"+otp.value);
                    _controller.verifyOtp(otp.value, widget.otpKey, widget.email, context,);

                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 3.h,
                      right: 3.h,
                    ),
                    child: Text(
                      "Verify",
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
        ],
      ),
    );
  }
}
