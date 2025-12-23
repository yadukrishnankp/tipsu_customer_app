import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Home/state/HomeFilterState.dart';

import '../../../Domain/model/get_filter_list_entity.dart';
import '../../../app constant/ColorConstants.dart';

class FilterChipTag extends StatefulHookConsumerWidget {
  final GetFilterListFilterlist entity;
  final String selectedId;


  const FilterChipTag({required this.entity, required this.selectedId, Key? key,}) : super(key: key);

  @override
  ConsumerState<FilterChipTag> createState() => _FilterChipTagState();
}

class _FilterChipTagState extends ConsumerState<FilterChipTag> {
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => ref.read(filterProvider.notifier).onSelectChip(widget.entity.intrestid.toString()),
      child: Container(
          margin: EdgeInsets.only(top: 1.h, bottom: 1.h, left: 0.5.h, right: 0.5.h),
          decoration: BoxDecoration(
              color: widget.selectedId.toString()==widget.entity.intrestid.toString() ?ColorConstants.secondaryColorLight:Colors.grey,
              borderRadius: BorderRadius.circular(3.h)),
          child: Center(
              child: Padding(
            padding: EdgeInsets.only(left: 2.h, right: 2.h,top: 0.5.h,bottom: 0.5.h),
            child: Text(
              widget.entity.intrestname.toString(),
              style: GoogleFonts.ptSansCaption(
                  textStyle: TextStyle(
                      fontWeight: FontWeight.w400,
                      color:widget.selectedId.toString()==widget.entity.intrestid.toString()? ColorConstants.primaryColorDark:ColorConstants.secondaryColorLight)),
            ),
          ))),
    );
  }
}
