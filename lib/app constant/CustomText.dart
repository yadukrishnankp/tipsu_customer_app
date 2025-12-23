import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import 'ColorConstants.dart';

class NormalText extends StatelessWidget {
final String text;
const NormalText(this.text, {Key? key}): super(key:key);

@override
Widget build(BuildContext context) {
  return Text(
    text,
      style: GoogleFonts.poppins(
      textStyle: TextStyle(
      color: ColorConstants.secondaryColorLight,
      fontSize: 13.sp,
      letterSpacing: 0.4,
      height: .18.h),)
  );
}
}
class BoldText extends StatelessWidget {
  final String text;
  const BoldText(this.text, {Key? key}): super(key:key);

  @override
  Widget build(BuildContext context) {
    return Text(
        text,
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
              color: ColorConstants.secondaryColorLight,
              fontSize: 13.sp,
              letterSpacing: 0.4,
              fontWeight: FontWeight.bold,
              height: .18.h),)
    );
  }
}
class GreyText extends StatelessWidget {
  final String text;
  const GreyText(this.text, {Key? key}): super(key:key);

  @override
  Widget build(BuildContext context) {
    return Text(
        text,
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
              color: Color(0xFFC4C4C4),
              fontSize: 13.sp,
              letterSpacing: 0.4,
              height: .18.h),)
    );
  }
}
class SmallText extends StatelessWidget {
  final String text;

  const SmallText(this.text, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
              color: ColorConstants.secondaryColorLight,
              fontSize: 10.sp,
              letterSpacing: 0.4,
              fontWeight: FontWeight.w500,
              height: .18.h),)
    );
  }
}
class SmallGreyText extends StatelessWidget {
  final String text;
  const SmallGreyText(this.text, {Key? key}): super(key:key);

  @override
  Widget build(BuildContext context) {
    return Text(
        text,
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
              color: Color(0xFFC4C4C4),
              fontSize: 10.sp,
              letterSpacing: 0.4,
              height: .18.h),)
    );
  }
}