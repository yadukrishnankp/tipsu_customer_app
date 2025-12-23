import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:sizer/sizer.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../utils/MathFn.dart';

class HomeFeedShimmer extends StatelessWidget {
  const HomeFeedShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.white,
      child: Shimmer.fromColors(
        baseColor: ColorConstants.primaryColorDark,
        highlightColor: Colors.grey,
        period: Duration(seconds: 1),
        child: MasonryGridView.count(
          itemCount: 12,
          crossAxisCount: 2,
          mainAxisSpacing: 1.h,
          crossAxisSpacing: 1.h,
          itemBuilder: (context, index) {
            MathFn fn=MathFn();
            return  Card(
              elevation: 1.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child:  SizedBox(height: fn.isOdd(index)?20.h:30.h),
            );
          },),
      ),
    );
  }
}
