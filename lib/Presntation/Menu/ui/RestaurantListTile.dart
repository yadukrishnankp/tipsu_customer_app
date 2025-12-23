import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';

import '../../../Domain/model/get_restaurant_menu_entity.dart';
import '../../../Domain/model/top_rated_restaurant_entity.dart';
import '../../../app constant/ColorConstants.dart';
import '../../RestaurentMenu/ui/RestaurentMenu.dart';
class RestaurantListTile extends StatefulWidget {
  final TopRatedRestaurantTopratedlist entity;
  const RestaurantListTile({Key? key, required this.entity}) : super(key: key);

  @override
  State<RestaurantListTile> createState() => _RestaurantListTileState();
}

class _RestaurantListTileState extends State<RestaurantListTile> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Get.to(RestaurentMenu(
          name: widget.entity.profilename.toString(),
          rid: widget.entity.rid.toString(),
          rlogId: widget.entity.rloginid.toString(),
        ));
      },
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          color: ColorConstants.primaryColorDark,
          child: Padding(
            padding: EdgeInsets.only(left: 1.h, right: 1.h, top: 0.5.h),
            child: Container(
              // width: 10.h,
              // height: 10.h,
              child: Column(
                children: [
                  Container(
                    height: 15.h,
                    width: 27.5.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2.h),
                      child: CachedNetworkImage(
                        imageUrl: ApiConstant.BASE_URL+widget.entity.profileurl.toString(),
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) {
                          return Container(
                            color: Colors.grey,
                          );
                        },
                      ),
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.h),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 0.6.h),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        widget.entity.profilename.toString(),
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                        style: GoogleFonts.ptSansCaption(
                            textStyle: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                                color: ColorConstants.secondaryColorLight
                            )
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
