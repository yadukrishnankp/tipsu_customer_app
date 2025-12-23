import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import 'app constant/ColorConstants.dart';

class ProductGridItem extends StatefulWidget {
  const ProductGridItem({Key? key}) : super(key: key);

  @override
  State<ProductGridItem> createState() => _ProductGridItemState();
}

class _ProductGridItemState extends State<ProductGridItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              // color: Colors.blue,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(1.h),topRight: Radius.circular(1.h)),
                    child: Image.network('https://c.ndtvimg.com/2022-04/fq5cs53_biryani-doubletree-by-hilton_625x300_12_April_22.jpg',
                      fit: BoxFit.fill,),
                  ),
                  Positioned(
                    left: 0.5.h,
                    top: 0.5.h,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(0.5.h)
                      ),
                        child: Padding(
                          padding: EdgeInsets.only(left: 0.5.h,right: 0.5.h),
                          child: Text('111 Rs',style: TextStyle(
                            color: Colors.white
                          ),),
                        )),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            flex:2,
            child: Container(
              color: Colors.deepOrangeAccent,
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(1.h),bottomRight:  Radius.circular(1.h)),
                color: ColorConstants.darkGery,
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 1.h,right: 1.h,bottom: 0.5.h),
                        child: Text('Biriyani ',
                          overflow: TextOverflow.ellipsis
                          ,style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp
                        ),),
                      )),
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 1.h,right: 1.h,bottom: 0.5.h),
                        child: Text('Biriyani ',
                          overflow: TextOverflow.ellipsis
                          ,style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp
                          ),),
                      )),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(0.5.h)
                    ),
                    margin: EdgeInsets.only(left: 3.5.h,right: 3.5.h,top: 1.h,bottom: 1.h),
                    child: Center(
                      child: Container(
                        margin: EdgeInsets.only(top: 0.2.h ,bottom: 0.2.h),
                        child: Row(
                          children: [
                            Expanded(
                                flex:1,
                                child: InkWell(
                                  onTap: (){

                                  },
                                    child: Icon(Icons.add))),
                            Expanded( flex:1,child: Text('0',textAlign: TextAlign.center,)),

                            Expanded(flex:1,child: Icon(Icons.add))
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
      margin: EdgeInsets.all(1.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(1.h),
          color: ColorConstants.darkGery,
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 5.0, // soften the shadow
              spreadRadius: 5.0, //extend the shadow
              offset: Offset(
                2.0, // Move to right 5  horizontally
                2.0, // Move to bottom 5 Vertically
              ),
            )
          ]
      ),
    );
  }
}
