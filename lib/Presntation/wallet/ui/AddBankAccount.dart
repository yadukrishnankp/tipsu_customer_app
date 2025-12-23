import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/wallet/controller/AddBankAccountController.dart';

import '../../../app constant/ColorConstants.dart';

class AddBankAccount extends StatefulHookConsumerWidget {
  const AddBankAccount({Key? key}) : super(key: key);

  @override
  ConsumerState<AddBankAccount> createState() => _AddBankAccountState();
}

class _AddBankAccountState extends ConsumerState<AddBankAccount> {
  bool isChecked = true;
  final TextEditingController bankController=TextEditingController();
  final TextEditingController accountController=TextEditingController();
  final TextEditingController ifcsController=TextEditingController();
  final TextEditingController branchController=TextEditingController();
  final TextEditingController nameController=TextEditingController();
  AddBankAccountController addBankAccountController=AddBankAccountController();
  final formGlobalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        title: Text(
          "Add Bank Account",
          style: TextStyle(color: ColorConstants.secondaryColorLight),
        ),
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorConstants.secondaryColorLight,
            )),

      ),
      bottomNavigationBar:  Container(
          height: 5.h,
          margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
          width: double.infinity,
          child: ElevatedButton(
            onPressed: ()async {
              if (formGlobalKey.currentState!.validate()) {
                formGlobalKey.currentState!.save();
                addBankAccountController.addBankAccount(context, ref, bankController.text.toString(),
                    accountController.text.toString(), ifcsController.text.toString(),
                    branchController.text.toString(), nameController.text.toString(), isChecked);
              }



            },
            child: Padding(
              padding: EdgeInsets.only(
                left: 3.h,
                right: 3.h,
              ),
              child: Text(
                "Add Bank Account",
                style: TextStyle(
                    color:
                    ColorConstants.primaryColorDark,
                    fontSize: 13.sp),
              ),
            ),
            style: ElevatedButton.styleFrom(
                backgroundColor:
                ColorConstants.secondaryColorLight,
                shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(3.h)),
                textStyle: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                    color:
                    ColorConstants.primaryColorDark)),
          )),
      body: SingleChildScrollView(
        child: Form(
          key: formGlobalKey,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Bank name";
                      } else {
                        return null;
                      }
                    },
                    controller: bankController,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                      // label: Text(
                      //     'Complete Address'),
                        hintText: 'Bank name *',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    validator: (value) {
                      if (value.toString().isEmpty || value!.length<=7) {
                        return "Enter Account number";
                      } else {
                        return null;
                      }
                    },
                    controller: accountController,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.number,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                      // label: Text(
                      //     'Complete Address'),
                        hintText: 'Account number *',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter IFSC code";
                      } else {
                        return null;
                      }
                    },
                    controller: ifcsController,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                      // label: Text(
                      //     'Complete Address'),
                        hintText: 'IFSC code *',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Branch";
                      } else {
                        return null;
                      }
                    },
                    controller: branchController,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                      // label: Text(
                      //     'Complete Address'),
                        hintText: 'Branch *',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Account Holder name";
                      } else {
                        return null;
                      }
                    },
                    controller: nameController,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                      // label: Text(
                      //     'Complete Address'),
                        hintText: 'Account Holder name*',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(right: 3.h,top: 2.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("Primary Account",
                      style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight
                      ),),
                      Checkbox(
                        value: isChecked,
                        activeColor: Colors.grey,
                        checkColor: ColorConstants.secondaryColorLight,
                        onChanged: (bool? value) {
                          setState(() {
                            isChecked = value ?? false;
                          });
                        },
                      ),
                    ],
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
