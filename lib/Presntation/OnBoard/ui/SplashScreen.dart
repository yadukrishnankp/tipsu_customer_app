import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Helper/date_time_helper.dart';
import 'package:tipsu_user_app/app constant/ColorConstants.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Config/ConnectivityStatusNotifier.dart';
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  SplashScreenController _controller=SplashScreenController();

  @override
  void initState() {
    // TODO: implement initState
    _controller.getCommision(ref).then((value) => _controller.checkUserInfo(ref));

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.tipsuGreen,
      body: Container(
        child: Center(
          child: Image.asset('Assets/tipsulogonew.jpg')
        ),
      ),
    );
  }
}
