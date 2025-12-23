import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Auth/controller/LoginForm4Controller.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';

import '../../../app constant/ColorConstants.dart';
import 'LoginForm5.dart';

class LoginForm4 extends ConsumerWidget {
  LoginForm4({Key? key}) : super(key: key);
  LoginForm4Controller _controller = LoginForm4Controller();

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
        child: Column(children: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(top: 5.h, bottom: 0.h),
              child: Container(
                width: double.infinity,
                height: 36.h,
                child: Image.asset('Assets/2450-removebg.jpg'),
              ),
            ),
          ),
          Consumer(
            builder: (context, ref, child) {
              ProfileImageState state = ref.watch(profileImageProvider);
              if (state is ProfileImageNull) {
                return Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage('Assets/defaultavatar.png'),
                      backgroundColor: Colors.grey,
                      radius: 8.h,
                    ),
                    Positioned(
                        child: FloatingActionButton(
                          onPressed: () {
                            ref.read(profileImageProvider.notifier).imagePickFromGallery(context, ref);
                          },
                          backgroundColor: ColorConstants.darkGery,
                          mini:true,
                          child: Icon(
                            Icons.add_a_photo,
                            color: ColorConstants.secondaryColorLight,
                            size: 3.h,
                            weight: 1.h,
                          ),
                        ))
                  ],
                );
              }
              else if (state is ProfileImageNotNull) {
                return Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      backgroundImage: FileImage(File(state.file.path)),
                      backgroundColor: Colors.grey,
                      radius: 8.h,
                    ),
                    Positioned(
                        child: FloatingActionButton(
                          onPressed: () {
                            ref.read(profileImageProvider.notifier).imagePickFromGallery(context, ref);
                          },
                          backgroundColor: ColorConstants.darkGery,
                          mini:true,
                          child: Icon(
                            Icons.add_a_photo,
                            color: ColorConstants.secondaryColorLight,
                            size: 3.h,
                            weight: 1.h,
                          ),
                        ))
                  ],
                );
              }
              return Container();
            },
          ),

          // SizedBox(
          //   height: 5.h,
          // ),
          // CustomTextFormFiled(controller: _usernameController, hint: 'username', textInputAction: TextInputAction.done),
          Container(
            alignment: Alignment.topLeft,
            margin: EdgeInsets.fromLTRB(5.h, 2.h, 5.h, 1.h),
            child: TextFormField(
              controller: ref.watch(bioProvider),
              textInputAction: TextInputAction.newline,
              keyboardType: TextInputType.multiline,
              maxLength: 100,
              maxLines: null,
              style: TextStyle(
                color: ColorConstants.secondaryColorLight
              ),
              validator: (value) {
                if (value!.isEmpty) {
                  return "Choose Gender";
                }
              },
              decoration: InputDecoration(
                  // label: Text('Bio'),
                  hintText: 'Bio',
                  hintStyle: TextStyle(
                    color: ColorConstants.secondaryColorLight
                  ),
                  labelStyle: TextStyle(
                    color: Colors.black26,
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 2.h, horizontal: 1.8.h),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3.h),
                    borderSide: BorderSide(
                        color: ColorConstants.secondaryColorLight, width: .2.h),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3.h),
                    borderSide: BorderSide(
                      color: ColorConstants.primaryColorDark,
                      width: 0.9,
                    ),
                  ),
                  // border: OutlineInputBorder(
                  //     borderRadius: BorderRadius.circular(10),
                  //     borderSide:
                  //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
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
                      if(ref.read(profileImageProvider.notifier).media==null){
                        CustomSnackBar().messageSnackBar(context, 'Select Profile Image');
                      }
                      else{
                        Get.to(LoginForm5());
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
      // child: formKey,
    );
  }

  profileImg(WidgetRef ref, File file) {
    // if(file==null){
    //   return AssetImage('Assets/defaultavatar.png');
    // }
    // else
    if (file != null) {
      return FileImage(File(file.path));
    } else {
      return AssetImage('Assets/defaultavatar.png');
    }
  }
}
