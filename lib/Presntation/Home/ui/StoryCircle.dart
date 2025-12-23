import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashed_circle/dashed_circle.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../Domain/model/self_post_entity.dart';

class StoryCircle extends StatefulWidget {
  final SelfPostPostlist entity;
  const StoryCircle({Key? key, required this.entity,}) : super(key: key);

  @override
  State<StoryCircle> createState() => _StoryCircleState();
}

class _StoryCircleState extends State<StoryCircle> {
  /// Variables
  Animation? gap;
  Animation? base;
  Animation? reverse;
  AnimationController? controller;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorConstants.primaryColorDark,
      child: Padding(
        padding: EdgeInsets.only(left: 0.h, right: 0.h, top: 0.5.h),
        child: Container(
          width: 10.h,
          // height: 10.h,
          child: Column(
            children: [
              // CircleAvatar(
              //   radius: 3.5.h,
              //   backgroundColor: Colors.red,
              //   child: CircleAvatar(
              //     backgroundImage: NetworkImage(
              //         "https://pbs.twimg.com/profile_images/963826845589291009/xx6j6G9R_400x400.jpg"),
              //     radius: 3.2.h,
              //   ),
              // ),
              Container(
                height: 10.h,
                width: 17.5.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2.h),
                  child: CachedNetworkImage(
                    imageUrl:ApiConstant.BASE_URL+ widget.entity.thumbnailurl.toString(),
                    fit: BoxFit.cover,
                  ),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.h),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 0.6.h),
                child: Container(
                  child: Text(
                    widget.entity.restaurantname.toString(),
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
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
    );
  }
}
