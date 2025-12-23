import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../Domain/model/get_post_home_entity.dart';
import '../Helper/MathHelper.dart';
import '../Helper/color_filter_helper.dart';
import '../app constant/ApiConstant.dart';
import '../app constant/ColorConstants.dart';
import '../utils/MathFn.dart';


class FeedTileThumbnail extends StatefulHookConsumerWidget {
  final String imgUrl;
  final GetPostHomePostlist entity;
  final int index;
  const FeedTileThumbnail({Key? key, required this.imgUrl, required this.entity, required this.index}) : super(key: key);

  @override
  ConsumerState<FeedTileThumbnail> createState() => _FeedTileThumbnailState();
}

class _FeedTileThumbnailState extends ConsumerState<FeedTileThumbnail> {


  late Size imageSize = const Size(0.00, 0.00);
  List<double> filterList=[];
  List<Map<String,List<double>>> filterMap=[];
  ColorFilterHelper? colorFilterHelper;
  List filterName=[];



  @override
  void initState() {
    super.initState();
    colorFilterHelper=ColorFilterHelper();
    colorFilterHelper!.loadFilterList();
    colorFilterHelper!.loadFilterMap();
    filterMap=colorFilterHelper!.filterListMap;
    if(filterMap.length!=0){
      for(int i=0;i<filterMap.length;i++){
        String result = filterMap[i].keys.toString().replaceAll(RegExp('[^A-Za-z0-9]'), '');
        print("filtertype"+result.toString());
        if(result==widget.entity.videofilter.toString()){
          print("filtername"+widget.entity.videofilter.toString());
          filterList=filterMap[i][result]!;
        }
      }
    }
    // _getImageDimension();
  }
  // void _getImageDimension() {
  //   Image image = Image.network(widget.imgUrl);
  //   image.image.resolve(const ImageConfiguration()).addListener(
  //     ImageStreamListener(
  //           (ImageInfo image, bool synchronousCall) {
  //         var myImage = image.image;
  //         setState(() {
  //           imageSize =
  //               Size(myImage.width.toDouble(), myImage.height.toDouble());
  //           print("width"+myImage.width.toDouble().toString());
  //         });
  //       },
  //     ),
  //   );
  // }


  @override
  Widget build(BuildContext context) {
    return Container(
      height:  widget.index%2==0?30.h:40.h,
      child: Stack(
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.matrix(filterList),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child:
              Center(
                child: CachedNetworkImage(
                  errorWidget: (context, url, error) {
                   return Container(
                      child: Container(
                        height: 25.h,
                        width: double.infinity,
                        // color: Colors.black,
                      ),
                    );
                  },
                  fit: BoxFit.cover,
                  width: double.infinity,
                    height: double.infinity,
                  imageUrl:ApiConstant.BASE_URL+ widget.imgUrl,
                  placeholder: (context, url) => Container(
                    height: 50.h,
                    width: double.infinity,
                    color: Colors.black,
                  )
                ),
              ),
              // Image.network(
              //   widget.imgUrl,
              //   // width: imageSize.width,
              //   // height: imageSize.height,
              //   fit: BoxFit.cover,
              // ),
            ),
          ),
          // Positioned(
          //     bottom: 0.0.h,
          //     child: Container(
          //         decoration: BoxDecoration(
          //             color: ColorConstants.primaryColorDark,
          //             borderRadius: BorderRadius.only(
          //                 topRight: Radius.circular(1.h),
          //                 bottomRight: Radius.circular(1.h))),
          //         child: Padding(
          //           padding: EdgeInsets.only(
          //               left: 0.5.h, right: 0.5.h, top: 0.2.h, bottom: 0.2.h),
          //           child: Row(
          //             children: [
          //               Text('₹',style:  TextStyle(color: Colors.white,fontWeight: FontWeight.w400),),
          //               Text(
          //                 widget.entity.price.toString(),
          //                 style: GoogleFonts.ptSansCaption(
          //                   textStyle: TextStyle(color: Colors.white,fontWeight: FontWeight.w400)
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ))),
          Positioned(
            right: 0,
            bottom: 4.h,
            child: Container(
                decoration: BoxDecoration(
                    // color: ColorConstants.secondaryColorLight,
                    // color: Colors.grey.withOpacity(0.8),
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(2.h),topLeft: Radius.circular(2.h))),
                child: Row(
                  children: [
                    Container(
                      height: 2.4.h,
                      decoration: BoxDecoration(
                        color: ColorConstants.geryMenu,
                      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(3.h),topLeft: Radius.circular(3.h))

                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 0.5.h,top: 0.5.h,bottom: 0.5.h),
                            child: Text('₹',
                            style: TextStyle(color: Colors.green,fontWeight: FontWeight.w400,fontSize: 9.sp),),
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 0.5.h),
                            child: Text(
                              MathHelper().getPercentageAmount(double.parse(widget.entity.price.toString()), ref),
                              style: GoogleFonts.ptSansCaption(
                                  textStyle: TextStyle(color: ColorConstants.primaryColorDark,fontWeight: FontWeight.w400,fontSize: 9.sp)
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 2.4.h,
                      decoration: BoxDecoration(
                        color: ColorConstants.secondaryColorLight
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 0.5.h,right: 0.5.h,top: 0.2.h,bottom: 0.2.h),
                            child: Icon(Icons.restaurant_menu,color: ColorConstants.primaryColorDark,size: 2.h,),
                          ),
                          Text(
                              widget.entity.foodname.toString().length > 10 ? widget.entity.foodname.toString().substring(0, 10)+'...' : widget.entity.foodname.toString(),
                           // widget.entity.foodname.toString()+"aaaaaaaaaaaaaaaaaaaaaa sssssssssssssss",
                            overflow: widget.entity.foodname.toString().length>12?TextOverflow.ellipsis:TextOverflow.visible,
                            style: GoogleFonts.ptSansCaption(
                              textStyle: TextStyle(color: ColorConstants.primaryColorDark,fontWeight: FontWeight.w400,
                              fontSize: 9.sp)
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
          )
        ],
      ),
    );
  }


}
