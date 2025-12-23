import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/wallet/state/PayOutListState.dart';
import 'package:tipsu_user_app/Presntation/widgets/MessageText.dart';

import '../../../app constant/ColorConstants.dart';

class PayOutList extends StatefulHookConsumerWidget {
  const PayOutList({Key? key}) : super(key: key);

  @override
  ConsumerState<PayOutList> createState() => _PayOutListState();
}

class _PayOutListState extends ConsumerState<PayOutList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        title: Text(
          "PayOut",
          style: TextStyle(color: ColorConstants.secondaryColorLight),
        ),
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorConstants.secondaryColorLight,
            )),

      ),
      body:Consumer(
        builder: (context, ref, child) {
          final state=ref.watch(getPayOutProvider);
          if(state is GetPayOutResult){
            if(state.entity.response=="Success"&& state.entity.requestlist!.length!=0){
              return  ListView.builder(
                itemCount: state.entity.requestlist!.length,
                itemBuilder: (context, index) => ListTile(
                  title: Align(
                    alignment: Alignment.centerLeft,
                    child: RichText(
                        text: TextSpan(
                            text: "₹ ",
                            style: TextStyle(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 12.sp),
                            children: [
                              TextSpan(
                                  text: state.entity.requestlist![index].amount.toString(),
                                  style: GoogleFonts.ptSansCaption(
                                      color:
                                      ColorConstants.secondaryColorLight,
                                      fontSize: 12.sp))
                            ])),
                  ),
                  trailing: Text(state.entity.requestlist![index].status.toString(),
                  style: TextStyle(
                    color: ColorConstants.secondaryColorLight
                  ),),
                  subtitle: Column(
                    children: [
                      SizedBox(height: 1.h,),
                     Align(
                       alignment: Alignment.centerLeft,
                       child: Text("Request date: ${state.entity.requestlist![index].date.toString()}",
                         style: GoogleFonts.ptSansCaption(
                             color: Colors.grey
                         ),),
                     ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Paid date: ${state.entity.requestlist![index].paiddate??""}",
                          style: GoogleFonts.ptSansCaption(
                              color: Colors.grey
                          ),),
                      ),
                      SizedBox(height: 1.h,),
                    ],
                  ),
                ),
              );
            }
            else {
              return Center(child: MessageText(
                text: state.entity.message.toString(),
              ),);
            }
          }
          else if( state is GetPayOutInitial || state is GetPayOutLoading){
            return Center(child: CircularProgressIndicator(
            color: ColorConstants.secondaryColorLight,
            ),);
        }
          return Center(child: CircularProgressIndicator(
          color: ColorConstants.secondaryColorLight,
          ),);
        },
      ),
    );
  }
}
