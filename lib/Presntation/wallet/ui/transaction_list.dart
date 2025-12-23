import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

class TransactionList extends StatefulWidget {
  const TransactionList({Key? key}) : super(key: key);

  @override
  State<TransactionList> createState() => _TransactionListState();
}

class _TransactionListState extends State<TransactionList> {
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
                  leading: Icon(Icons.arrow_back_ios_new,color: ColorConstants.secondaryColorLight,),
                  title: Text(
                    'Transcations',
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
                        indicatorWeight: 1,
                        // isScrollable:true,
                        indicatorPadding: EdgeInsets.only(left: 2.h, right: 2.h),
                        labelStyle: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight),
                        tabs: [
                          Tab(
                            text: "Credit",
                          ),
                          Tab(
                            text: "Debit",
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
            body:
            TabBarView(
              children: [
                ListView.builder(
                    itemBuilder: (context, index) => ListTile(
                          title: Text(
                            "Added to wallet",
                            style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.geryMenu,
                                fontSize: 12.sp),
                          ),
                          trailing: Icon(
                            Icons.arrow_upward,
                            color: Colors.green,
                          ),
                          subtitle: Column(
                            children: [
                              SizedBox(
                                height: 0.5.h,
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: RichText(
                                    text: TextSpan(
                                        text: "₹ ",
                                        style: TextStyle(
                                            color: ColorConstants
                                                .secondaryColorLight,
                                            fontSize: 10.sp),
                                        children: [
                                      TextSpan(
                                          text: "15000",
                                          style: GoogleFonts.ptSansCaption(
                                              color: ColorConstants
                                                  .secondaryColorLight,
                                              fontSize: 10.sp))
                                    ])),
                              ),
                              SizedBox(
                                height: 0.2.h,
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: RichText(
                                    text: TextSpan(
                                        text: "₹ ",
                                        style: TextStyle(
                                            color: Colors.green,
                                            fontSize: 9.sp),
                                        children: [
                                      TextSpan(
                                          text: "150",
                                          style: GoogleFonts.ptSansCaption(
                                              color: Colors.green,
                                              fontSize: 9.sp))
                                    ])),
                              ),
                              SizedBox(
                                height: 1.h,
                              ),
                            ],
                          ),
                        )),
                ListView.builder(
                  itemBuilder: (context, index) => ListTile(
                    title: Text(
                      "Added to wallet",
                      style: GoogleFonts.ptSansCaption(
                          color: ColorConstants.geryMenu, fontSize: 12.sp),
                    ),
                    trailing: Icon(
                      Icons.arrow_upward,
                      color: Colors.green,
                    ),
                    subtitle: Column(
                      children: [
                        SizedBox(
                          height: 0.5.h,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: RichText(
                              text: TextSpan(
                                  text: "₹ ",
                                  style: TextStyle(
                                      color: ColorConstants.secondaryColorLight,
                                      fontSize: 10.sp),
                                  children: [
                                TextSpan(
                                    text: "15000",
                                    style: GoogleFonts.ptSansCaption(
                                        color:
                                            ColorConstants.secondaryColorLight,
                                        fontSize: 10.sp))
                              ])),
                        ),
                        SizedBox(
                          height: 0.2.h,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: RichText(
                              text: TextSpan(
                                  text: "₹ ",
                                  style: TextStyle(
                                      color: Colors.green, fontSize: 9.sp),
                                  children: [
                                TextSpan(
                                    text: "150",
                                    style: GoogleFonts.ptSansCaption(
                                        color: Colors.green, fontSize: 9.sp))
                              ])),
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
