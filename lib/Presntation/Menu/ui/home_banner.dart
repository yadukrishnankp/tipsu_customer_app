import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../app constant/ColorConstants.dart';
import '../state/home_banner_state.dart';

class HomeBanner extends StatefulHookConsumerWidget {
  const HomeBanner({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends ConsumerState<HomeBanner> {
  @override
  Widget build(BuildContext context) {
    final  currentIndex=useState(0);
    return Consumer(builder: (context, ref, child) {
      HomeBannerState state=ref.watch(homeBannerProvider);
      if(state is HomeBannerResults){
        return Column(
          children: [
            // Container(
            //   margin: EdgeInsets.only(left: 2.h),
            //   child: Align(
            //     alignment: Alignment.centerLeft,
            //     child: Text('',
            //         style: GoogleFonts.ptSansCaption(
            //           textStyle: TextStyle(
            //               fontWeight: FontWeight.w400,
            //               fontSize: 14.sp,
            //               color: ColorConstants.secondaryColorLight),
            //         )),
            //   ),
            // ),
            Container(
              height: 27.h,
              color: ColorConstants.primaryColorDark,
              margin: EdgeInsets.only(left: 1.h,right: 1.h,),
              child: CarouselSlider(
                  options: CarouselOptions(
                      autoPlay: true,
                      pageSnapping: true,
                      viewportFraction: 2,
                      enlargeCenterPage: true,
                      enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                      animateToClosest: true,
                      autoPlayCurve: Curves.easeInOutCirc,
                      onPageChanged:(index,page){
                        currentIndex.value=index;
                      },

                      height: 400.0),
                  items: state.itemList
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 2.h),
              child: AnimatedSmoothIndicator(
                  activeIndex: currentIndex.value,
                  // controller: controller,  // PageController
                  count:  state.itemList.length,
                  effect:  ExpandingDotsEffect(
                      dotHeight: 0.5.h,
                      dotWidth: 0.5.h,
                      dotColor: ColorConstants.secondaryColorLight,
                      activeDotColor: ColorConstants.secondaryColorLight
                  ),  // your preferred effect
                  onDotClicked: (index){

                  }
              ),
            )
          ],
        );
      }
      if(state is HomeBannerLoading || state is HomeBannerInitial){
        return Container();
      }
      return Container();
    });
  }
}
