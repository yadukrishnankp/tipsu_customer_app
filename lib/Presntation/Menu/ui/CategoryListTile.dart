import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';

import '../../../Domain/model/get_category_entity.dart';
import '../../../app constant/ColorConstants.dart';
class CategoryListTile extends StatefulWidget {
  final GetCategoryCategorylist entity;
   CategoryListTile({Key? key, required this.entity}) : super(key: key);

  @override
  State<CategoryListTile> createState() => _CategoryListTileState();
}

class _CategoryListTileState extends State<CategoryListTile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 1.h, right: 1.h, top: 0.5.h),
      child: Container(
        width: 7.h,
        child: Column(
          children: [
            CircleAvatar(
              radius: 3.5.h,
              backgroundColor: ColorConstants.darkGery,
              child:ClipOval(
                child: CachedNetworkImage(
                  fit: BoxFit.fill,
                  width: 100,
                  height: 100,
                  imageUrl:ApiConstant.BASE_URL+ widget.entity!.imageurl.toString(),
                  errorWidget: (context, url, error) {
                   return CircleAvatar(
                     backgroundColor: ColorConstants.darkGery,
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 0.3.h,),
            Text(
              widget.entity!.intrestname.toString(),
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: GoogleFonts.ptSansCaption(
                textStyle: TextStyle(
                  fontSize: 9.sp,
                  color: ColorConstants.secondaryColorLight
                )
              ),
            )
          ],
        ),
      ),
    );
  }
}
