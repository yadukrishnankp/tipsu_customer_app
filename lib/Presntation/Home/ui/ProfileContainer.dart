import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../UserProfile/ui/RestaurantProfile.dart';
import '../../UserProfile/ui/UserProfileScreen.dart';
class ProfileContainer extends ConsumerWidget {
   ProfileContainer({Key? key}) : super(key: key);
  DateTime? currentBackPressTime;

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return WillPopScope(
      onWillPop:() {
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
        body: ref.read(userDataProvider.notifier).state.logindetails!.type=="Restaurant"?RestaurantProfile():UserProfileScreen()
      ),
    );
  }
}
