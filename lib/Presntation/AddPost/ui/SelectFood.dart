import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../../Domain/model/food_list_entity.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../../widgets/MessageText.dart';
import '../../widgets/shimmer/ListTileShimmer.dart';
import '../controller/AddPostController.dart';
import '../state/GetFoodState.dart';
class SelectFood extends StatefulHookConsumerWidget{
  final String rid;
  final String logId;
   SelectFood({required this.rid, required this.logId, Key? key}) : super(key: key);

  @override
  ConsumerState<SelectFood> createState() => _SelectFoodState();
}


class _SelectFoodState extends ConsumerState<SelectFood> {
  TextEditingController textEditingController=TextEditingController();
  FoodListEntity? foodListEntity;


  @override
  Widget build(BuildContext context) {
    GetFoodFamily family=GetFoodFamily(rid:widget.rid,logId: widget.logId);
    final searching=useState(false);
    final resultList=useState(<FoodListFoodlist>[]);
    return Scaffold(
      backgroundColor:ColorConstants.primaryColorDark,
      appBar: AppBar(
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
          "Select Food",
          style: GoogleFonts.ptSansCaption(
              textStyle: TextStyle(
                  color: ColorConstants.secondaryColorLight,
                  fontWeight: FontWeight.w400
              )
          ),
        ),
      ),
      body:Column(
        children: [
          Container(
            color: ColorConstants.primaryColorDark,
            child: Padding(
              padding: EdgeInsets.only(left: 2.h, right: 2.h, bottom: 2.h),
              child: TextFormField(
                  controller: textEditingController,
                  style: TextStyle(fontSize: 15.sp, color: Colors.white),
                  onChanged: (value){
                    if(value.length==0){
                      searching.value=false;
                    }
                    else if(value.length!=0){
                      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                        searching.value=true;
                        print("searching");
                        resultList.value=foodListEntity!.foodlist!.where((element) =>
                            element.foodname.toString().toLowerCase().contains(value.toString().toLowerCase())).toList();
                      });
                      print(resultList);
                    }
                  },
                  decoration: InputDecoration(
                      contentPadding:
                      EdgeInsets.only(top: 0.1.h, bottom: 0.1.h),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                      suffixIcon: searching.value==true ?InkWell(
                        onTap: (){
                          textEditingController.clear();
                          searching.value=false;
                        },
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                        ),
                      ):SizedBox(),
                      filled: true,
                      // fillColor: Color(0xFF3F3D3D),
                      fillColor: Colors.grey,
                      hintText: "Search Restaurant...",
                      hintStyle: GoogleFonts.ptSansCaption(
                          color: ColorConstants.lightGrey,
                          fontSize: 12.sp
                      ),

                      // Set border for enabled state (default)
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                        BorderSide(width: 0, color: ColorConstants.primaryColorDark,),
                        borderRadius: BorderRadius.circular(3.h),
                      ),
                      // Set border for focused state
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                        BorderSide(width: 3, color:ColorConstants.primaryColorDark,),
                        borderRadius: BorderRadius.circular(3.h),
                      ))),
            ),
          ),
          searching.value==true?Container(
            child: resultList.value.length==0?
            Expanded(
              child: Container(
                child: Center(
                  child: MessageText(text: "No Result found",),
                ),
              ),
            ):Expanded(
              child: Container(
                child:  ListView.separated(itemBuilder: (context, index) {
                  return InkWell(
                    onTap: (){
                      ref.read(foodSelectedProvider.notifier).state= resultList!.value![index];
                      Get.back();
                    },
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(1.h),
                        child: CachedNetworkImage(imageUrl:ApiConstant.BASE_URL+ resultList!.value![index].imageurl.toString(),
                          fit: BoxFit.cover,
                          width: 100,
                          height: 100,
                        ),
                      ),
                      title: Text(
                        resultList!.value![index].foodname.toString(),
                        style: GoogleFonts.ptSansCaption(
                            textStyle: TextStyle(
                                color: ColorConstants.secondaryColorLight,
                                fontWeight: FontWeight.w400
                            )
                        ),
                      ),
                      subtitle:Text(
                        resultList!.value![index].categoryname.toString(),
                        style: GoogleFonts.ptSansCaption(
                            textStyle: TextStyle(
                                color: ColorConstants.secondaryColorLight,
                                fontWeight: FontWeight.w400
                            )
                        ),
                      ) ,
                    ),
                  );
                }, separatorBuilder: (context, index) {
                  return Divider(
                    color: ColorConstants.secondaryColorLight,
                  );
                }, itemCount: resultList!.value.length),
              ),
            )
          ):
          Consumer(builder: (context, ref, child) {

            GetFoodState state=ref.watch(getFoodProvider(family));
            if(state is GetFoodResults){
              if(state.entity.response=="Success"){
                foodListEntity=state.entity;
                return            Expanded(
                  child: Container(
                    margin: EdgeInsets.only(left: 1.h,right: 1.h),
                    child:
                    ListView.separated(itemBuilder: (context, index) {
                      return InkWell(
                        onTap: (){
                          ref.read(foodSelectedProvider.notifier).state=state.entity.foodlist![index];
                          Get.back();
                        },
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(1.h),
                            child: CachedNetworkImage(imageUrl:ApiConstant.BASE_URL+state.entity.foodlist![index].imageurl.toString(),
                              fit: BoxFit.cover,
                              width: 100,
                              height: 100,
                            ),
                          ),
                          title: Text(
                            state.entity.foodlist![index].foodname.toString(),
                            style: GoogleFonts.ptSansCaption(
                                textStyle: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontWeight: FontWeight.w400
                                )
                            ),
                          ),
                          subtitle:Text(
                            state.entity.foodlist![index].categoryname.toString(),
                            style: GoogleFonts.ptSansCaption(
                                textStyle: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontWeight: FontWeight.w400
                                )
                            ),
                          ) ,
                        ),
                      );
                    }, separatorBuilder: (context, index) {
                      return Divider(
                        color: ColorConstants.secondaryColorLight,
                      );
                    }, itemCount: state.entity.foodlist!.length),
                  ),
                );
              }
              else if(state.entity.response=="Warning"|| state.entity.response=="Error"){
                return Expanded(
                  child: Container(
                    child: Center(
                      child: MessageText(text: state.entity.message.toString(),)
                  )),
                );
              }
            }
            else if( state is  GetFoodInitial || state is GetFoodLoading){
              return Expanded(child: ListTileShimmer());
            }
            return Expanded(child: ListTileShimmer());

          },),
        ],
      )
    );
  }
}
