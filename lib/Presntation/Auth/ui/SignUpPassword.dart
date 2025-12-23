import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/SingUpController.dart';

import '../../../app constant/ColorConstants.dart';
import '../controller/LoginForm5Controller.dart';

class SignUpPasswordScreen extends HookConsumerWidget {
   SignUpPasswordScreen({Key? key}) : super(key: key);
  SingUpController singUpController=SingUpController();
  FocusNode passwordFocusNode=FocusNode();
  FocusNode cPasswordFocusNode=FocusNode();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _obsecure=useState(true);
    return Container(
      // height: 60.h,
      child: Container(
        margin: EdgeInsets.only(left: 0.5.h, right: 0.5.h),
        // height: 30.h,
        decoration: BoxDecoration(
            color: ColorConstants.secondaryColorLight,
            borderRadius: BorderRadius.circular(2.h)),
        child: Form(
          key: ref.read(signuppasswordGlobalKeyProvider),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // SizedBox(
              //   height: 2.h,
              // ),
              Padding(
                padding: EdgeInsets.only(
                  left: 2.h,
                  top: 2.h,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Password',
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
                  focusNode: passwordFocusNode,
                    keyboardType: TextInputType.visiblePassword,
                  validator: (value){
                    if(singUpController.isPasswordValid(value.toString())==false){
                      return "Password is too weak";
                    }
                    else{
                      return null;
                    }
                  },
                    controller: ref.watch(passwordProvider),
                    obscureText: _obsecure.value,
                    style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.primaryColorDark),
                    decoration: InputDecoration(
                      suffixIcon: Tooltip(
                        triggerMode: TooltipTriggerMode.tap,
                        message:"* password should be more than 8 characters long\n* at least one Uppercase ( Capital ) letter\n"
                            "* at least one lowercase character\n* at least a digit \n* at least special character",
                        child: Icon(Icons.info_outline,color: ColorConstants.primaryColorDark,),
                      ),
                        hintText: 'Type your password',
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
              // Padding(
              //   padding: EdgeInsets.only(left: 2.h),
              //   child: Align(
              //     alignment: Alignment.centerLeft,
              //     child: Text(ref.watch(passwordErrorProvider),style: GoogleFonts.ptSansCaption(
              //         color: ColorConstants.appThemeColorRed
              //     ),),
              //   ),
              // ),
              // SizedBox(
              //   height: 1.h,
              // ),
              Padding(
                padding: EdgeInsets.only(
                  left: 2.h,
                  // top: 4.h,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Confirm Password',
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
                  focusNode: cPasswordFocusNode,
                  validator: (value){
                    if(ref.read(passwordProvider.notifier).state.text.toString()!=value){
                      return "Password mismatch";
                    }
                    else{
                      return null;
                    }
                  },
                  controller: ref.watch(confirmPasswordProvider),
                    obscureText: _obsecure.value,
                    keyboardType: TextInputType.visiblePassword,
                    style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.primaryColorDark),
                    decoration: InputDecoration(
                      suffixIcon: InkWell(
                        onTap: (){

                          if (passwordFocusNode.hasFocus) {
                            passwordFocusNode.unfocus();
                            Future.delayed(Duration(milliseconds: 250)).then((value) {
                              if (_obsecure.value == true) {

                                  _obsecure.value = false;

                              } else if (_obsecure.value == false) {

                                  _obsecure.value = true;

                              }
                            });
                          }
                          else if (cPasswordFocusNode.hasFocus) {
                            cPasswordFocusNode.unfocus();
                            Future.delayed(Duration(milliseconds: 250)).then((value) {
                              if (_obsecure.value == true) {

                                  _obsecure.value = false;

                              } else if (_obsecure.value == false) {

                                  _obsecure.value = true;

                              }
                            });
                          }
                          else{
                            if (_obsecure.value == true) {

                                _obsecure.value = false;

                            } else if (_obsecure.value == false) {

                                _obsecure.value = true;

                            }
                          }
                          // if(_obsecure.value){
                          //   _obsecure.value=false;
                          // }
                          // else if(!_obsecure.value){
                          //   _obsecure.value=true;
                          // }
                        },
                        child: Container(
                          child: _obsecure.value?Icon(Icons.visibility,color: ColorConstants.primaryColorDark,):
                          Icon(Icons.visibility_off,color: ColorConstants.primaryColorDark,),
                        ),
                      ),
                        hintText: 'Confirm Your Password',
                        hintStyle: GoogleFonts.ptSansCaption(color: Colors.grey),
                        contentPadding: EdgeInsets.only(top: 1.h),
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
              // Padding(
              //   padding: EdgeInsets.only(left: 2.h),
              //   child: Align(
              //     alignment: Alignment.centerLeft,
              //     child: Text(ref.watch(confirmErrorProvider),style: GoogleFonts.ptSansCaption(
              //         color: ColorConstants.appThemeColorRed
              //     ),),
              //   ),
              // ),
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
                    'Assets/signupimg3.jpg',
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
