import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../Domain/model/search_results_entity.dart';
import '../app constant/ApiConstant.dart';
import '../app constant/ColorConstants.dart';
class RestaurantProfileTile extends StatefulWidget {
  final SearchResultsRestlist entity;
  const RestaurantProfileTile({Key? key, required this.entity}) : super(key: key);

  @override
  State<RestaurantProfileTile> createState() => _RestaurantProfileTileState();
}

class _RestaurantProfileTileState extends State<RestaurantProfileTile> {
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
    return Container(
      color: ColorConstants.primaryColorDark,
      child: ListTile(
        title: Text(widget.entity.name.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
        trailing:
        Container(
            height: 3.h,
              width: 3.h,
              child:veg==true? Image.asset('Assets/veg.png',):Image.asset('Assets/nonveg.png',)),

        subtitle: Text(widget.entity.username.toString(),style: GoogleFonts.ptSansCaption(color: Colors.grey)),
        leading: CircleAvatar(
          backgroundColor: Colors.grey,
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: ApiConstant.BASE_URL+widget.entity.img.toString() ,
              height: 100,
              width: 100,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) {
                return Icon(Icons.person,color: ColorConstants.primaryColorDark,
                  size: 4.h,);
              },
            ),
          ),
          radius: 3.h,
        ),
      ),
    );
  }
}
