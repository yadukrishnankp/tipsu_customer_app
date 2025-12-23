import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/CartRepository.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';

import '../../../Domain/model/get_order_list_entity.dart';
import '../../../app constant/ColorConstants.dart';
import '../../Dialog/CustomDialog.dart';
import '../../Dialog/custom_toast.dart';
import '../state/GetOrderListState.dart';

class AddReview extends StatefulHookConsumerWidget {
  final GetOrderListOrderlist entity;
  const AddReview({Key? key, required this.entity}) : super(key: key);

  @override
  ConsumerState<AddReview> createState() => _AddReviewState();
}

class _AddReviewState extends ConsumerState<AddReview> {
  CartRepository cartRepository=CartRepository();
  TextEditingController descriptionController=TextEditingController();
  int ratePoint=1;
  bool recommend=false;

  addReview()async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await cartRepository.AddReview(ref,
          widget.entity.id.toString(),
          widget.entity.rid.toString(),
          widget.entity.rloginid.toString(),
          widget.entity.referenceid.toString(),
          ratePoint.toString(), recommend.toString(),
      descriptionController.text.toString());
      Get.back();
      if(entity!=null){
        if(entity.response=="Success"){
          ref.read(getOrderListProvider.notifier).getOrderList();
          CustomToast().messageToast("Rating added successfully");
          Get.back();
        }
        else{
          CustomToast().messageToast(entity.message.toString());
        }
      }
    }
    catch(e){

    }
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
                  onPressed: ()async {
                    addReview();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 3.h,
                      right: 3.h,
                    ),
                    child: Text(
                      "Submit",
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
          "Rating",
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
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(left: 3.h,bottom: 2.h,right: 3.h,top: 3.h),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Rate your experience with the order",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 17, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            SizedBox(height: 2.h,),
            RatingBar.builder(
              initialRating: 1,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              unratedColor: ColorConstants.darkGery,
              itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, _) => Icon(
                Icons.star,
                color: ColorConstants.secondaryColorLight,
                size: 0.5.h,
              ),
              onRatingUpdate: (rating) {
                print(rating);
                ratePoint=rating.toInt();
              },
            ),
            SizedBox(height: 2.h,),
            Container(
              margin: EdgeInsets.only(left: 3.h,bottom: 2.h,right: 3.h,top: 3.h),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Would you like to recommend the restaurant to others",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 17, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 2.h,right: 2.h),
              child: Theme(
                data: Theme.of(context).copyWith(
                    unselectedWidgetColor:
                    ColorConstants.secondaryColorLight),
                child: CheckboxListTile(
                  checkColor: ColorConstants.secondaryColorLight,
                  activeColor: ColorConstants.primaryColorDark,
                  title: Text("Recommend",style: GoogleFonts.ptSansCaption(
                    color: ColorConstants.secondaryColorLight
                  ),),
                  value: recommend, onChanged: (value) {
                    setState(() {
                      recommend=value!;
                    });
                },),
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
                  decoration: InputDecoration(
                    // label: Text('Description'),
                      hintText: 'Review',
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
