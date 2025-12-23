import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Data/Remote/firebase/FirebaseAuthRepository.dart';
import 'package:tipsu_user_app/Domain/model/NotificationCountModel.dart';
import 'package:tipsu_user_app/Presntation/AppHome/ui/AppHome.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/HomeContainer.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/feed/HomeFeed.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/ui/GoogleMapScreen.dart';
import 'package:tipsu_user_app/Presntation/Home/controller/HomeController.dart';
import 'package:tipsu_user_app/Presntation/Home/state/FetchLocationState.dart';
import 'package:get/get.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../OnBoard/controller/SplashScreenController.dart';
import '../../chat/controller/NotifiactionController.dart';
import '../../chat/ui/ChatList.dart';
import '../../chat/ui/Notification.dart';

class Home extends ConsumerWidget {
  Home({Key? key}) : super(key: key);
  HomeController _controller = HomeController();
  DateTime? currentBackPressTime;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return WillPopScope(
      onWillPop: () {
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
        appBar: AppBar(
            elevation: 0,
            actions: [
              InkWell(
                onTap: () {
                  FirebaseAuthRepository.updateNotificationDoc(ref, 0, ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString());
                  Get.to(Notifications());
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 1.h, right: 2.h),
                  child: Stack(
                    children: [
                      Center(
                        child: Transform.rotate(
                            angle: -math.pi / 4,
                            child: Icon(
                              Icons.send,
                              color: ColorConstants.secondaryColorLight,
                              size: 2.5.h,
                            )),
                      ),
                      StreamBuilder(
                        stream: FirebaseAuthRepository.getNotificationCount(ref),
                        builder: (context, snapshot) {
                        if(snapshot.hasData){
                          if(snapshot.data!.docs.length!=0){
                            List<NotificationCountModel> mList=snapshot.data!.docs.map((e) => NotificationCountModel.fromJson(e.data())).toList() ??[];
                            if(mList[0].count!=0){
                              return  Positioned(
                                right: 0.3.h,
                                top: 1.2.h,
                                child: CircleAvatar(
                                  radius: 1.h,
                                  child: Center(
                                    child: Text(mList[0].count.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight,
                                        fontSize: 8.sp),),
                                  ),),
                              );
                            }
                            else{
                              return SizedBox();
                            }

                          }

                        }
                        return SizedBox();

                        },)

                    ],
                  ),
                ),
              ),
            ],
            flexibleSpace: Container(
              height: 22.h,
              color: ColorConstants.primaryColorDark,
            ),
            automaticallyImplyLeading: false,
            centerTitle: false,
            // leadingWidth: 70.w,
            // leading: Icon(
            //   CupertinoIcons.location_solid,
            //   color: ColorConstants.secondaryColorLight,
            // ),
            title: Padding(
              padding: EdgeInsets.only(left: 0),
              child: Consumer(
                builder: (context, ref, child) {
                  FetchLocationState state = ref.watch(locationProvider);
                  if (state is FetchLocationResult) {
                    return Row(
                      children: [
                        Container(
                          child: Padding(
                            padding: EdgeInsets.only(left: 0.5.h, right: 0.5.h),
                            child: Icon(
                              CupertinoIcons.location_solid,
                              color: ColorConstants.secondaryColorLight,
                            ),
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Get.to(GoogleMapScreen());
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  ref
                                      .watch(locationProvider.notifier)
                                      .locality![0]
                                      .toString(),
                                  style: GoogleFonts.ptSansCaption(
                                      textStyle: TextStyle(
                                          color: ColorConstants
                                              .secondaryColorLight,
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w700)),
                                ),
                                Container(
                                  child: Text(
                                    ref
                                            .watch(locationProvider.notifier)
                                            .street![0]
                                            .toString() +
                                        "," +
                                        ref
                                            .watch(locationProvider.notifier)
                                            .street![0]
                                            .toString(),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: GoogleFonts.ptSansCaption(
                                        textStyle: TextStyle(
                                            color: ColorConstants
                                                .secondaryColorLight,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w400)),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  } else if (state is FetchLocationInitial) {
                    return Row(
                      children: [
                        Icon(
                          CupertinoIcons.location_solid,
                          color: ColorConstants.secondaryColorLight,
                        ),
                        InkWell(
                          onTap: () {
                            ref
                                .read(locationProvider.notifier)
                                .getCurrentPosition();
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'location',
                                style: GoogleFonts.ptSansCaption(
                                    textStyle: TextStyle(
                                        color:
                                            ColorConstants.secondaryColorLight,
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w700)),
                              ),
                              Text(
                                'city',
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.ptSansCaption(
                                    textStyle: TextStyle(
                                        color:
                                            ColorConstants.secondaryColorLight,
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w400)),
                              )
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Icon(
                        CupertinoIcons.location_solid,
                        color: ColorConstants.secondaryColorLight,
                      ),
                      InkWell(
                        onTap: () {
                          ref
                              .read(locationProvider.notifier)
                              .getCurrentPosition();
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'location',
                              style: GoogleFonts.ptSansCaption(
                                  textStyle: TextStyle(
                                      color: ColorConstants.secondaryColorLight,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w700)),
                            ),
                            Text(
                              'city',
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.ptSansCaption(
                                  textStyle: TextStyle(
                                      color: ColorConstants.secondaryColorLight,
                                      fontSize: 9.sp,
                                      fontWeight: FontWeight.w400)),
                            )
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            )),
        body: Stack(
          children: [
            HomeContainer(),
          ],
        ),
      ),
    );
  }
}
