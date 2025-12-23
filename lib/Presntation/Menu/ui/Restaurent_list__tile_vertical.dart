import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../Domain/model/get_restaurant_menu_entity.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../../RestaurentMenu/ui/RestaurentMenu.dart';

class RestaurentListTileVertical extends StatefulWidget {
  final GetRestaurantMenuRestaurantlist entity;

  const RestaurentListTileVertical({Key? key, required this.entity}) : super(key: key);

  @override
  State<RestaurentListTileVertical> createState() => _RestaurentListTileVerticalState();
}

class _RestaurentListTileVerticalState extends State<RestaurentListTileVertical> {
  bool? veg;
  @override
  void initState() {
    // TODO: implement initState
    if(widget.entity.type=="Non Veg"){
      veg=false;
    }
    else{
      veg=true;
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Get.to(RestaurentMenu(
          name: widget.entity.profilename.toString(),
          rid: widget.entity.rid.toString(),
          rlogId: widget.entity.rloginId.toString(),
        ));
      },
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(1.h),
          child: CachedNetworkImage(imageUrl:ApiConstant.BASE_URL+widget.entity.profileurl.toString(),
            fit: BoxFit.cover,
            width: 100,
            height: 100,
            errorWidget: (context, url, error) {
              return Container(
                color: Colors.grey,
              );
            },
          ),
        ),
        trailing: Container(
            height: 3.h,
            width: 3.h,
            child:veg==true? Image.asset('Assets/veg.png',):Image.asset('Assets/nonveg.png',)),
        title: Text(
          widget.entity.profilename.toString(),
          style: GoogleFonts.ptSansCaption(
              textStyle: TextStyle(
                  color: ColorConstants.secondaryColorLight,
                  fontWeight: FontWeight.w400
              )
          ),
        ),
        subtitle:Text(
          widget.entity.city.toString(),
          style: GoogleFonts.ptSansCaption(
              textStyle: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w400
              )
          ),
        ) ,
      ),
    );
  }
}
