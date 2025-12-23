import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import '../Domain/model/get_menu_restaurant_entity.dart';
import '../app constant/ColorConstants.dart';
class CategoryTextTile extends StatefulWidget {
  final GetMenuRestaurantCategorylist entity;
  const CategoryTextTile({Key? key, required this.entity}) : super(key: key);

  @override
  State<CategoryTextTile> createState() => _CategoryTextTileState();
}

class _CategoryTextTileState extends State<CategoryTextTile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 1.h,right: 1.h,),
      child: Container(
        height:16.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(1.h),
          color: ColorConstants.darkGery
        ),
        child: Row(
          children: [
            Padding(
              padding:EdgeInsets.only(left: 1.h,right: 0.5.h,top: 0.5.h,bottom: 0.5.h),
              child: Container(
                height: 4.h,
                width: 3.h,
                child: CircleAvatar(
                  backgroundColor:  ColorConstants.darkGery,
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl:ApiConstant.BASE_URL+ widget.entity.iconurl.toString(),
                      errorWidget: (context, url, error) => Container(color: Colors.grey,),
                    ),
                  ),
                )
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: 1.h,left: 1.h),
              child: Text(widget.entity.categoryname.toString(),style: GoogleFonts.ptSansCaption(
                textStyle: TextStyle(color:Colors.white)
              ),),
            )
          ],
        ),
      ),
    );
  }
}
