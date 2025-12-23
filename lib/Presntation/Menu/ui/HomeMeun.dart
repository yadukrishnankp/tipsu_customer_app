import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/StoryCircle.dart';
import 'package:tipsu_user_app/Presntation/Menu/state/GetCategoryState.dart';
import 'package:tipsu_user_app/Presntation/Menu/state/GetRestaurantState.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/widgets/MessageText.dart';

import '../../../AdCarouselHomeMenu.dart';
import '../../AppHome/ui/AppHome.dart';
import '../../Cart/state/GetCartState.dart';
import '../../RestaurentMenu/ui/RestaurentMenu.dart';
import '../state/HomeSearchState.dart';
import '../state/deals_of_the_day_state.dart';
import '../state/top_rated_restaurant_state.dart';
import 'CategoryListTile.dart';
import '../../../HotelListTile.dart';
import '../../../app constant/ColorConstants.dart';
import 'RestaurantListTile.dart';
import 'Restaurent_list__tile_vertical.dart';
import 'SearchResults.dart';
import 'food_by_category.dart';
import 'home_banner.dart';

class HomeMeun extends StatefulHookConsumerWidget {
  const HomeMeun({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeMeun> createState() => _HomeMeunState();
}

class _HomeMeunState extends ConsumerState<HomeMeun> {
  bool _visible = true;
  TextEditingController textEditingController=TextEditingController();


  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if(ref.read(cartVisibleProvider.notifier).state==true){
        ref.read(fabVisibilityProvider.notifier).state=true;
        ref.read(containerVisibleProvider.notifier).state=true;
        ref.read(fabPositionProvider.notifier).state=Offset(284, 679);
        if(ref.read(containerVisibleProvider)){
          ref.read(containerVisibleProvider.notifier).state=true;
          ref.read(fabPositionProvider.notifier).state=Offset(284, 679);
        }
        else{
          ref.read(containerVisibleProvider.notifier).state=false;
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final searching=useState(false);
    return RefreshIndicator(
      color: ColorConstants.primaryColorDark,
      onRefresh: () async {
        ref.read(getCategoryMenuProvider.notifier).getCategory();
        ref.read(getRestaurantMenuProvider.notifier).getRestaurant();
        ref.read(getDealsOfTheDayMenuProvider.notifier).getDealsOfTheDay();
        ref.read(topRatedRestaurantMenuProvider.notifier).getTopRatedRestaurant();
      },
      child: Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        // appBar:PreferredSize(
        //   preferredSize:  Size.fromHeight(_visible ? 7.h : 0),
        //   child: ,
        // )
        body: NotificationListener<UserScrollNotification>(
          onNotification: (notification) {
            final ScrollDirection direction = notification.direction;
            SchedulerBinding.instance.addPostFrameCallback((timeStamp) async{
            await Future.delayed(Duration(milliseconds: 300));
            setState(() {
              if (direction == ScrollDirection.reverse) {
                print("reversemenu");
                _visible = false;
              } else if (direction == ScrollDirection.forward) {
                print("forwardmenu");

                _visible = true;
              }
            });
            });

            return true;
          },
          child: Stack(
            children: [
              ListView(
                shrinkWrap: true,
                physics:  AlwaysScrollableScrollPhysics(),
                children: [
                  Column(
                    children: [
                      // AnimatedSize(
                      //     duration: Duration(milliseconds: 300),
                      //     // reverseDuration: Duration(milliseconds: 100),
                      //     curve: Curves.easeOut,
                      //     child:
                          Container(
                            height: 9.h,
                            // height:  _visible ? 9.h : 0,
                            child: Column(
                              children: [
                                SizedBox(height: 1.h,),
                                Row(
                                  children: [
                                    Expanded(
                                      flex:1,
                                      child:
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
                                                  searching.value=true;
                                                  ref.read(menuSearchProvider.notifier).search(value.tr, ref);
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
                                                      ref.read(menuSearchProvider.notifier).setInitial();
                                                    },
                                                    child: Icon(
                                                      Icons.close,
                                                      color: Colors.white,
                                                    ),
                                                  ):SizedBox(),
                                                  filled: true,
                                                  // fillColor: Color(0xFF3F3D3D),
                                                  fillColor: ColorConstants.darkGery,
                                                  hintText: "Search here...",
                                                  hintStyle: GoogleFonts.ptSansCaption(
                                                    color: Colors.grey,
                                                    fontSize: 12.sp
                                                  ),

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
                                      )
,
                                    ),
                                    // Expanded(flex:1,child: Container(
                                    //   child: Container(
                                    //     // decoration: BoxDecoration(
                                    //     //     color: ColorConstants.darkGery,
                                    //     //     borderRadius: BorderRadius.circular(10)),
                                    //       child: Icon(
                                    //         Icons.filter_list_outlined,
                                    //         color: ColorConstants.secondaryColorLight,
                                    //         size: 3.h,
                                    //       )),
                                    // ))
                                  ],
                                ),
                              ],
                            ),
                          ),
                        // AppBar(
                        //   toolbarHeight: _visible ? 6.h : 0,
                        //   automaticallyImplyLeading: false,
                        //   elevation: 0,
                        //   backgroundColor: ColorConstants.primaryColorDark,
                        //   title: ,
                        //   actions: [
                        //     Padding(
                        //       padding: EdgeInsets.only(right: 1.h, top: 1.h),
                        //       child: ,
                        //     )
                        //   ],
                        // ),
                      // ),
                      ListView(
                        shrinkWrap: true,
                        physics:  NeverScrollableScrollPhysics(),
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 2.h, right: 2.h),
                            height: 10.h,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'HI ' +
                                                ref
                                                    .read(userDataProvider.notifier)
                                                    .state
                                                    .logindetails!
                                                    .username
                                                    .toString() +
                                                ", ",
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.ptSansCaption(
                                                color:
                                                    ColorConstants.secondaryColorLight,
                                                fontSize: 15.sp),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Padding(
                                            padding: EdgeInsets.only(right: 5.h),
                                            child: Text(
                                              'see what we have for you  →',
                                              style: GoogleFonts.ptSansCaption(
                                                  textStyle: TextStyle(
                                                      color: ColorConstants
                                                          .secondaryColorLight,
                                                      fontSize: 12.sp)),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    child: Center(
                                      child: Container(
                                        height: 6.h,
                                        width: 6.h,
                                        child: Icon(
                                          Icons.card_giftcard,
                                          color: ColorConstants.primaryColorDark,
                                          size: 3.h,
                                        ),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(2.h),
                                            color: ColorConstants.secondaryColorLight),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          HomeBanner(),
                          SizedBox(
                            height: 2.h,
                          ),
                          AdCarouselHomeMenu(),
                          SizedBox(
                            height: 2.h,
                          ),
                          Consumer(
                            builder: (context, ref, child) {
                              TopRatedRestaurantState state =
                                  ref.watch(topRatedRestaurantMenuProvider);
                              if (state is TopRatedRestaurantResults) {
                                return Column(
                                  children: [
                                    Container(
                                        margin: EdgeInsets.only(
                                          left: 2.h,
                                          top: 2.h,
                                        ),
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text('Top rated restaurants',
                                              style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14.sp,
                                                    color: ColorConstants.secondaryColorLight),
                                              )),
                                        )),
                                    Container(
                                      margin: EdgeInsets.only(left: 1.h, right: 1.h,top: 1.h),
                                      height: 22.h,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        // shrinkWrap: true,
                                        itemCount: state.entity.topratedlist!.length,
                                        // physics: NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          return Align(
                                            alignment: Alignment.centerLeft,
                                            child: RestaurantListTile(
                                              entity: state.entity.topratedlist![index],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                );
                              } else if (state is TopRatedRestaurantInitial ||
                                  state is TopRatedRestaurantLoading) {
                                print("loading");
                                return Container();
                              }
                              return Container();
                            },
                          ),
                          // SizedBox(height: 2.h,),

                          // SizedBox(
                          //   height: 1.h,
                          // ),
                          Consumer(
                            builder: (context, ref, child) {
                              GetCategoryState state =
                                  ref.watch(getCategoryMenuProvider);
                              if (state is GetCategoryResults) {
                                return Column(
                                  children: [
                                    Container(
                                        margin: EdgeInsets.only(
                                          left: 2.h,
                                          top: 1.h,
                                          bottom: 1.h
                                        ),
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text('Whats in your mind !',
                                              style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 13.sp,
                                                    color: ColorConstants.secondaryColorLight),
                                              )),
                                        )),
                                    MasonryGridView.count(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      crossAxisCount: 4,
                                      crossAxisSpacing: 1.h,
                                      mainAxisSpacing: 2.h,
                                      itemCount: state.entity.categorylist!.length,
                                      itemBuilder: (context, index) {
                                        return InkWell(
                                          onTap: (){
                                            Get.to(FoodByCategory(cId: state.entity.categorylist![index].intrestid.toString(),
                                            name: state.entity.categorylist![index].intrestname.toString(),));
                                          },
                                          child: CategoryListTile(
                                            entity: state.entity.categorylist![index],
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                );
                                // Container(
                                //   height: 10.h,
                                //   margin: EdgeInsets.only(left: 1.5.h, right: 1.5.h),
                                //   child: ListView.builder(
                                //     scrollDirection:Axis.horizontal,
                                //     itemCount: state.entity.categorylist!.length,
                                //     itemBuilder: (context, index) {
                                //       return CategoryListTile(entity: state.entity.categorylist![index],);
                                //     },
                                //   ));
                              } else if (state is GetCategoryLoading ||
                                  state is GetCategoryInitial) {
                                return Container();
                              }
                              return Container();
                            },
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Consumer(
                            builder: (context, ref, child) {
                              GetRestaurantMenuState state =
                              ref.watch(getRestaurantMenuProvider);
                              if (state is GetRestaurantResult) {
                                return Column(
                                  children: [
                                    Container(
                                        margin: EdgeInsets.only(
                                          left: 2.h,
                                          top: 4.h,
                                        ),
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text('Restaurants',
                                              style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14.sp,
                                                    color: ColorConstants.secondaryColorLight),
                                              )),
                                        )),
                                    Container(
                                      margin: EdgeInsets.only(left: 1.h, right: 1.h),
                                      child: ListView.separated(
                                        shrinkWrap: true,
                                        itemCount: state.entity.restaurantlist!.length,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          return RestaurentListTileVertical(
                                            entity: state.entity.restaurantlist![index],
                                          );
                                        }, separatorBuilder: (BuildContext context, int index) {
                                        return Divider(
                                          color: ColorConstants.secondaryColorLight,
                                        );
                                      },
                                      ),
                                    ),
                                  ],
                                );
                              } else if (state is GetRestaurantInitial ||
                                  state is GetRestaurantLoading) {
                                print("loading");
                                return Container();
                              }
                              return Container();
                            },
                          ),
                          SizedBox(
                            height: 4.h,
                          )
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Visibility(
                visible: searching.value,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: EdgeInsets.only(top: 7.h,left: 2.h,right: 2.h),
                    child:Container(
                      child: Consumer(
                        builder: (context, ref, child) {
                          final state=ref.watch(menuSearchProvider);
                          if(state is MenuSearchResults){
                            if(state.entity.response=="Success" && state.entity.searchlist!.length!=0){
                              return ListView.builder(
                                itemCount: state.entity.searchlist!.length,
                                itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    if(state.entity.searchlist![index].foodname!=""&&
                                        state.entity.searchlist![index].category!=""){
                                      Get.to(SearchResults(
                                        categoryId: state.entity.searchlist![index].category.toString(),
                                      ));
                                    }
                                    else{
                                      Get.to(RestaurentMenu(
                                        name:state.entity.searchlist![index].profilename.toString(),
                                        rid: state.entity.searchlist![index].rid.toString(),
                                        rlogId: state.entity.searchlist![index].rloginId.toString(),
                                      ));
                                    }
                                  },
                                  child: ListTile(
                                    leading: Container(
                                      child: state.entity.searchlist![index].type=="Food"?
                                      Icon(Icons.no_food_outlined,color: ColorConstants.secondaryColorLight,):
                                      Icon(Icons.restaurant_menu,color: ColorConstants.secondaryColorLight,)
                                    ),
                                    title: Text(state.entity.searchlist![index].type=="Food"?state.entity.searchlist![index].foodname.toString():
                                    state.entity.searchlist![index].profilename.toString(),
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.ptSansCaption(
                                      color: ColorConstants.secondaryColorLight
                                    ),),
                                  ),
                                );
                              },);
                            }
                            else{
                              return Container(
                                child: Center(
                                  child: MessageText(text: state.entity.message.toString(),),
                                ),
                              );
                            }
                          }
                          else if(state is MenuSearchLoading  ){
                            return Container(
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: ColorConstants.secondaryColorLight,
                                ),
                              ),
                            );
                          }
                          else if(state is MenuSearchInitial){
                            return SizedBox();
                          }
                          return SizedBox();
                        },
                      ),
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3.h),
                      color: ColorConstants.darkGery,
                    ),
                    height: 40.h,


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
