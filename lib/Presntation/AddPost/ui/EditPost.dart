
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../../Domain/model/self_post_entity.dart';
import '../../../app constant/ColorConstants.dart';
import '../controller/EditPostController.dart';

class EditPost extends StatefulHookConsumerWidget {
  final SelfPostPostlist entity;
  const EditPost({required this.entity, Key? key}) : super(key: key);

  @override
  ConsumerState<EditPost> createState() => _EditPostState();
}

class _EditPostState extends ConsumerState<EditPost> {
  FocusNode? _focusNode;
  bool result=false;
  EditPostController editPostController=EditPostController();
  TextEditingController titleController=TextEditingController();
  TextEditingController descriptionController=TextEditingController();
  final formGlobalKey = GlobalKey <FormState>();

  @override
  void initState() {
    // TODO: implement initState
    _focusNode = FocusNode();
    titleController.text=widget.entity.title.toString();
    descriptionController.text=widget.entity.description.toString();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: ()async {
        Get.back(result:result );
        return true;
      },
      child: Scaffold(
        bottomNavigationBar: Container(
          child:                   Padding(
            padding: EdgeInsets.only(left: 3.h,right: 3.h,bottom: 2.h),
            child: Container(
                height: 5.h,
                child: ElevatedButton(
                  onPressed: ()async {
                    if (formGlobalKey.currentState!.validate()){
                      formGlobalKey.currentState!.save();
                      result=(await editPostController.editPost(widget.entity.id.toString(),
                          titleController.text.toString(),
                          descriptionController.text.toString(), ref, context))!;
                      if(result==true){
                        Get.back(result: result );
                      }
                    }

                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 3.h,
                      right: 3.h,
                    ),
                    child: Text(
                      "Edit",
                      style: GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(
                              color: ColorConstants.primaryColorDark,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: ColorConstants
                          .secondaryColorLight,
                      shape: RoundedRectangleBorder(
                          side: BorderSide(
                              color: ColorConstants
                                  .secondaryColorLight),
                          borderRadius: BorderRadius.circular(3.h)),
                      textStyle: GoogleFonts.ptSansCaption(
                          textStyle: TextStyle(
                              color: ColorConstants.primaryColorDark,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold))),
                )),
          )
        ),
        appBar:   AppBar(
        centerTitle: true,
        elevation: 0,
        leading: InkWell(
          onTap: (){
            Get.back(result: result);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: ColorConstants.secondaryColorLight,
          ),
        ),
        // iconTheme: IconThemeData(
        //   color: Colors.black, //change your color here
        // ),
        backgroundColor: ColorConstants.primaryColorDark,
        title: Text(
          "Edit Post",
          style: GoogleFonts.ptSansCaption(
              textStyle: TextStyle(
                  color: ColorConstants.secondaryColorLight,
                  fontWeight: FontWeight.w400
              )
          ),
        ),
      ),
        backgroundColor: ColorConstants.primaryColorDark,
        body: Container(
          child: Form(
            key: formGlobalKey,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: 2.5.h, right: 2.5.h, top: 2.h),
                  child: TextFormField(
                    controller: titleController,
                    validator: (value) {
                      if (value
                          .toString()
                          .isEmpty) {
                        return "Enter post title";
                      }
                      else {
                        return null;
                      }
                    },
                    textAlignVertical: TextAlignVertical.top,
                    style: TextStyle(
                        color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark,
                        // label: Text('Bio'),
                        hintText: 'Title',
                        hintStyle: GoogleFonts.ptSansCaption(
                            textStyle: TextStyle(
                              color: Colors.grey,
                            )),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: GoogleFonts.ptSansCaption(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        )),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                      left: 2.5.h, right: 2.5.h, top: 2.5.h),
                  child: TextFormField(
                      controller: descriptionController,
                      style: TextStyle(
                          color: ColorConstants.secondaryColorLight),
                      textInputAction: TextInputAction.newline,
                      keyboardType: TextInputType.multiline,
                      maxLength: 100,
                      maxLines: null,
                      onTapOutside: (onTapOutside) {
                        _focusNode!.unfocus();
                      },
                      onEditingComplete: () {
                        _focusNode!.unfocus();
                      },

                      decoration: InputDecoration(
                        // label: Text('Description'),
                          hintText: 'Description',
                          hintStyle: GoogleFonts.ptSansCaption(
                              textStyle: TextStyle(
                                color: Colors.grey,
                              )),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 2.h, horizontal: 1.8.h),
                          focusedBorder: OutlineInputBorder(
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
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
