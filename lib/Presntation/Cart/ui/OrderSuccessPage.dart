import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/HomePage.dart';

import '../../../app constant/ColorConstants.dart';
import '../state/GetCartState.dart';

class OrderSuccessPage extends ConsumerWidget {
  const OrderSuccessPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      body: Container(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('Assets/ordersuccess.png'),
              Padding(
                padding: EdgeInsets.only(top: 2.h),
                child: Text(
                  'Order Successfull', style: GoogleFonts.ptSansCaption(
                    textStyle: TextStyle(
                        color: ColorConstants.secondaryColorLight,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp
                    )
                ),),
              ),
              Container(
                  margin: EdgeInsets.only(top: 3.h),
                  // width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ref.read(getcartProvider.notifier).getCart();
                      Get.offAll(HomePage());
                    },
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 3.h,
                        right: 3.h,
                      ),
                      child: Text(
                        "Go To Home",
                        style: GoogleFonts.ptSansCaption(
                            textStyle: TextStyle(color: ColorConstants
                                .primaryColorDark, fontSize: 13.sp)
                        ),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: ColorConstants.secondaryColorLight,
                        shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(4.h)),
                        textStyle:
                        TextStyle(fontSize: 10.sp,
                            color: ColorConstants.primaryColorDark,
                            fontWeight: FontWeight.bold)),
                  ))

            ],
          ),
        ),
      ),
    );
  }
}
