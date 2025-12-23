import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(
              right: 12,
              top: 1.5.h,
              bottom: 1.5.h,
            ),
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Color(0xFF960019),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(1.h),
                  )),
              icon: Icon(Icons.person_add_alt,size: 12.sp,), label:Text(
              "Follow",
              style: TextStyle(fontSize: 10.sp),
            ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(2.5.h),
                    bottomLeft: Radius.circular(2.5.h),
                  ),
                  color: Color(0xFFF5F5F5),
                ),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(2.5.h),
                            bottomLeft: Radius.circular(2.5.h),
                          ),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(2, 2),
                              blurRadius: 12,
                              color: Color.fromRGBO(0, 0, 0, 0.13),
                            )
                          ],
                          color: Colors.white),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              height: 12.5.h,
                              width: 12.5.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey,
                              ),
                              child: Image.asset(
                                "lib/Assets/Ellipse 8.png",
                                fit: BoxFit.fill,
                              )),
                          SizedBox(
                            height: 1.h,
                          ),
                          Text(
                            "Anna john",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF960019),
                            ),
                          ),
                          SizedBox(
                            height: 1.3.h,
                          ),
                          SizedBox(
                            height: 3.h,
                            child: ElevatedButton(
                              onPressed: () {},
                              child: Text(
                                "Msseges",
                                style: TextStyle(fontSize: 10.sp),
                              ),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF960019),
                                  // background
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(1.h),
                                  )),
                            ),
                          ),
                          SizedBox(
                            height: 1.3.h,
                          ),
                          Padding(
                              padding: EdgeInsets.only(left: 3.h, right: 3.h),
                              child: Text(
                                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.  etiman rotali scasai woli",
                                style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 9.sp,
                                      letterSpacing: 0.5,
                                      height: .18.h),
                                ),
                              )),
                          SizedBox(
                            height: 2.h,
                          ),
                          Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      "Post",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp),
                                    ),
                                    Text(
                                      '8',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp),
                                    )
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      "Followers",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp),
                                    ),
                                    Text(
                                      '165',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp),
                                    )
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      "Following",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp),
                                    ),
                                    Text(
                                      '298',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    // PostGridView(),
                  ],
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Padding(
                padding: EdgeInsets.only(top: 1.h, right: .3.h),
                child: GridView.count(
                    crossAxisCount: 3,
                    childAspectRatio: 0.8,
                    //.68 if it is vedio for tipsu
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      for (int i = 2; i < 11; i++)
                        Padding(
                          padding: EdgeInsets.only(left: .3.h, bottom: .3.h),
                          child: Container(
                              child: Image.asset(
                            "lib/Assets/Rectangle 8$i.jpg",
                            fit: BoxFit.fill,
                          )),
                        )
                    ]),
              )
            ],
          ),
        ),
      ),
    );
  }
}
