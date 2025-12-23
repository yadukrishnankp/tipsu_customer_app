import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/chat/ui/ChatList.dart';
import 'package:tipsu_user_app/Presntation/widgets/MessageText.dart';

import '../../../app constant/ColorConstants.dart';
import '../../AppHome/ui/AppHome.dart';
import '../state/NotificationState.dart';
import 'NotificationList.dart';
import 'NotificationTile.dart';

class Notifications extends StatefulHookConsumerWidget {
  const Notifications({Key? key}) : super(key: key);

  @override
  ConsumerState<Notifications> createState() => _NotificationsState();
}


class _NotificationsState extends ConsumerState<Notifications> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(notificationCountProvider.notifier).state=0;
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            // The flexible app bar with the tabs
            SliverAppBar(
              backgroundColor: ColorConstants.primaryColorDark,
              centerTitle: true,
              leading: InkWell(
                  onTap:() {
                    Get.back();
                  },child: Icon(Icons.arrow_back_ios_new,color: ColorConstants.secondaryColorLight,)),
              title: Text(
                '',
                style: GoogleFonts.ptSansCaption(
                    color: ColorConstants.secondaryColorLight),
              ),
              // expandedHeight: 200,
              pinned: true,
              forceElevated: innerBoxIsScrolled,
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(40),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TabBar(
                    indicatorColor: ColorConstants.secondaryColorLight,
                    dividerColor: Colors.black,
                    indicatorWeight: 1,
                    isScrollable:true,
                    // indicatorPadding: EdgeInsets.only(left: 2.h, right: 2.h),
                    labelStyle: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight),
                    tabs: [
                      Tab(
                        text: "Messages",
                      ),
                      Tab(
                        text: "Notifications",
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
          // The content of each tab
          body: Scaffold(
            backgroundColor: ColorConstants.primaryColorDark,
            body: TabBarView(
              children: [
                ChatList(),
                NotificationList()
              ],
            ),
          )),
    );
  }
}
