import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../app constant/ColorConstants.dart';
class MessageText extends StatefulWidget {
  final String text;
  const MessageText({Key? key, required this.text}) : super(key: key);

  @override
  State<MessageText> createState() => _MessageTextState();
}

class _MessageTextState extends State<MessageText> {
  @override
  Widget build(BuildContext context) {
    return Text(widget.text.toString(),
        style: GoogleFonts.ptSansCaption(
            textStyle: TextStyle(
                fontSize: 15.sp,
                color: ColorConstants.secondaryColorLight)
        ));
  }
}
