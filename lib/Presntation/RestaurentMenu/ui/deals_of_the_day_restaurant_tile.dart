import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Helper/MathHelper.dart';

import '../../../Domain/model/get_menu_restaurant_entity.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import 'ProductSingleView.dart';
class DealsOfTheDayRestaurant extends StatefulHookConsumerWidget {
  final GetMenuRestaurantDealslist entity;
  const DealsOfTheDayRestaurant({Key? key, required this.entity}) : super(key: key);

  @override
  ConsumerState<DealsOfTheDayRestaurant> createState() => _DealsOfTheDayRestaurantState();
}

class _DealsOfTheDayRestaurantState extends ConsumerState<DealsOfTheDayRestaurant> {
  @override
  Widget build(BuildContext context) {
    return               Align(
      alignment: Alignment.center,
      child: InkWell(
        onTap: (){
          Get.to(ProductSingleView(
            foodId: widget.entity.foodid.toString(),
            rlogId: widget.entity.rloginid.toString(),
            rid: widget.entity.rid.toString(),
            name:widget.entity.foodname.toString() ,
          ),preventDuplicates: false);
        },
        child: Container(
          height: 28.h,
          width: 45.w,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(3.h),
          ),
          child: Column(
            children: [
              Expanded(flex:3,child: Container(color: ColorConstants.primaryColorDark,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(3.h),topRight:  Radius.circular(3.h)),
                      child: CachedNetworkImage(
                        fit: BoxFit.cover,
                        imageUrl: ApiConstant.BASE_URL+widget.entity.imageurl.toString(),
                        errorWidget: (context, url, error) => Container(color: Colors.grey,child: Icon(Icons.image_not_supported_outlined,size: 5.h,),),
                      ),
                    ),
                    Positioned(
                      left: 1.h,
                      top: 1.h,
                      child: Container(
                          decoration: BoxDecoration(
                              color: ColorConstants.primaryColorDark,
                              borderRadius: BorderRadius.circular(0.5.h)
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(left: 0.5.h,right: 0.5.h),
                            child:  RichText(text: TextSpan(children: [
                              TextSpan(text:"₹ ",style: TextStyle(color: ColorConstants.secondaryColorLight),),
                              TextSpan(text:MathHelper().getPercentageAmount(double.parse(widget.entity.price.toString()), ref),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),)
                            ]),
                            ),
                          )),
                    )
                  ],
                ),)),
              Expanded(flex:1,child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(3.h),bottomRight:  Radius.circular(3.h)),
                    color: ColorConstants.darkGery,
                  ),
                  child: ListTile(
                    title: Text(widget.entity.foodname.toString(),
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
                    subtitle:Text(widget.entity.type.toString(),
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.ptSansCaption(color: Colors.grey),),
                  )))
            ],
          ),
        ),
      ),
    );
  }
}
