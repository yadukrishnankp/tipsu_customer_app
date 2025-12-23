import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ColorConstants.dart';
import '../controller/LoginForm2Controller.dart';
import '../controller/LoginForm3Controller.dart';
import '../controller/SingUpController.dart';

class SignUpEmailScreen extends ConsumerWidget {
  SignUpEmailScreen({Key? key}) : super(key: key);
  List<String> list = ["Male", "Female"];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return
      Container(
      child: Container(
        margin: EdgeInsets.only(left: 0.5.h, right: 0.5.h),
        decoration: BoxDecoration(
            color: ColorConstants.secondaryColorLight,
            borderRadius: BorderRadius.circular(2.h)),
        child: Form(
          key: ref.watch(signupEmailGlobalKeyProvider),
          autovalidateMode: AutovalidateMode.always,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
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
                    keyboardType: TextInputType.emailAddress,
                  validator: (value){
                    if(!EmailValidator.validate(value.toString())){
                      return "Enter valid email address";
                    }
                    else{
                      return null;
                    }

                  },
                    controller: ref.watch(emailProvider),
                    style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.primaryColorDark),
                    decoration: InputDecoration(
                        hintText: 'Type your email',
                        hintStyle: GoogleFonts.ptSansCaption(color: Colors.grey),
                        contentPadding: EdgeInsets.only(bottom: 0, top: 1.h),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: ColorConstants
                                  .secondaryColorLight), //<-- SEE HERE
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color:
                                  ColorConstants.primaryColorDark), //<-- SEE HERE
                        ))),
              ),

              Padding(
                padding: EdgeInsets.only(
                  left: 2.h,
                  // top: 4.h,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Gender',
                    style: GoogleFonts.ptSansCaption(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w400,
                        color: ColorConstants.primaryColorDark),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.h, right: 2.h),
                child: Container(
                  width: double.infinity,
                  child: DropdownButtonFormField(
                    validator: (value){
                      if(value==null){
                        return "Select Your Gender";
                      }
                      else{
                        return null;
                      }
                    },
                    isExpanded: true,
                    value: ref.watch(genderProvider) == ''
                        ? null
                        : ref.watch(genderProvider),
                    hint: Text(
                      'Select Your Gender',
                      style: GoogleFonts.ptSansCaption(
                          textStyle:
                              TextStyle(color: Colors.grey)),
                    ),
                    // iconSize: 2,
                    style: GoogleFonts.ptSansCaption(
                        textStyle:
                            TextStyle(color: ColorConstants.primaryColorDark)),
                    items: list.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if(value!.isNotEmpty){
                        ref.read(genderProvider.notifier).state = value.toString();
                      }

                    },
                  ),
                ),

              ),

              SizedBox(
                height: 1.h,
              ),
              Container(
                height: 17.2.h,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(2.h),
                      bottomLeft: Radius.circular(2.h)),
                  child: Image.asset(
                    'Assets/signupimg2.jpg',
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
    );
  }
}
