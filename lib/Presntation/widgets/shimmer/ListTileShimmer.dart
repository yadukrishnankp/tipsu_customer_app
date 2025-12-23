import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../app constant/ColorConstants.dart';
class ListTileShimmer extends StatelessWidget {
  const ListTileShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Shimmer.fromColors(
      baseColor:ColorConstants.primaryColorDark,
      highlightColor: ColorConstants.secondaryColorLight!,
      period: Duration(milliseconds: 1000),
      child: ListView.builder(
        itemCount: 10,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Card(
            elevation: 1.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: const SizedBox(height: 80),
          );
        },
      ),
    );
  }
}
