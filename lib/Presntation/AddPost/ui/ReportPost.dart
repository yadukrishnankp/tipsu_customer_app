import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';

import '../../../Data/Remote/Repository/post_inter_repo.dart';
import '../../../Domain/model/report_reason_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../../app constant/ColorConstants.dart';
import '../../Dialog/custom_toast.dart';
import '../controller/ReportPostController.dart';

class ReportPost extends StatefulHookConsumerWidget {
  final String  postId;
  const ReportPost({Key? key, required this.postId}) : super(key: key);

  @override
  ConsumerState<ReportPost> createState() => _ReportPostState();
}

class _ReportPostState extends ConsumerState<ReportPost> {
  PostInterRepository postInterRepository=PostInterRepository();
  FocusNode? _focusNode;
  List<ReportReasonReasonlist>? reasonlist=[];
  String selectedValue="";
  String selectedId="";
  bool loading=true;
  TextEditingController descriptionController=TextEditingController();

  reportPost()async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await postInterRepository.reportPost(ref, widget.postId.toString(), selectedId, descriptionController.text.toString());
      Get.back();
      if(entity!=null){
        if(entity.response=="Success"){
          Get.back();
          CustomToast().messageToast("Post Reported Successfully");
        }
        else {
          CustomToast().messageToast(entity.message.toString());
        }
      }
    }
    catch(e){

    }
  }
  getReason(WidgetRef ref,BuildContext context)async{
    try{
      ReportReasonEntity? entity=await postInterRepository.getReportReason(ref);
      setState(() {
        loading=false;
      });
      if(entity!=null && entity.response=="Success"){
        if(entity.reasonlist!.length!=0){
          setState(() {
            reasonlist=entity.reasonlist;
            selectedValue=reasonlist![0].complaint.toString();
            selectedId=reasonlist![0].id.toString();
          });
        }
      }
      else if(entity !=null){
        CustomToast().messageToast(entity.message.toString());
      }
    }
    catch(e){

    }
  }


  @override
  void initState() {
    // TODO: implement initState
    _focusNode = FocusNode();
    setState(() {

      getReason(ref, context);
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
          child:                   Padding(
            padding: EdgeInsets.only(left: 3.h,right: 3.h,bottom: 2.h),
            child: Container(
                height: 5.h,
                child: ElevatedButton(
                  onPressed: () {
                    reportPost();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 3.h,
                      right: 3.h,
                    ),
                    child: Text(
                      "Report",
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
            Get.back();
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
          "Report Post",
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
        child: loading==true?
        Center(child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),):
        Column(
          children: [
            Column(
              children:reasonlist!.map((e) {
                return             Theme(
                  data: Theme.of(context).copyWith(
                      unselectedWidgetColor:
                      ColorConstants.darkGery),
                  child: RadioListTile(
                    activeColor:
                    ColorConstants.secondaryColorLight,
                    title: Text(e.complaint.toString(),
                        style: GoogleFonts.ptSansCaption(
                            textStyle: TextStyle(
                                color: ColorConstants
                                    .secondaryColorLight)
                        )),
                    value: e.complaint.toString(),
                    onChanged: (value) {
                      setState(() {
                        selectedValue=value.toString();
                        selectedId=e.id.toString();
                      });
                    },
                    groupValue:selectedValue,
                  ),
                )
                ;
              }).toList(),
            ),
            Padding(
              padding: EdgeInsets.only(
                  left: 2.5.h, right: 2.5.h, top: 3.5.h),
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
    );
  }
}
