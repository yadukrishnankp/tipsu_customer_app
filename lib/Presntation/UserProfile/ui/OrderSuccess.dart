import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ColorConstants.dart';

class OrderSuccess extends StatelessWidget {
  const OrderSuccess({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   elevation: 0,
      backgroundColor: ColorConstants.appThemeColorRed,
      // ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              Container(
                height: 35.h,
                color: ColorConstants.appThemeColorRed,
              ),
              Container(
                color: ColorConstants.appThemeColorRed,
                child: Padding(
                  padding: EdgeInsets.only(left: 1.h, right: 1.h),
                  child: Container(
                    height: 37.h,
                    width: double.infinity,
                    // color: Colors.white,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(4.h),
                        ),
                        color: Colors.white),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 12.h),
                          child: Center(
                              child: Text(
                            'your order has been placed',
                            style: TextStyle(
                                fontWeight: FontWeight.w900, fontSize: 18.sp),
                          )),
                        ),
                        Padding(
                          padding:EdgeInsets.only(left: 7.h,right: 7.h,top: 2.h,bottom: 1.h),
                          child: Text(
                            'Sit back and relax  as your  yummy food is on it’s way !',
                            style: TextStyle(
                          fontSize: 16.sp,
                          color: Color(0xFFC4C4C4),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Container(
                          height: 11.h,
                          width: 11.h,
                          child: Image(
                            image: AssetImage(
                              'Assets/tick.png',
                            ),
                            fit: BoxFit.fitHeight,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 21.h,
            height: 24.h,
            child: Container(
                height: 80.h,
                width: 30.h,
                child: Image(
                  image: AssetImage(
                    'Assets/OrderCheff.png',
                  ),
                  fit: BoxFit.fitHeight,
                )),
          ),
        ],
      ),
    );
  }
}
