import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/OTPAuthController.dart';
import 'package:tipsu_user_app/Presntation/Auth/state/AuthRegState.dart';
import 'package:tipsu_user_app/Presntation/Auth/state/VerifyOtpState.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:tipsu_user_app/main.dart';

import '../../../utils/EmailMasking.dart';


class OTPAuthScreen extends HookConsumerWidget {
  final String otpKey;
  final String email;

  
   OTPAuthScreen({required this.email, required this.otpKey, Key? key}) : super(key: key);

   OTPAuthController _controller=OTPAuthController();
   TextEditingController  textEditingController=TextEditingController();
   OtpFieldController  otpFieldController=OtpFieldController();

  @override
  Widget build(BuildContext context,WidgetRef ref) {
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
            padding: EdgeInsets.only(top: 4.h,bottom: 4.h,left: 4.h,right: 4.h),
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
            child: Text("Enter The Otp Send To "+EmailMasking().maskEmail(email,4,"*"),style: TextStyle(
              fontSize: 9.sp,
              color: ColorConstants.lightGrey,
            ),),
          ),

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
                print("pin"+pin.toString());
                _controller.verifyOtp(pin.toString(), otpKey, email, context, ref);

              },
              onChanged: (pin){
                print("onchnage"+pin);
                otp.value=pin.toString();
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
                    if(otp.value.toString().length!=6){
                      CustomDialog().messageDialog(context, "Enter Valid OTP");
                    }
                    else{
                      _controller.verifyOtp(otp.value.toString(), otpKey, email, context, ref);
                    }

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
