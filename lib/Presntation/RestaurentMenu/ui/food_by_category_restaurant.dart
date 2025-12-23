import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Helper/MathHelper.dart';

import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../../Cart/ui/cart_bottom_sheet.dart';
import '../../widgets/MessageText.dart';
import '../controller/food_by_category_restaurant_controller.dart';
import 'ProductSingleView.dart';
class FooByCategoryRestaurant extends StatefulHookConsumerWidget {
  final String cId;
  final String rId;
  final String rLoginId;
  final String name;
  const FooByCategoryRestaurant({required this.name, required this.cId, required this.rId, required this.rLoginId, Key? key}) : super(key: key);

  @override
  ConsumerState<FooByCategoryRestaurant> createState() => _FooByCategoryRestaurantState();
}

class _FooByCategoryRestaurantState extends ConsumerState<FooByCategoryRestaurant> {
  FoodByCategoryRestaurantController controller=FoodByCategoryRestaurantController();
  @override
  void initState() {
    // TODO: implement initState
    controller.getFood(ref, widget.cId,widget.rId,widget.rLoginId);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
            widget.name.toString(),
            style: GoogleFonts.ptSansCaption(
                textStyle: TextStyle(
                    color: ColorConstants.secondaryColorLight,
                    fontWeight: FontWeight.w400
                )
            ),
          ),
        ),
        body:ValueListenableBuilder(
          valueListenable: controller.loading,
          builder: (context, value, child) {
            if(value==true){
              return Container(
                child: Center(child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),),
              );
            }
            else if(value==false){
              return ValueListenableBuilder(valueListenable: controller.foodEntity, builder: (context, value, child) {
                if(value!=null){
                  if(value.response=="Success"){
                    return                       GridView.builder(
                      itemCount: value.foodlist!.length,
                      shrinkWrap: true,
                      // physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.9,
                          crossAxisSpacing: 2.0,
                          mainAxisSpacing: 2.0),
                      itemBuilder: (context, index) {
                        bool veg=true;
                        if(value.foodlist![index].type=="Non veg"){
                          veg=false;
                        }
                        else{
                          veg=true;
                        }
                        return InkWell(
                          onTap: () {
                            Get.to(ProductSingleView(
                              foodId: value.foodlist![index].id.toString(),
                              rlogId: value.foodlist![index].rloginId.toString(),
                              rid: value.foodlist![index].rid.toString(),
                              name:value.foodlist![index].foodname.toString() ,
                            ),preventDuplicates: false);
                          },
                          child: Container(
                            margin: EdgeInsets.only(
                                left: 1.h, right: 1.h, bottom: 1.h),
                            // height: 35.h,
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(1.h),
                                              topRight: Radius.circular(1.h)),
                                          child: CachedNetworkImage(
                                            errorWidget: (context, url, error) {
                                              return Container(
                                                color: ColorConstants.darkGery,
                                              );
                                            },
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) => Container(
                                            color: ColorConstants.darkGery,
                                          ) ,
                                            imageUrl: ApiConstant.BASE_URL+value.foodlist![index].imageurl.toString(),
                                          ),
                                        ),
                                        Positioned(
                                          left: 0.5.h,
                                          top: 0.5.h,
                                          child: Container(
                                              decoration: BoxDecoration(
                                                  color: ColorConstants
                                                      .primaryColorDark,
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      0.5.h)),
                                              child: Padding(
                                                padding: EdgeInsets.only(
                                                    left: 0.2.h,
                                                    right: 0.2.h),
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      MathHelper().getPercentageAmount(double.parse(value.foodlist![index].price.toString()), ref)+" Rs",
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: GoogleFonts.ptSansCaption(
                                                          textStyle: TextStyle(
                                                              color: ColorConstants.secondaryColorLight)),
                                                    ),
                                                   value.foodlist![index].cutprice!=null? Text("${value.foodlist![index].cutprice??""} ${value.foodlist![index].cutprice==null?"":"Rs"}"
                                                      ,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: GoogleFonts.ptSansCaption(
                                                          textStyle: TextStyle(
                                                            fontSize: 11,
                                                            decoration: TextDecoration.lineThrough,
                                                              decorationColor: Colors.red,
                                                              decorationThickness: 2,
                                                              color: Colors.grey)),
                                                    ):SizedBox()
                                                  ],
                                                ),
                                              )),
                                        ),
                                        Positioned(
                                            right: 0.0.h,
                                            top: 0.5.h,
                                            child:
                                        Container(
                                            margin: EdgeInsets.only(left: 1.h,right: 1.h),
                                            height: 3.h,
                                            width: 3.h,
                                            child:veg==true? Image.asset('Assets/veg.png',):Image.asset('Assets/nonveg.png',)))
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(1.h),
                                          bottomRight: Radius.circular(1.h)),
                                      color: ColorConstants.darkGery,
                                    ),
                                    child: Container(
                                      width: double.infinity,
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            height: 0.2.h,
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left: 1.h,
                                                bottom: 0.5.h
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(value.foodlist![index].foodname.toString(),
                                                overflow:
                                                TextOverflow.ellipsis,
                                                style: GoogleFonts.ptSansCaption(
                                                    color: ColorConstants
                                                        .secondaryColorLight,
                                                    fontSize: 12.sp),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: 1.h,
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(value.foodlist![index].profilename.toString(),
                                                overflow:
                                                TextOverflow.ellipsis,
                                                style: GoogleFonts.ptSansCaption(
                                                    color: Colors.grey,
                                                    fontSize: 10.sp),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 0.5.h,
                                          ),
                                          // Padding(
                                          //   padding: EdgeInsets.only(left: 1.h,),
                                          //   child: Align(
                                          //     alignment: Alignment.centerLeft,
                                          //     child: Text('Biriyani',
                                          //       overflow: TextOverflow.ellipsis,
                                          //       style: GoogleFonts.ptSansCaption(
                                          //           color: ColorConstants.secondaryColorLight,
                                          //           fontSize: 10.sp
                                          //       ),),
                                          //   ),
                                          // ),
                                          Container(
                                            decoration: BoxDecoration(
                                                color: Color(0xFFF5F5F5),
                                                borderRadius:
                                                BorderRadius.circular(
                                                    2.h)),
                                            margin: EdgeInsets.only(
                                                left: 3.5.h,
                                                right: 3.5.h,
                                                top: 1.h,
                                                bottom: 1.h),
                                            child: Center(
                                              child: Container(
                                                  margin: EdgeInsets.only(
                                                      top: 0.5.h,
                                                      bottom: 0.5.h),
                                                  child:InkWell(
                                                    onTap: (){
                                                      showModalBottomSheet(
                                                        backgroundColor: Colors.transparent,
                                                        isScrollControlled: true,
                                                        context: context,
                                                        builder: (_) => CartBottomSheet(
                                                          foodId: value.foodlist![index].id.toString(),
                                                          rid: value.foodlist![index].rid.toString(),
                                                          rLoginId: value.foodlist![index].rloginId.toString(),
                                                          postId: "",
                                                          screen: "other",
                                                          cartId: "",
                                                        ),
                                                      );                                                     },
                                                    child: Text("Add To Cart",
                                                      style: GoogleFonts.ptSansCaption(
                                                          color: ColorConstants.primaryColorDark
                                                      ),),
                                                  )
                                                // Row(
                                                //   children: [
                                                //     Expanded(
                                                //         flex: 1,
                                                //         child: InkWell(
                                                //             onTap: () {},
                                                //             child: Icon(
                                                //                 Icons.add))),
                                                //     Expanded(
                                                //         flex: 1,
                                                //         child: Text(
                                                //           '0',
                                                //           textAlign: TextAlign
                                                //               .center,
                                                //         )),
                                                //     Expanded(
                                                //         flex: 1,
                                                //         child: Icon(
                                                //             Icons.remove))
                                                //   ],
                                                // ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                        return Container(
                          height: 4.h,
                          color: Colors.green,
                        );
                      },
                    );
                  }
                  else{
                    return Container(child: Center(child: MessageText(text: value.message.toString(),),),);
                  }
                }
                return Container();
              },);
            }
            return Container();
          },)
    );
  }
}
