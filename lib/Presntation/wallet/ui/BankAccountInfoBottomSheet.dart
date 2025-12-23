

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/wallet/state/BankInfoState.dart';

import '../../../app constant/ColorConstants.dart';

class BankAccountInfo extends StatefulHookConsumerWidget {
  final String id;
  const BankAccountInfo({required this.id, Key? key}) : super(key: key);

  @override
  ConsumerState<BankAccountInfo> createState() => _BankAccountInfoState();
}

class _BankAccountInfoState extends ConsumerState<BankAccountInfo> {
  @override
  Widget build(BuildContext context) {

    return Container(
      height: 30.h,
      child: Consumer(
        builder: (context, ref, child) {
        final state=ref.watch(getBankInfoProvider(widget.id));
        if(state is BankInfoResult){
          if(state.entity.response=="Success"&& state.entity.banklist!.length!=0){
            return Column(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: EdgeInsets.only(top: 1.h),
                    child: Text("Bank Account Info",style: GoogleFonts.ptSansCaption(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 13.sp
                    ),),
                  ),
                ),
                ListTile(
                  title: Text("Name: ${state.entity.banklist![0].accountholdername??""}",style: GoogleFonts.ptSansCaption(
                      color: ColorConstants.secondaryColorLight
                  ),),
                  subtitle: Text("Acc No:${state.entity.banklist![0].acountnumber??""}",
                      style: GoogleFonts.ptSansCaption(
                          color: ColorConstants.secondaryColorLight
                      )),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 2.h,right: 2.h),
                  child: Divider(
                    color: Colors.grey,
                  ),
                ),
                Padding(
                  padding:EdgeInsets.only(left: 2.h,right: 2.h),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Bank: ${state.entity.banklist![0].bankname??""}",
                        style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight
                        )),
                  ),
                ),
                Padding(
                  padding:EdgeInsets.only(left: 2.h,right: 2.h),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Branch: ${state.entity.banklist![0].branch??""}",
                        style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight
                        )),
                  ),
                ),
                Padding(
                  padding:EdgeInsets.only(left: 2.h,right: 2.h),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Status: ${state.entity.banklist![0].status??""}",
                        style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight
                        )),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 2.h,right: 2.h,top: 1.h,bottom: 1.h),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: () {
                      Get.back();
                    },
                        child: Text("Close")),
                  ),
                )
              ],
            );
          }
        }
        else if(state is BankInfoInitial || state is BankInfoLoading){
          return Center(
            child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
          );
        }
        return Center(
          child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
        );
      },),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(3.h),
              topRight: Radius.circular(3.h)),
          color: ColorConstants.darkGery),
    );
  }
}
