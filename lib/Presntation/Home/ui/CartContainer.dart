import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../app constant/ColorConstants.dart';
import '../../Cart/ui/Cart.dart';
class CartContainer extends ConsumerWidget {
   CartContainer({Key? key}) : super(key: key);
  DateTime? currentBackPressTime;


  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return WillPopScope(
      onWillPop: (){
        DateTime now = DateTime.now();
        if (currentBackPressTime == null ||
            now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
          currentBackPressTime = now;
          // CustomSnackbar().InfoSnackBar('Exit', 'Press Back Again To Exit');
          return Future.value(false);
        }
        SystemNavigator.pop();
        return Future.value(true);
      },
      child: Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        body: ref.read(userDataProvider.notifier).state.logindetails!.type=="Restaurant"?Container(
          child: Center(
            child: Text(
              "Restaurant have no access to cart",
              style: GoogleFonts.ptSansCaption(
                textStyle: TextStyle(
                  color: ColorConstants.secondaryColorLight,
                  fontSize: 14.sp
                )
              ),
            ),
          ),
        ):Cart()
      ),
    );
  }
}
