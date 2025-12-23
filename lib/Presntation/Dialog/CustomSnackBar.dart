
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:tipsu_user_app/app%20constant/StringConstants.dart';

import '../../main.dart';

class CustomSnackBar{


   apiErrorSnackBar(BuildContext context) {
    final snackBar = SnackBar(
      content: Container(height: 3.h,
          child: Align(
              alignment:Alignment.centerLeft,
              child: Text(StringConstants.ApiErrorMessage))),
      backgroundColor: ColorConstants.darkGery,
      behavior: SnackBarBehavior.fixed,
      elevation: 2.h,
      showCloseIcon: true,
      closeIconColor: Colors.white,
      dismissDirection: DismissDirection.horizontal,
      clipBehavior: Clip.antiAlias,
      duration: Duration(minutes: 5),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
   successSnackBar(BuildContext context,String title) {
    final snackBar = SnackBar(
      content: Container(
        height: 3.h,
          child: Align(
            alignment: Alignment.centerLeft,
              child: Text(title+" "+StringConstants.SuccessMessage))),
      backgroundColor: ColorConstants.darkGery,
      behavior: SnackBarBehavior.fixed,
      elevation: 2.h,
      dismissDirection: DismissDirection.horizontal,
      clipBehavior: Clip.antiAlias,
      duration: Duration(seconds: 5),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
   messageSnackBar(BuildContext context,String title) {
    final snackBar = SnackBar(
      content: Container(
          height: 3.h,
          child: Align(
              alignment:Alignment.centerLeft,
              child: Text(title))),
      backgroundColor: ColorConstants.darkGery,
      behavior: SnackBarBehavior.fixed,
      elevation: 2.h,
      showCloseIcon: false,
      closeIconColor: Colors.white,
      dismissDirection: DismissDirection.horizontal,
      clipBehavior: Clip.antiAlias,
      duration: Duration(seconds: 2),
    );
    // scaffoldMessengerKey.currentState?.showSnackBar(snackBar);
    if(context!=null){
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }

  }

   errorMessageSnackBar(BuildContext context,String title) {
     final snackBar = SnackBar(
       content: Container(
           height: 3.h,
           child: Align(
               alignment:Alignment.centerLeft,
               child: Text(title))),
       backgroundColor: ColorConstants.darkGery,
       behavior: SnackBarBehavior.fixed,
       elevation: 2.h,
       showCloseIcon: true,
       closeIconColor: Colors.white,
       dismissDirection: DismissDirection.horizontal,
       clipBehavior: Clip.antiAlias,
       duration: Duration(minutes: 5),
     );
     if(context!=null){
       ScaffoldMessenger.of(context).showSnackBar(snackBar);
     }

   }



}