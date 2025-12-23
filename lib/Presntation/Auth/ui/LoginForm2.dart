import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm2Controller.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginUserNameController.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/utils/InputValidation.dart';

import '../../../app constant/ColorConstants.dart';
import '../state/AuthRegState.dart';
import 'Loginform3.dart';
import 'package:intl/intl.dart';


class LoginForm2 extends ConsumerWidget with InputValidation {
  LoginForm2({Key? key}) : super(key: key);
  LoginForm2Controller _controller = LoginForm2Controller();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(Icons.arrow_back_ios, color: ColorConstants.secondaryColorLight,)),
      ),
      backgroundColor: ColorConstants.primaryColorDark,
      body: SingleChildScrollView(
        // physics: NeverScrollableScrollPhysics(),
        child: Form(
          key: _controller.formGlobalKey,
          child: Column(children: [
            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 5.h, bottom: 2.h),
                child: Container(
                  width: double.infinity,
                  height: 26.5.h,
                  child: Image.asset('Assets/8173255-removebg-preview 1.jpg'),
                ),
              ),
            ),
            Center(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 5.h, right: 5.h),
                    child: Text(
                      'Lorem ipsum dolor sit amet,consectetur adipiscing elit,sed do eiusmod ',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 20.sp,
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

            Container(
              margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
              width: double.infinity,

              decoration: ShapeDecoration(
                color: ColorConstants.darkGery,
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1.0, style: BorderStyle.solid,color: ColorConstants.secondaryColorLight),
                  borderRadius: BorderRadius.all(Radius.circular(3.h)),
                ),
              ),
              child: DropdownButton(
                dropdownColor: ColorConstants.darkGery,
                value: ref.watch(genderProvider) == ''
                    ? null
                    : ref.watch(genderProvider),
                borderRadius: BorderRadius.circular(3.h),
                icon: Icon(Icons.arrow_drop_down),
                iconSize: 29,
                underline: SizedBox(),
                isExpanded: true,
                hint: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Text('Select Gender',style: TextStyle(
                    color: ColorConstants.secondaryColorLight
                  ),),
                ),
                onChanged: (value) {
                  _controller.SetGender(value.toString(), ref);
                },
                items: _controller.genderList.map((valueItem) {
                  return DropdownMenuItem(
                      value: valueItem,
                      child: Container(
                        child: Padding(
                          padding:  EdgeInsets.only(left: 1.h),
                          child: Text(valueItem,style: TextStyle(
                            color: ColorConstants.secondaryColorLight
                          ),),
                        ),
                      ));
                }).toList(),
              ),
            ),
            // CustomTextFormFiled(controller: _usernameController, hint: 'username', textInputAction: TextInputAction.done),
            // Container(
            //   decoration: BoxDecoration(
            //     boxShadow: [
            //       BoxShadow(
            //         color: Colors.grey.withOpacity(0.3),
            //         spreadRadius: 1,
            //         blurRadius: 5,
            //         offset: Offset(0, 2),
            //       ),
            //     ],
            //   ),
            //   margin: EdgeInsets.fromLTRB(5.h, 2.h, 5.h, 1.h),
            //   child: TextFormField(
            //     // controller: _usernameController,
            //     textInputAction: TextInputAction.next,
            //     validator: (value) {
            //       if (value!.isEmpty) {
            //         return "Choose Gender";
            //       }
            //     },
            //     decoration: InputDecoration(
            //         label: Text('Gender'),
            //         hintText: 'Gender',
            //         labelStyle: TextStyle(
            //           color: Colors.black26,
            //         ),
            //         contentPadding:
            //             EdgeInsets.symmetric(vertical: 0.h, horizontal: 1.8.h),
            //         focusedBorder: OutlineInputBorder(
            //           borderRadius: BorderRadius.circular(8.0),
            //           borderSide: BorderSide(
            //               color: ColorConstants.appThemeColorRed, width: .2.h),
            //         ),
            //         enabledBorder: OutlineInputBorder(
            //           borderRadius: BorderRadius.circular(8.0),
            //           borderSide: BorderSide(
            //             color: ColorConstants.appThemeColorRed,
            //             width: 0.9,
            //           ),
            //         ),
            //         // border: OutlineInputBorder(
            //         //     borderRadius: BorderRadius.circular(10),
            //         //     borderSide:
            //         //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
            //         filled: true,
            //         fillColor: Colors.white),
            //   ),
            // ),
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
                controller: ref.watch(DOBProvider),
                onTap: () async {
                  _controller.DatePick(context, ref);
                },
                style: TextStyle(color: ColorConstants.secondaryColorLight),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.none,
                enabled: true,
                readOnly: true,
                validator: (value) {
                  if (isDateValid(value.toString())) {
                    return null;
                  }
                  else{
                    return "Select Date";
                  }
                },
                decoration: InputDecoration(
                    // label: Text('DOB'),
                    hintText: 'DOB',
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
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3.h),
                      borderSide: BorderSide(
                        color: ColorConstants.appThemeColorRed,
                        width: 0.16.h,
                      ),
                    ),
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
                        if(ref.read(genderProvider.notifier).state==""){
                          CustomSnackBar().messageSnackBar(context, 'Select Your gender');
                        }
                        else{
                          if (_controller.formGlobalKey.currentState!.validate()) {
                            _controller.formGlobalKey.currentState!.save();
                            Get.to(Loginform3());
                          }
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
