import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';



class FollowingPage extends StatefulWidget {
  const FollowingPage({Key? key}) : super(key: key);

  @override
  _FollowingPageState createState() => _FollowingPageState();
}

class _FollowingPageState extends State<FollowingPage>
    with TickerProviderStateMixin {
  bool isFollowedByMe = false;
  Color white = Colors.white;
  Color black = ColorConstants.appThemeColorRed;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0, //optional, starts from 0, select the tab by default
      length: 2,
      child: Scaffold(
        appBar: TabBar(
            labelColor: ColorConstants.appThemeColorRed,
            //<-- selected text color
            unselectedLabelColor: Colors.black,
            // dividerColor:ColorConstants.appThemeColorRed ,
            indicatorColor: ColorConstants.appThemeColorRed,
            padding: EdgeInsets.only(top: 8.h),
            tabs: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Tab(
                    text: '3.6K',
                  ),
                  Text(' followers')
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Tab(
                    text: '176',
                  ),
                  Text(' following')
                ],
              )
            ]),
        body: TabBarView(children: [
          Column(children: [
            Column(
              children: [
                SizedBox(
                  height: 3.h,
                ),
                Container(
                  height: 4.h,
                  color: Colors.white,
                  child: Padding(
                    padding: EdgeInsets.only(left: 3.5.h, right: 3.5.h),
                    child: TextFormField(
                        style: TextStyle(fontSize: 10.sp, color: Colors.black),
                        decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.only(top: 0.1.h, bottom: 0.1.h),
                            prefixIcon: Icon(
                              CupertinoIcons.search,
                              color: Colors.black,
                              size: 2.h,
                            ),
                            hintText: 'Search here...',
                            hintStyle: TextStyle(fontSize: 10.sp),
                            filled: true,
                            fillColor: Color.fromRGBO(241, 241, 241, 0.84),

                            // Set border for enabled state (default)
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 0, color: Colors.white),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            // Set border for focused state
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 0, color: Colors.white),
                              borderRadius: BorderRadius.circular(5),
                            ))),
                  ),
                ),
                Container(
                  height: 3.h,
                  color: Colors.white,
                )
              ],
            ),
            // SizedBox(height: 3.h,),
            Expanded(
              child:
              Container(

                padding: EdgeInsets.only(
                  right: 1.h,
                  left: 1.h,
                ),
                color: Colors.white,
                height: double.infinity,
                width: double.infinity,
                child: ListView.builder(
                    itemCount: 3,
                    itemBuilder: (
                      BuildContext context,
                      int index,
                    ) {
                      return Container(
                        child: Padding(
                          padding: EdgeInsets.only(
                              bottom: 4.h, left: 2.h, right: 2.h),
                          child: Card(
                            elevation: 0,
                            child: Container(
                              color: Color.fromRGBO(235, 235, 235, 0.23),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(
                                        top: .5.h, bottom: .5.h, left: .5.h),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Container(
                                              width: 5.5.h,
                                              height: 5.5.h,
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                child: Image.asset(
                                                  "lib/Assets/Rectangle 85.jpg",
                                                  fit: BoxFit.fill,
                                                ),
                                              )),
                                          SizedBox(width: 1.h),
                                          Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text("David Jacob",
                                                    style: TextStyle(
                                                        color: ColorConstants
                                                            .appThemeColorRed,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                                SizedBox(
                                                  height: .5.h,
                                                ),
                                                Text("Dav",
                                                    style: TextStyle(
                                                        color:
                                                            Colors.grey[600])),
                                              ]),

                                          //   ],
                                          // ),
                                        ]),

                                    // ]
                                    //   )
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(right: 2.h),
                                    child: Container(
                                      height: 3.h,
                                      width: 10.h,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Color(0xffeeeeee)),
                                        borderRadius:
                                            BorderRadius.circular(1.h),
                                      ),
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: isFollowedByMe
                                              ? Colors.white
                                              : ColorConstants.appThemeColorRed,
                                          foregroundColor: Color(0xFF960019),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(1.h),
                                            side: BorderSide(
                                                color: ColorConstants
                                                    .appThemeColorRed),
                                          ),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            isFollowedByMe = !isFollowedByMe;
                                          });
                                        },
                                        child: Text(
                                            isFollowedByMe
                                                ? 'Unfollow'
                                                : 'Follow',
                                            style: TextStyle(
                                                color: isFollowedByMe
                                                    ? black
                                                    : white,
                                                fontSize: isFollowedByMe
                                                    ? 9.sp
                                                    : 9.sp)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ),
          ]),

          //following

          Column(children: [
            Column(
              children: [
                SizedBox(
                  height: 3.h,
                ),
                Container(
                  height: 4.h,
                  color: Colors.white,
                  child: Padding(
                    padding: EdgeInsets.only(left: 3.5.h, right: 3.5.h),
                    child: TextFormField(
                        style: TextStyle(fontSize: 10.sp, color: Colors.black),
                        decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.only(top: 0.1.h, bottom: 0.1.h),
                            prefixIcon: Icon(
                              CupertinoIcons.search,
                              color: Colors.black,
                              size: 2.h,
                            ),
                            hintText: 'Search here...',
                            hintStyle: TextStyle(fontSize: 10.sp),
                            filled: true,
                            fillColor: Color.fromRGBO(241, 241, 241, 0.84),

                            // Set border for enabled state (default)
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 0, color: Colors.white),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            // Set border for focused state
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 0, color: Colors.white),
                              borderRadius: BorderRadius.circular(5),
                            ))),
                  ),
                ),
                Container(
                  height: 3.h,
                  color: Colors.white,
                )
              ],
            ),
            // SizedBox(height: 3.h,),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(
                  right: 1.h,
                  left: 1.h,
                ),
                color: Colors.white,
                height: double.infinity,
                width: double.infinity,
                child: ListView.builder(
                    itemCount: 3,
                    itemBuilder: (
                      BuildContext context,
                      int index,
                    ) {
                      return Container(
                        child: Padding(
                          padding: EdgeInsets.only(
                              bottom: 4.h, left: 2.h, right: 2.h),
                          child: Card(
                            elevation: 0,
                            child: Container(
                              color: Color.fromRGBO(235, 235, 235, 0.23),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(
                                        top: .5.h, bottom: .5.h, left: .5.h),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Container(
                                              width: 5.5.h,
                                              height: 5.5.h,
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                child: Image.asset(
                                                  "lib/Assets/Rectangle 85.jpg",
                                                  fit: BoxFit.fill,
                                                ),
                                              )),
                                          SizedBox(width: 1.h),
                                          Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text("David Jacob",
                                                    style: TextStyle(
                                                        color: ColorConstants
                                                            .appThemeColorRed,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                                SizedBox(
                                                  height: .5.h,
                                                ),
                                                Text("Dav",
                                                    style: TextStyle(
                                                        color:
                                                            Colors.grey[600])),
                                              ]),

                                          //   ],
                                          // ),
                                        ]),

                                    // ]
                                    //   )
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(right: 2.h),
                                    child: Container(
                                      height: 3.h,
                                      width: 10.h,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Color(0xffeeeeee)),
                                        borderRadius:
                                            BorderRadius.circular(1.h),
                                      ),
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: isFollowedByMe
                                              ? Colors.white
                                              : ColorConstants.appThemeColorRed,
                                          foregroundColor: Color(0xFF960019),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(1.h),
                                            side: BorderSide(
                                                color: ColorConstants
                                                    .appThemeColorRed),
                                          ),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            isFollowedByMe = !isFollowedByMe;
                                          });
                                        },
                                        child: Text(
                                            isFollowedByMe
                                                ? 'Unfollow'
                                                : 'Follow',
                                            style: TextStyle(
                                                color: isFollowedByMe
                                                    ? black
                                                    : white,
                                                fontSize: isFollowedByMe
                                                    ? 9.sp
                                                    : 9.sp)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}
