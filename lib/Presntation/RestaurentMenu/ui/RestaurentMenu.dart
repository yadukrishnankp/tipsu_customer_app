import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tipsu_user_app/Helper/MathHelper.dart';
import 'package:tipsu_user_app/Presntation/Cart/controller/CartController.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';

import '../../../AdCarouselHomeMenu.dart';
import '../../../Domain/model/food_search_result_entity.dart';
import '../../Cart/ui/cart_bottom_sheet.dart';
import '../../Menu/ui/CategoryListTile.dart';
import '../../../HotelListTile.dart';
import '../../../ProductGridItem.dart';
import '../../widgets/MessageText.dart';
import '../controller/restaurant_menu_controller.dart';
import 'ProductSingleView.dart';
import '../../../app constant/ColorConstants.dart';
import '../../../widgets/CategoryTextTile.dart';
import '../state/GetRestaurantSingle.dart';
import 'food_by_category_restaurant.dart';

class RestaurentMenu extends StatefulHookConsumerWidget {
  final String name;
  final String rid;
  final String rlogId;

  const RestaurentMenu(
      {Key? key, required this.name, required this.rid, required this.rlogId})
      : super(key: key);

  @override
  ConsumerState<RestaurentMenu> createState() => _RestaurentMenuState();
}

class _RestaurentMenuState extends ConsumerState<RestaurentMenu> {
  RestaurantFamily? family;
  CartController cartController=CartController();
  bool? veg;
  RestaurantMenuController restaurantMenuController=RestaurantMenuController();
  TextEditingController textEditingController=TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    restaurantMenuController.getRestaurantSingle(ref, widget.rid.toString(), widget.rlogId.toString());
    super.initState();


  }

  @override
  Widget build(BuildContext context) {
    final  currentIndex=useState(0);
    final searching=useState(false);
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        centerTitle: true,
        title: Text(
          widget.name.toString(),
          style: GoogleFonts.ptSansCaption(
              color: ColorConstants.secondaryColorLight),
        ),
        leading: InkWell(
          onTap: (){
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: ColorConstants.secondaryColorLight,
          ),
        ),
      ),
      body: ValueListenableBuilder(valueListenable: restaurantMenuController.loading,
      builder: (context, value, child) {
        if(value==true){
          return Container(
            child: Center(
              child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
            ),
          );
        }
        else if(value==false){
          return ValueListenableBuilder(valueListenable: restaurantMenuController.restaurantEntity,
            builder: (context, value, child) {
            if(value.response=="Success"){
              return           Stack(
                children: [
                  ListView(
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
                                  restaurantMenuController.searchEntity.value=FoodSearchResultEntity();
                                }
                                else if(value.length!=0){
                                  searching.value=true;
                                  restaurantMenuController.searchFood(ref, value.toString(), widget.rid, widget.rlogId);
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
                                      restaurantMenuController.searchEntity.value=FoodSearchResultEntity();
                                    },
                                    child: Icon(
                                      Icons.close,
                                      color: Colors.white,
                                    ),
                                  ):SizedBox(),
                                  filled: true,
                                  // fillColor: Color(0xFF3F3D3D),
                                  fillColor: ColorConstants.darkGery,

                                  // Set border for enabled state (default)
                                  enabledBorder: OutlineInputBorder(
                                    borderSide:
                                    const BorderSide(width: 0, color: Colors.black),
                                    borderRadius: BorderRadius.circular(3.h),
                                  ),
                                  // Set border for focused state
                                  focusedBorder: OutlineInputBorder(
                                    borderSide:
                                    const BorderSide(width: 3, color: Colors.black),
                                    borderRadius: BorderRadius.circular(3.h),
                                  ))),
                        ),
                      ),
                      ValueListenableBuilder(valueListenable: restaurantMenuController.restaurantList,
                        builder: (context, value, child) {
                          if(value[0].type.toString()=="Non Veg"){
                            veg=false;
                          }
                          else{
                            veg=true;
                          }
                          if(value.length!=0){
                            return ListTile(
                              title: Text(value[0].profilename.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
                              trailing:
                              Container(
                                  height: 3.h,
                                  width: 3.h,
                                  child:veg==true? Image.asset('Assets/veg.png',):Image.asset('Assets/nonveg.png',)),

                              subtitle: Text(value[0].city.toString(),style: GoogleFonts.ptSansCaption(color: Colors.grey)),
                              leading: CircleAvatar(
                                backgroundColor: Colors.grey,
                                child: ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl: ApiConstant.BASE_URL+value[0].profileurl.toString() ,
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.cover,
                                    errorWidget: (context, url, error) {
                                      return Icon(Icons.person,color: ColorConstants.primaryColorDark,
                                        size: 4.h,);
                                    },
                                  ),
                                ),
                                radius: 3.h,
                              ),
                            );
                          }

                          return Container();
                      },),
                      SizedBox(height: 2.h,),
                      ValueListenableBuilder(valueListenable: restaurantMenuController.dealstList,
                        builder: (context, value, child) {
                        if(value.length!=0){
                          return Column(
                            children: [
                              Container(
                                margin: EdgeInsets.only(left: 2.h),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text('Deals of the day',
                                      style: GoogleFonts.ptSansCaption(
                                        textStyle: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14.sp,
                                            color: ColorConstants.secondaryColorLight),
                                      )),
                                ),
                              ),
                              Container(
                                height: 27.h,
                                color: ColorConstants.primaryColorDark,
                                margin: EdgeInsets.only(left: 1.h,right: 1.h,top: 2.h),
                                child: CarouselSlider(
                                    options: CarouselOptions(
                                        autoPlay: true,
                                        pageSnapping: true,
                                        viewportFraction: 0.5,
                                        enlargeCenterPage: true,
                                        enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                                        animateToClosest: true,
                                        autoPlayCurve: Curves.easeInOutCirc,
                                        onPageChanged:(index,page){
                                          currentIndex.value=index;
                                        },

                                        height: 400.0),
                                    items: restaurantMenuController.itemList
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: 2.h),
                                child: AnimatedSmoothIndicator(
                                    activeIndex: currentIndex.value,
                                    // controller: controller,  // PageController
                                    count:  value.length,
                                    effect:  ExpandingDotsEffect(
                                        dotHeight: 0.5.h,
                                        dotWidth: 0.5.h,
                                        dotColor: ColorConstants.secondaryColorLight,
                                        activeDotColor: ColorConstants.secondaryColorLight
                                    ),  // your preferred effect
                                    onDotClicked: (index){

                                    }
                                ),
                              )
                            ],
                          );
                        }
                        return Container();
                      },),
                      SizedBox(
                        height: 1.h,
                      ),
                      ValueListenableBuilder(valueListenable: restaurantMenuController.categoryList,
                        builder: (context, value, child) {
                        if(value.length!=0){
                          return                         Column(
                            children: [
                              Container(
                                  margin: EdgeInsets.only(
                                    left: 2.h,
                                    top: 2.h,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Top Categories',
                                      style: GoogleFonts.ptSansCaption(
                                          textStyle: TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13.sp,
                                              color: ColorConstants.secondaryColorLight)),
                                    ),
                                  )),
                              Container(
                                height: 4.5.h,
                                margin:
                                EdgeInsets.only(left: 1.5.h, right: 1.5.h, top: 2.h),
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: value.length,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      onTap: (){
                                        Get.to(FooByCategoryRestaurant(
                                          cId: value[index].category.toString(),
                                          name:value[index].categoryname.toString() ,
                                          rId: widget.rid.toString(),
                                          rLoginId: widget.rlogId.toString() ,
                                        ));
                                      },
                                        child: CategoryTextTile(entity:value[index],));
                                  },
                                ),
                              ),


                            ],
                          );
                        }
                        return Container();
                      },),
                      ValueListenableBuilder(valueListenable: restaurantMenuController.foodList,
                        builder: (context, value, child) {
                        if(value.length!=0){
                          return Column(
                            children: [
                              Container(
                                  margin:
                                  EdgeInsets.only(left: 2.h, top: 2.h, bottom: 1.h),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Todays Special',
                                      style: GoogleFonts.ptSansCaption(
                                          textStyle: TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13.sp,
                                              color: ColorConstants.secondaryColorLight)),
                                    ),
                                  )),
                              Padding(
                                padding:
                                EdgeInsets.only(top: 1.h, right: 0.5.h, left: 0.5.h),
                                child:
                                GridView.builder(
                                  itemCount: value.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.9,
                                      crossAxisSpacing: 2.0,
                                      mainAxisSpacing: 2.0),
                                  itemBuilder: (context, index) {
                                    bool vegfood=true;
                                    if(value![index].type=="Non veg"){
                                      vegfood=false;
                                    }
                                    else{
                                      vegfood=true;
                                    }
                                    return InkWell(
                                      onTap: () {
                                        Get.to(ProductSingleView(
                                          foodId: value[index].id.toString(),
                                          rlogId: widget.rlogId,
                                          rid: widget.rid,
                                          name:value[index].foodname.toString() ,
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
                                                        imageUrl: ApiConstant.BASE_URL+value[index].imageurl.toString(),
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
                                                                left: 0.5.h,
                                                                right: 0.5.h),
                                                            child: Column(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  MathHelper().getPercentageAmount(double.parse(value[index].price.toString()), ref)+" Rs",
                                                                  maxLines: 1,
                                                                  overflow: TextOverflow.ellipsis,
                                                                  style: GoogleFonts.ptSansCaption(
                                                                      textStyle: TextStyle(
                                                                          color: ColorConstants.secondaryColorLight)),
                                                                ),
                                                                value[index].cutprice!=null? Text("${value[index].cutprice??""} ${value[index].price==null?"":"Rs"}"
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
                                                            child:vegfood==true? Image.asset('Assets/veg.png',):Image.asset('Assets/nonveg.png',)))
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
                                                          child: Text(value[index].foodname.toString(),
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
                                                          child: Text(value[index].categoryname.toString(),
                                                            overflow:
                                                            TextOverflow.ellipsis,
                                                            style: GoogleFonts.ptSansCaption(
                                                                color: Colors.grey,
                                                                fontSize: 10.sp),
                                                          ),
                                                        ),
                                                      ),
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
                                                                      foodId: value[index].id.toString(),
                                                                      rid: value[index].rid.toString(),
                                                                      rLoginId: value[index].rloginId.toString(),
                                                                      postId: "",
                                                                      screen: "other",
                                                                      cartId: "",
                                                                    ),
                                                                  );                                                                },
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
                                  },
                                ),
                              )
                            ],
                          );
                        }
                        return Container();
                      },)

                    ],
                  ),
                  Visibility(
                    visible: searching.value,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        margin: EdgeInsets.only(top: 7.h,left: 2.h,right: 2.h),
                        child: ValueListenableBuilder(
                            valueListenable:restaurantMenuController.searchEntity,
                          builder: (context, value, child) {
                            if(value.response=="Success" && value.foodlist!.length!=0){
                              return ListView.builder(
                                itemCount: value.foodlist!.length,
                                itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: (){
                                    Get.to(ProductSingleView(
                                      foodId: value.foodlist![index].id.toString(),
                                      rlogId: widget.rlogId.toString(),
                                      rid: widget.rid.toString(),
                                      name:value.foodlist![index].foodname.toString() ,
                                    ),preventDuplicates: false);
                                  },
                                  child: ListTile(
                                    title:Text( value.foodlist![index].foodname.toString(),
                                    style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
                                    leading: CircleAvatar(
                                      backgroundColor: ColorConstants.darkGery,
                                      child: ClipOval(
                                        child: CachedNetworkImage(
                                          imageUrl: ApiConstant.BASE_URL+value.foodlist![index].imageurl.toString(),
                                          errorWidget: (context, url, error) => Container(color: Colors.grey,),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },);
                            }
                            else if(value.response=="Warning" || value.response=="Error") {
                              return Container(
                                child: Center(
                                  child: MessageText(text: value.message.toString(),),
                                ),
                              );
                            }
                            return Container();

                          },
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3.h),
                          color: ColorConstants.darkGery,
                        ),
                        height: 40.h,

                      ),
                    ),
                  ),
                ],
              );
            }
            else {
              return Container(
                child: Center(
                  child:MessageText(text: value.message.toString(),),
                ),
              );
            }
            return Container();

          },);
        }
        return Container();
      },)
    );
  }
}
