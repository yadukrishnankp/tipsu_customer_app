import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../../Domain/model/home_banner_entity.dart';
import '../../../Helper/MathHelper.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';

class HomeBannerTile extends StatefulHookConsumerWidget {
  final HomeBannerBanners entity;
  const HomeBannerTile({required this.entity, Key? key}) : super(key: key);

  @override
  ConsumerState<HomeBannerTile> createState() => _HomeBannerTileState();
}

class _HomeBannerTileState extends ConsumerState<HomeBannerTile> {
  @override
  Widget build(BuildContext context) {
    return               Align(
      alignment: Alignment.center,
      child: InkWell(
        onTap: (){
          // Get.to(ProductSingleView(
          //   foodId: widget.entity.foodid.toString(),
          //   rlogId: widget.entity.rloginid.toString(),
          //   rid: widget.entity.rid.toString(),
          //   name:widget.entity.foodname.toString(),
          // ),preventDuplicates: false);
        },
        child: Container(
          height: 23.h,
          width: 90.w,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(0.h),
          ),
          child: Column(
            children: [
              Expanded(flex:3,child: Container(color: ColorConstants.primaryColorDark,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(2.h)),
                      child: CachedNetworkImage(
                        fit: BoxFit.cover,
                        imageUrl: ApiConstant.BASE_URL+widget.entity.image.toString(),
                        errorWidget: (context, url, error) => Container(color: Colors.grey,child: Icon(Icons.image_not_supported_outlined,size: 5.h,),),
                      ),
                    ),
                    // Positioned(
                    //   left: 1.h,
                    //   top: 1.h,
                    //   child: Container(
                    //       decoration: BoxDecoration(
                    //           color: ColorConstants.primaryColorDark,
                    //           borderRadius: BorderRadius.circular(0.5.h)
                    //       ),
                    //       child: Padding(
                    //         padding: EdgeInsets.only(left: 0.5.h,right: 0.5.h),
                    //         child:  RichText(text: TextSpan(children: [
                    //           TextSpan(text:"₹ ",style: TextStyle(color: ColorConstants.secondaryColorLight),),
                    //           // TextSpan(text:MathHelper().getPercentageAmount(double.parse(widget.entity.price.toString()), ref),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),)
                    //         ]),
                    //         ),
                    //       )),
                    // )
                  ],
                ),)),
              // Expanded(flex:1,child: Container(
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.only(bottomLeft: Radius.circular(3.h),bottomRight:  Radius.circular(3.h)),
              //       color: ColorConstants.darkGery,
              //     ),
              //     child: ListTile(
              //       title: Text(widget.entity.foodname.toString(),
              //         overflow: TextOverflow.ellipsis,
              //         style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
              //       subtitle:Text(widget.entity.profilename.toString(),
              //         overflow: TextOverflow.ellipsis,
              //         style: GoogleFonts.ptSansCaption(color: Colors.grey),),
              //     )))
            ],
          ),
        ),
      ),
    );
  }
}
