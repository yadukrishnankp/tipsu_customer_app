import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../Domain/model/search_results_entity.dart';
import '../app constant/ApiConstant.dart';
import '../app constant/ColorConstants.dart';

class FoodListTile extends StatefulWidget {
  final SearchResultsFoodlist entity;
  const FoodListTile({Key? key, required this.entity}) : super(key: key);

  @override
  State<FoodListTile> createState() => _FoodListTileState();
}

class _FoodListTileState extends State<FoodListTile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorConstants.primaryColorDark,
      child: ListTile(
        title: Text(widget.entity.foodname.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
        trailing:

        RichText(text: TextSpan(children: [
          TextSpan(text:"₹ ",style: TextStyle(color: Colors.grey),),
          TextSpan(text:widget.entity.price.toString(),style: GoogleFonts.ptSansCaption(color: Colors.green),)
        ]),

        ),

        subtitle: Text(widget.entity.profilename.toString(),style: GoogleFonts.ptSansCaption(color: Colors.grey)),
        leading: Container(
          height: 7.h,
          width: 7.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2.h),
            color: Colors.grey,
          ),
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: ApiConstant.BASE_URL+widget.entity.imageurl.toString(),
              height: 100,
              width: 100,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) {
                return Icon(Icons.fastfood_outlined,color: ColorConstants.primaryColorDark,
                  size: 4.h,);
              },
            ),
          ),
        ),
      ),
    );
  }
}
