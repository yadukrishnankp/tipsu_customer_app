import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/GetOrderListState.dart';
import 'package:tipsu_user_app/Presntation/Cart/ui/OrderDetails.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';

import '../../../app constant/ColorConstants.dart';
import '../../widgets/MessageText.dart';
import '../../widgets/shimmer/ListTileShimmer.dart';
import 'AddReview.dart';

class OrderHistory extends ConsumerWidget {
  const OrderHistory({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Order History',
            style: TextStyle(color: ColorConstants.secondaryColorLight),
          ),
          backgroundColor: ColorConstants.primaryColorDark,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: ColorConstants.secondaryColorLight,
            ),
            onPressed: () {
              Get.back();
            },
          ),
        ),
        body: Consumer(
          builder: (context, ref, child) {
            GetOrderListState state = ref.watch(getOrderListProvider);
            if (state is GetOrderListResult) {
              if (state.entity.response == "Success" &&
                  state.entity.orderlist!.length != 0) {
                return Column(
                  children: [
                    // Container(
                    //   height: 5.h,
                    //   color: ColorConstants.primaryColorDark,
                    // ),
                    Expanded(
                      child: Container(
                        color: ColorConstants.primaryColorDark,
                        child: ListView.separated(
                          itemCount: state.entity.orderlist!.length,
                          itemBuilder: (BuildContext context, int index) {

                            return InkWell(
                              onTap: () {
                                Get.to(OrderDetails(
                                  entity: state.entity.orderlist![index],
                                ));
                              },
                              child: Padding(
                                padding:EdgeInsets.only(left: 1.h,right: 1.h),
                                child: Container(
                                  // height: 15.h,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                      // color: ColorConstants.darkGery,
                                      borderRadius:
                                      BorderRadius.circular(15)),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            flex:1,
                                            child: Padding(
                                              padding: EdgeInsets.only(left: 1.h,right: 1.h),
                                              child: Container(
                                                child: CircleAvatar(
                                                  radius: 4.5.h,
                                                  child: ClipOval(
                                                    child: CachedNetworkImage(
                                                      width: 100,
                                                      height: 100,
                                                      fit: BoxFit.cover,
                                                      imageUrl: ApiConstant.BASE_URL+state.entity.orderlist![index].profileurl.toString(),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: Container(
                                              child: Column(
                                                children: [
                                                  Align(
                                                    alignment: Alignment.centerRight,
                                                    child: Padding(
                                                      padding: EdgeInsets.only(right: 1.h,top: 1.h),
                                                      child: Container(
                                                        padding: EdgeInsets.symmetric(
                                                            horizontal: 1.h,
                                                            vertical: 0.5.h),
                                                        height: 3.h,
                                                        child: Text(state.entity
                                                            .orderlist![index].status
                                                            .toString(),
                                                          style: TextStyle(
                                                              color: ColorConstants.primaryColorDark,
                                                              fontWeight: FontWeight.bold
                                                          ),),
                                                        color: ColorConstants.secondaryColorLight,
                                                      ),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      state.entity.orderlist![index]
                                                          .restaurantname
                                                          .toString(),
                                                      overflow: TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                          fontSize: 17,
                                                          color: ColorConstants.secondaryColorLight,
                                                          fontWeight: FontWeight.w500),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      state.entity.orderlist![index].city
                                                          .toString(),
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color: ColorConstants.secondaryColorLight,
                                                          fontWeight: FontWeight.w300),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 0.5.h,
                                                  ),
                                                  Align(
                                                    alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      "Order Id :" +
                                                          state
                                                              .entity.orderlist![index].id
                                                              .toString(),
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color: ColorConstants.secondaryColorLight,
                                                          fontWeight: FontWeight.w500),
                                                    ),
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Text(
                                                        state.entity.orderlist![index]
                                                            .orderdate
                                                            .toString(),
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            color: ColorConstants.secondaryColorLight,
                                                            fontWeight:
                                                            FontWeight.w300),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(
                                                          right: 1.h,
                                                        ),
                                                        child: Text(
                                                          state.entity.orderlist![index]
                                                              .grandtotal
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontSize: 17,
                                                              color: ColorConstants.secondaryColorLight,
                                                              fontWeight:
                                                              FontWeight.w500),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(top: 1.h,bottom: 1.h),
                                        child: Row(
                                          children: [
                                            Expanded(flex:1,child: Container()),
                                            Expanded(
                                              flex:2,
                                              child:state.entity.orderlist![index].review==""?InkWell(
                                                child: Container(
                                                  margin: EdgeInsets.only(right: 1.h),
                                                  child: Align(
                                                    alignment: Alignment.centerRight,
                                                    child: TextButton(
                                                      style: TextButton.styleFrom(
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(2.h)
                                                        ),
                                                        backgroundColor: ColorConstants.darkGery
                                                      ),
                                                      child: Padding(
                                                        padding: EdgeInsets.only(left: 1.h,right: 1.h),
                                                        child: Text(
                                                          "Rate your experience >>",
                                                          style: TextStyle(
                                                              color: Colors.grey,
                                                              fontSize: 17, fontWeight: FontWeight.w500),
                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        Get.to(AddReview(entity:state.entity.orderlist![index] ,));
                                                    },),
                                                  ),
                                                ),
                                              ) :
                                              Align(
                                                alignment: Alignment.centerRight,
                                                child: RatingBar.builder(
                                                  initialRating: double.parse(state.entity.orderlist![index].review.toString()),
                                                  minRating: 1,
                                                  itemSize: 25,
                                                  direction: Axis.horizontal,
                                                  allowHalfRating: false,
                                                  itemCount: 5,
                                                  ignoreGestures: true,
                                                  unratedColor: ColorConstants.darkGery,
                                                  itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                                                  itemBuilder: (context, _) => Icon(
                                                    Icons.star,
                                                    color: ColorConstants.secondaryColorLight,
                                                    size: 0.5.h,
                                                  ),
                                                  onRatingUpdate: (rating) {
                                                    print(rating);
                                                  },
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   children: [
                            //     // Container(
                            //     //   margin: EdgeInsets.symmetric(horizontal: 3.h),
                            //     //       height:15.h,
                            //     //       width: 15.h,
                            //     //       color: Colors.grey,
                            //     //  child: Image.network("https://cheapandbestbiriyani.in/wp-content/uploads/2021/12/chicken-biriyani-half-plate.jpg")
                            //     //     ),
                            //     // Container(
                            //     //   child: Column(
                            //     //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     //     children: [
                            //     //       Text("Paragon Resturant"),
                            //     //
                            //     //     ],
                            //     //   ),
                            //     // )
                            //   ],
                            // );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: EdgeInsets.only(left: 2.h,right: 2.h),
                              child: Divider(
                                color: ColorConstants.secondaryColorLight,
                              ),
                            );
                          },
                        ),
                      ),
                    )
                  ],
                );
              } else if (state.entity.response == "Warning" ||
                  state.entity.response == "Error") {
                return Container(
                  child: Center(
                    child: MessageText(text:state.entity.message.toString()),
                  ),
                );
              }
            } else if (state is GetOrderListLoading ||
                state is GetOrderListInitial ||
                state is GetOrderListError) {
              return Container(
                child: ListTileShimmer(),
              );
            }
            return Container(
              child: ListTileShimmer(),
            );
          },
        ));
  }
}
