import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../controller/EditRestaurantProfileController.dart';
class EditRestaurantProfile extends HookConsumerWidget {
   EditRestaurantProfile({Key? key}) : super(key: key);
   final formGlobalKey = GlobalKey < FormState > ();

   EditRestaurantProfileController _controller=EditRestaurantProfileController();

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {

        _controller.getProfile(ref, context);
      });
    }, []);
    return      Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        appBar: AppBar(
          backgroundColor: ColorConstants.primaryColorDark,
          elevation: 0,
          leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: ColorConstants.secondaryColorLight,
            ),
          ),
          centerTitle: true,
          title: Text(
            'Edit Profile',
            style: GoogleFonts.ptSansCaption(
                textStyle:
                TextStyle(color: ColorConstants.secondaryColorLight)),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(left: 2.h, right: 2.h),
            width: double.infinity,
            child: Form(
              key: formGlobalKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 2.h,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Consumer(
                      builder: (context, ref, child) {
                        String url = ref.watch(profileUrlRestaurantProvider);
                        if (url == "") {
                          return Container();
                        } else if (url != "") {
                          return Container(
                              height: 13.5.h,
                              width: 13.5.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                // color: Colors.grey,
                              ),
                              child: CircleAvatar(
                                radius: 3.h,
                                backgroundColor: Colors.transparent,
                                child: ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl:
                                    ApiConstant.BASE_URL + url.toString(),
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                    errorWidget: (context, url, error) {
                                      return CircleAvatar(
                                        radius: 5.h,
                                        backgroundColor: Colors.grey,
                                        child: Icon(
                                          Icons.person,
                                          size: 11.h,
                                          color: Colors.black,
                                        ),
                                      );
                                    },
                                    placeholder: (context, url) {
                                      return CircleAvatar(
                                        radius: 6.2.h,
                                        backgroundColor: Colors.grey,
                                        child: Icon(
                                          CupertinoIcons.profile_circled,
                                          size: 12.h,
                                          color: Colors.black,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ));
                        }
                        return Container();
                      },
                    ),
                  ),

                  SizedBox(
                    height: 3.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 3.h,bottom: 1.h),
                    child: Text('Name',style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 11.sp
                    ),),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 2.h, right: 2.h),
                    child: TextFormField(
                      validator: (value){
                        if(value.toString().isEmpty){
                          return "Enter name";
                        }
                        else{
                          return null;
                        }
                      },
                      controller: _controller.nameController,
                      style: GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(color: ColorConstants.secondaryColorLight)
                      ),
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        // label: Text('Username'),
                        hintText: 'Name',
                        hintStyle:
                        TextStyle(color: ColorConstants.secondaryColorLight),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        // labelStyle: TextStyle(
                        //   color: Colors.black26,
                        // ),
                        errorStyle: TextStyle(
                          color: ColorConstants.appThemeColorRed
                        ),

                        contentPadding: EdgeInsets.symmetric(
                            vertical: 0.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.15.h,
                          ),
                        ),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark,

                        // BoxShadow(
                        //   offset: Offset(2, 2),
                        //   blurRadius: 12,
                        //   color: Color.fromRGBO(0, 0, 0, 0.13),
                        // )
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 3.h,bottom: 1.h),
                    child: Text('Username',style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 11.sp
                    ),),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 2.h, right: 2.h),
                    child: TextFormField(
                      validator: (value){
                        if(value.toString().isEmpty){
                          return "Enter name";
                        }
                        else{
                          return null;
                        }
                      },
                      controller: _controller.usernameController,
                      style: GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(color: ColorConstants.secondaryColorLight)
                      ),
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        // label: Text('Username'),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed
                        ),
                        hintText: 'Username',
                        hintStyle:
                        TextStyle(color: ColorConstants.secondaryColorLight),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        // labelStyle: TextStyle(
                        //   color: Colors.black26,
                        // ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 0.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.15.h,
                          ),
                        ),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark,

                        // BoxShadow(
                        //   offset: Offset(2, 2),
                        //   blurRadius: 12,
                        //   color: Color.fromRGBO(0, 0, 0, 0.13),
                        // )
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 3.h,bottom: 1.h),
                    child: Text('User Bio',style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 11.sp
                    ),),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 2.h, right: 2.h),
                    child: TextFormField(
                      controller: _controller.bioController,
                      style: GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(color: ColorConstants.secondaryColorLight)
                      ),
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        // label: Text('Username'),

                        hintText: 'Bio',
                        hintStyle:
                        TextStyle(color: ColorConstants.secondaryColorLight),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        // labelStyle: TextStyle(
                        //   color: Colors.black26,
                        // ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 0.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.15.h,
                          ),
                        ),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark,

                        // BoxShadow(
                        //   offset: Offset(2, 2),
                        //   blurRadius: 12,
                        //   color: Color.fromRGBO(0, 0, 0, 0.13),
                        // )
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 3.h,bottom: 1.h),
                    child: Text('Website',style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 11.sp
                    ),),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 2.h, right: 2.h),
                    child: TextFormField(
                      controller: _controller.websiteController,
                      style: GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(color: ColorConstants.secondaryColorLight)
                      ),
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        // label: Text('Username'),
                        hintText: 'Email',
                        hintStyle:
                            TextStyle(color: ColorConstants.secondaryColorLight),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        // labelStyle: TextStyle(
                        //   color: Colors.black26,
                        // ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 0.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.15.h,
                          ),
                        ),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark,

                        // BoxShadow(
                        //   offset: Offset(2, 2),
                        //   blurRadius: 12,
                        //   color: Color.fromRGBO(0, 0, 0, 0.13),
                        // )
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 3.h,bottom: 1.h),
                    child: Text('Phone',style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 11.sp
                    ),),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 2.h, right: 2.h),
                    child: TextFormField(
                      controller: _controller.phoneController,
                      style: GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(color: ColorConstants.secondaryColorLight)
                      ),
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        // label: Text('Username'),
                        hintText: 'Phone',
                        hintStyle:
                        TextStyle(color: ColorConstants.secondaryColorLight),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        // labelStyle: TextStyle(
                        //   color: Colors.black26,
                        // ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 0.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.15.h,
                          ),
                        ),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark,

                        // BoxShadow(
                        //   offset: Offset(2, 2),
                        //   blurRadius: 12,
                        //   color: Color.fromRGBO(0, 0, 0, 0.13),
                        // )
                      ),
                    ),
                  ),
                  // SizedBox(
                  //   height: 3.h,
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.only(left: 3.h,bottom: 1.h),
                  //   child: Text('Date Of Birth',style: GoogleFonts.ptSansCaption(
                  //       color: ColorConstants.secondaryColorLight,
                  //       fontSize: 11.sp
                  //   ),),
                  // ),
                  // Container(
                  //   margin: EdgeInsets.only(left: 2.h, right: 2.h),
                  //   child: TextFormField(
                  //     onTap: () async {
                  //       _controller.DatePick(context, ref);
                  //     },
                  //     controller: _controller.dobController,
                  //     style: GoogleFonts.ptSansCaption(
                  //         textStyle: TextStyle(color: ColorConstants.secondaryColorLight)
                  //     ),
                  //     textInputAction: TextInputAction.next,
                  //     keyboardType: TextInputType.none,
                  //     enabled: true,
                  //     readOnly: true,
                  //     onChanged: (value) {},
                  //     decoration: InputDecoration(
                  //       // label: Text('Username'),
                  //       hintText: 'Date of birth',
                  //       hintStyle:
                  //       TextStyle(color: ColorConstants.secondaryColorLight),
                  //       focusedErrorBorder: OutlineInputBorder(
                  //         borderRadius: BorderRadius.circular(3.h),
                  //         borderSide: BorderSide(
                  //             color: ColorConstants.secondaryColorLight,
                  //             width: 0.2.h),
                  //       ),
                  //       errorBorder: OutlineInputBorder(
                  //         borderRadius: BorderRadius.circular(3.h),
                  //         borderSide: BorderSide(
                  //             color: ColorConstants.appThemeColorRed,
                  //             width: 0.2.h),
                  //       ),
                  //       // labelStyle: TextStyle(
                  //       //   color: Colors.black26,
                  //       // ),
                  //       contentPadding: EdgeInsets.symmetric(
                  //           vertical: 0.h, horizontal: 1.8.h),
                  //       focusedBorder: OutlineInputBorder(
                  //         borderRadius: BorderRadius.circular(3.h),
                  //         borderSide: BorderSide(
                  //             color: ColorConstants.secondaryColorLight,
                  //             width: 0.2.h),
                  //       ),
                  //       enabledBorder: OutlineInputBorder(
                  //         borderRadius: BorderRadius.circular(3.h),
                  //         borderSide: BorderSide(
                  //           color: ColorConstants.primaryColorDark,
                  //           width: 0.15.h,
                  //         ),
                  //       ),
                  //       filled: true,
                  //       fillColor: ColorConstants.darkGery,
                  //
                  //       // BoxShadow(
                  //       //   offset: Offset(2, 2),
                  //       //   blurRadius: 12,
                  //       //   color: Color.fromRGBO(0, 0, 0, 0.13),
                  //       // )
                  //     ),
                  //   ),
                  // ),
                  // SizedBox(
                  //   height: 3.h,
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.only(left: 3.h,bottom: 1.h),
                  //   child: Text('Gender',style: GoogleFonts.ptSansCaption(
                  //       color: ColorConstants.secondaryColorLight,
                  //       fontSize: 11.sp
                  //   ),),
                  // ),
                  // Container(
                  //   margin: EdgeInsets.only(left: 2.h, right: 2.h),
                  //   width: double.infinity,
                  //   decoration: ShapeDecoration(
                  //     color: ColorConstants.darkGery,
                  //     shape: RoundedRectangleBorder(
                  //       side: BorderSide(
                  //           width: 1.0,
                  //           style: BorderStyle.solid,
                  //           color: ColorConstants.secondaryColorLight),
                  //       borderRadius: BorderRadius.all(Radius.circular(3.h)),
                  //     ),
                  //   ),
                  //   child: DropdownButton(
                  //     dropdownColor: ColorConstants.darkGery,
                  //     // value: "Male",
                  //     value: ref.watch(genderSelectedProvider) == ''
                  //         ? null
                  //         : ref.watch(genderSelectedProvider),
                  //     borderRadius: BorderRadius.circular(3.h),
                  //     icon: Icon(Icons.arrow_drop_down),
                  //     iconSize: 29,
                  //     underline: SizedBox(),
                  //     isExpanded: true,
                  //     hint: Padding(
                  //       padding: const EdgeInsets.only(left: 10),
                  //       child: Text(
                  //         'Select Gender',
                  //         style: TextStyle(
                  //             color: ColorConstants.secondaryColorLight),
                  //       ),
                  //     ),
                  //     onChanged: (value) {
                  //       ref.read(genderSelectedProvider.notifier).state=value.toString();
                  //     },
                  //     items: ["Male", "Female"].map((valueItem) {
                  //       return DropdownMenuItem(
                  //           value: valueItem,
                  //           child: Container(
                  //             child: Padding(
                  //               padding: EdgeInsets.only(left: 1.h),
                  //               child: Text(
                  //                 valueItem,
                  //                 style: GoogleFonts.ptSansCaption(
                  //                     textStyle: TextStyle(color: ColorConstants.secondaryColorLight)
                  //                 ),
                  //               ),
                  //             ),
                  //           ));
                  //     }).toList(),
                  //   ),
                  // ),
                  SizedBox(
                    height: 3.h,
                  ),
                  Center(
                    child: Container(
                        height: 5.h,
                        margin: EdgeInsets.only(left: 2.h, right: 2.h),
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if(formGlobalKey.currentState!.validate()){
                              formGlobalKey.currentState!.save();
                              _controller.editProfile(ref, context);

                            }
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 3.h,
                              right: 3.h,
                            ),
                            child: Text(
                              "Save",
                              style: TextStyle(
                                  color: ColorConstants.primaryColorDark,
                                  fontSize: 13.sp),
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstants.secondaryColorLight,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(3.h)),
                              textStyle: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                  color: ColorConstants.primaryColorDark)),
                        )),
                  ),
                  SizedBox(
                    height: 3.h,
                  )
                ],
              ),
            ),
          ),
        ));

  }
}
