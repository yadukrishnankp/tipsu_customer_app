import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/feed/HomeFeed.dart';
import 'package:tipsu_user_app/Presntation/Menu/ui/HomeMeun.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:google_fonts/google_fonts.dart';

final feedTabIndicatorColorProvider = StateProvider.autoDispose
<Color>((ref) {
  return ColorConstants.secondaryColorLight;
});
final menuTabIndicatorColorProvider = StateProvider.autoDispose<Color>((ref) {
  return ColorConstants.primaryColorDark;
});

class HomeContainer extends ConsumerStatefulWidget {
  HomeContainer({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeContainer> createState() => _HomeContainerState();
}

class _HomeContainerState extends ConsumerState<HomeContainer>
    with TickerProviderStateMixin {
  List<Widget> pageList = [HomeFeed(), HomeMeun()];
  int _currentPage = 0;
  late TabController controller;
  DateTime? currentBackPressTime;
  bool _swipeIsInProgress = false;
  bool _tapIsBeingExecuted = false;
  int _selectedIndex = 1;
  int _prevIndex = 1;

  @override
  void initState() {
    // TODO: implement initState
    this.controller = TabController(length: 2, vsync: this);
    this.controller.animation?.addListener(() {
      if (!_tapIsBeingExecuted &&
          !_swipeIsInProgress &&
          (controller.offset >= 0.5 || controller.offset <= -0.5)) {
        // detects if a swipe is being executed. limits set to 0.5 and -0.5 to make sure the swipe gesture triggered
        print("swipe  detected");
        int newIndex = controller.offset > 0 ? controller.index + 1 : controller.index - 1;
        _swipeIsInProgress = true;
        _prevIndex = _selectedIndex;
        setState(() {
          _selectedIndex = newIndex;
        });
        if (_selectedIndex == 0) {
          ref.read(feedTabIndicatorColorProvider.notifier).state =
              ColorConstants.secondaryColorLight;
          ref.read(menuTabIndicatorColorProvider.notifier).state =
              ColorConstants.primaryColorDark;
        } else if (_selectedIndex == 1) {
          ref.read(feedTabIndicatorColorProvider.notifier).state =
              ColorConstants.primaryColorDark;
          ref.read(menuTabIndicatorColorProvider.notifier).state =
              ColorConstants.secondaryColorLight;
        }

      } else {
        if (!_tapIsBeingExecuted &&
            _swipeIsInProgress &&
            ((controller.offset < 0.5 && controller.offset > 0) ||
                (controller.offset > -0.5 && controller.offset < 0))) {
          // detects if a swipe is being reversed. the
          print("swipe reverse detected");
          // int newIndex = controller.offset > 0 ? controller.index + 1 : controller.index - 1;
          _swipeIsInProgress = false;
          setState(() {
            _selectedIndex = _prevIndex;
          });
          // if (_selectedIndex == 0) {
          //   ref.read(feedTabIndicatorColorProvider.notifier).state =
          //       ColorConstants.secondaryColorLight;
          //   ref.read(menuTabIndicatorColorProvider.notifier).state =
          //       ColorConstants.primaryColorDark;
          // } else if (_selectedIndex == 1) {
          //   ref.read(feedTabIndicatorColorProvider.notifier).state =
          //       ColorConstants.primaryColorDark;
          //   ref.read(menuTabIndicatorColorProvider.notifier).state =
          //       ColorConstants.secondaryColorLight;
          // }
        }
      }

      if (this.controller.indexIsChanging) {
      }
    });
    super.initState();


  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: ColorConstants.primaryColorDark,
            automaticallyImplyLeading: false,
            centerTitle: true,
            elevation: 0,
            toolbarHeight: 4.2.h,
            title: TabBar(
              controller: this.controller,
              isScrollable: false,
              onTap: (index) {
                print("tabindex" + index.toString());
                _swipeIsInProgress = true;

                setState(() {
                  _prevIndex = _selectedIndex;
                  _selectedIndex = index;

                });
                if (_selectedIndex == 0) {
                  ref.read(feedTabIndicatorColorProvider.notifier).state =
                      ColorConstants.secondaryColorLight;
                  ref.read(menuTabIndicatorColorProvider.notifier).state =
                      ColorConstants.primaryColorDark;
                } else if (_selectedIndex == 1) {
                  ref.read(feedTabIndicatorColorProvider.notifier).state =
                      ColorConstants.primaryColorDark;
                  ref.read(menuTabIndicatorColorProvider.notifier).state =
                      ColorConstants.secondaryColorLight;
                }
              },
              // isScrollable: true,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorColor: ColorConstants.primaryColorDark,
              indicatorWeight: 0.001,
              indicatorPadding: EdgeInsets.symmetric(horizontal: 3.h),
              // labelPadding: EdgeInsets.symmetric(horizontal: 3.h),
              tabs: [
                Tab(
                  iconMargin: EdgeInsets.only(right: 20.h),
                  child: Container(
                    // margin: EdgeInsets.only(left: 5.h),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              child: Text(
                                'Feed',
                                style: GoogleFonts.ptSansCaption(
                                  textStyle: TextStyle(
                                      fontSize: 15.sp,
                                      color: ColorConstants.secondaryColorLight,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                            Container(
                              height: 0.5.h,
                              width: 12.w,
                              decoration: BoxDecoration(
                                  color: ref.watch(feedTabIndicatorColorProvider),
                                  borderRadius: BorderRadius.circular(2.h)
                              ),

                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  // child: ,
                ),
                Tab(
                  child: Container(
                    // margin: EdgeInsets.only(left: 5.h),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              child: Text(
                                'Menu',
                                style: GoogleFonts.ptSansCaption(
                                  textStyle: TextStyle(
                                      fontSize: 15.sp,
                                      color:ColorConstants.secondaryColorLight,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                            Container(
                              height: 0.5.h,
                              width: 14.w,
                              decoration: BoxDecoration(
                                color: ref.watch(menuTabIndicatorColorProvider),
                                borderRadius: BorderRadius.circular(2.h)
                              ),
                              
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: TabBarView(
            // physics: NeverScrollableScrollPhysics(),
            controller: this.controller,
            children: [
              HomeFeed(),
              HomeMeun()
              // Container(
              //   color: ColorConstants.primaryColorDark,
              //   child: Center(
              //       child: Text(
              //     'Currently Not Available',
              //     style: GoogleFonts.ptSansCaption(
              //         textStyle: TextStyle(
              //             color: ColorConstants.secondaryColorLight,
              //             fontWeight: FontWeight.w700)),
              //   )),
              // )
            ],
          ),
        ));
    //   Scaffold(
    //   appBar: AppBar(
    //     centerTitle: false,
    //     toolbarHeight: 4.h,
    //     elevation: 0,
    //     backgroundColor: ColorConstants.primaryColorDark,
    //     leadingWidth: double.infinity,
    //     leading: Container(
    //       child: IntrinsicHeight(
    //         child: Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             InkWell(
    //               onTap: (){
    //                 setState(() {
    //                   _currentPage=0;
    //                 });
    //               },
    //               child: Text(
    //                 'Feed',
    //                 style: TextStyle(color: ColorConstants.secondaryColorLight,fontSize: 15.sp,fontWeight: FontWeight.w700),
    //               ),
    //             ),
    //             InkWell(
    //               onTap: (){
    //                 setState(() {
    //                   _currentPage=1;
    //                 });
    //               },
    //               child: Text(
    //                 'Menu',
    //                 style: TextStyle(color: ColorConstants.secondaryColorLight,fontSize: 15.sp,fontWeight: FontWeight.w700),
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   ),
    //   body: Container(
    //     child: IndexedStack(
    //       index: _currentPage,
    //       children: pageList,
    //     ),
    //   ),
    // );
  }
}
