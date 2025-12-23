import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';

import 'Domain/model/get_restaurant_menu_entity.dart';
import 'Presntation/RestaurentMenu/ui/RestaurentMenu.dart';
import 'app constant/ColorConstants.dart';
class HotelListTile extends StatefulWidget {
  final GetRestaurantMenuRestaurantlist entity;
   HotelListTile({Key? key, required this.entity}) : super(key: key);

  @override
  State<HotelListTile> createState() => _HotelListTileState();
}

class _HotelListTileState extends State<HotelListTile> {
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
      child: Container(
        margin: EdgeInsets.only(left: 2.h,right: 2.h),
        height: 18.h,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2.h),
                      child: CachedNetworkImage(
                        height: 100,
                        width: 100,
                        imageUrl:ApiConstant.BASE_URL+widget.entity.profileurl.toString() ,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Container(
                    child: Padding(
                      padding: EdgeInsets.only(left: 1.h),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.entity.profilename.toString(),
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight,
                            fontSize: 13.sp
                          ),),
                          SizedBox(height: 0.5.h,),
                          Text(widget.entity.city.toString(),
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 11.sp
                            ),)
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 1.h,),
            Divider(
              color: ColorConstants.secondaryColorLight,
            )
          ],
        ),
      ),
    );
    //   Padding(
    //   padding:  EdgeInsets.only(top: 1.h,bottom: 1.h),
    //   child: Container(
    //     child: Stack(
    //       alignment: AlignmentDirectional.bottomCenter,
    //       children: [
    //         InkWell(
    //           onTap: (){
    //             Navigator.push(context, MaterialPageRoute(builder:(context) =>RestaurentMenu()));
    //           },
    //           child: Container(
    //             width: double.infinity,
    //             height: 25.h,
    //               decoration: BoxDecoration(
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Colors.grey,
    //                       blurRadius: 10.0, // soften the shadow
    //                       spreadRadius: 5.0, //extend the shadow
    //                       offset: Offset(
    //                         5.0, // Move to right 5  horizontally
    //                         5.0, // Move to bottom 5 Vertically
    //                       ),
    //                     )
    //                   ]
    //               ),
    //               margin: EdgeInsets.only(left: 1.h,right: 1.h),
    //               child: ClipRRect(
    //                 borderRadius: BorderRadius.circular(20),
    //                   child: Image.network('https://www.shutterstock.com/image-vector/delicious-homemade-burger-chili-bbq-260nw-1804330342.jpg',
    //                   fit: BoxFit.cover,))),
    //         ),
    //         Container(
    //           height: 10.h,
    //           color: Colors.white,
    //           width: double.infinity,
    //           margin: EdgeInsets.only(left: 1.h,right: 1.h),
    //           child: ListTile(
    //             leading: CircleAvatar(
    //               backgroundImage: NetworkImage(
    //                   "https://img.freepik.com/free-photo/delicious-italian-food_1147-165.jpg?w=2000"),
    //               radius: 3.5.h,
    //             ),
    //             title: Text("paragon",style: (TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold)),),
    //             trailing: Text('OPEN',style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold,color: Colors.green),),
    //             subtitle: Row(
    //               children: [
    //                 Icon(Icons.fastfood_sharp,color: Colors.black,),
    //                 Padding(
    //                   padding:  EdgeInsets.only(left: 0.5.h),
    //                   child: Text('Chinees',style: TextStyle(fontSize: 12.sp),),
    //                 )
    //               ],
    //             ),
    //           ),
    //         )
    //       ],
    //     ),
    //   ),
    // );
  }
}
