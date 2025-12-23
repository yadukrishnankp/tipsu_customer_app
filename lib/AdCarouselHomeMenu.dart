import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tipsu_user_app/Presntation/Menu/state/deals_of_the_day_state.dart';

import 'app constant/ColorConstants.dart';
class AdCarouselHomeMenu extends StatefulHookConsumerWidget {
  const AdCarouselHomeMenu({Key? key}) : super(key: key);

  @override
  ConsumerState<AdCarouselHomeMenu> createState() => _AdCarouselHomeMenuState();
}

class _AdCarouselHomeMenuState extends ConsumerState<AdCarouselHomeMenu> {
  CarouselController buttonCarouselController = CarouselController();
  final controller = PageController(viewportFraction: 0.8, keepPage: true);



  @override
  Widget build(BuildContext context) {
    final  currentIndex=useState(0);
    return Consumer(builder: (context, ref, child) {
      GetDealsOfTheDayState state=ref.watch(getDealsOfTheDayMenuProvider);
      if(state is GetDealsOfTheDayResults){
        return Column(
          children: [
            Container(
              margin: EdgeInsets.only(left: 2.h),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Deals of the day',
                    style: GoogleFonts.ptSansCaption(
                      textStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                          color: ColorConstants.secondaryColorLight),
                    )),
              ),
            ),
            Container(
              height: 27.h,
              color: ColorConstants.primaryColorDark,
              margin: EdgeInsets.only(left: 1.h,right: 1.h,top: 2.h),
              child: CarouselSlider(
                options: CarouselOptions(
                    autoPlay: true,
                    pageSnapping: true,
                    viewportFraction: 0.5,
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
      if(state is GetDealsOfTheDayLoading || state is GetDealsOfTheDayInitial){
        return Container();
      }
      return Container();
    },);
  }
}
