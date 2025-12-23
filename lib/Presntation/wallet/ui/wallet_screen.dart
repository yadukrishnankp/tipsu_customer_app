import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/wallet/controller/WalletController.dart';
import 'package:tipsu_user_app/Presntation/wallet/state/GetBankStautsState.dart';
import 'package:tipsu_user_app/Presntation/wallet/ui/AddBankAccount.dart';
import 'package:tipsu_user_app/Presntation/wallet/ui/BankAccountInfoBottomSheet.dart';
import 'package:tipsu_user_app/Presntation/wallet/ui/PayOutList.dart';
import 'package:tipsu_user_app/Presntation/wallet/ui/transaction_list.dart';

import '../../../app constant/ColorConstants.dart';
import '../../widgets/MessageText.dart';
import '../state/GetRecentTransactionState.dart';
import '../state/GetWalletState.dart';
import 'card_painter.dart';

class WalletScreen extends StatefulHookConsumerWidget {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends ConsumerState<WalletScreen> {
  WalletController walletController=WalletController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: ColorConstants.darkGery,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(2.h)
      //   ),
      //   onPressed: () {  },
      //   child: Icon(Icons.add,),
      // ),
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        centerTitle: true,
        title:Text("Tipsu Wallet",style: GoogleFonts.ptSansCaption(
          color: ColorConstants.secondaryColorLight
        ),) ,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
            child: Icon(Icons.arrow_back_ios_new,color: ColorConstants.secondaryColorLight,)),
        actions: [
          // Padding(
          //   padding:EdgeInsets.only(left: 2.h,right: 1.h),
          //   child: Icon(Icons.close,color: ColorConstants.secondaryColorLight,),
          // )
        ],
      ),
      bottomNavigationBar:  Container(
            height: 5.h,
            margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: ()async {
                walletController.getWallet(context, ref);
              },
              child: Padding(
                padding: EdgeInsets.only(
                  left: 3.h,
                  right: 3.h,
                ),
                child: Text(
                  "Request Pay Out",
                  style: TextStyle(
                      color:
                      ColorConstants.primaryColorDark,
                      fontSize: 13.sp),
                ),
              ),
              style: ElevatedButton.styleFrom(
                  backgroundColor:
                  ColorConstants.secondaryColorLight,
                  shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(3.h)),
                  textStyle: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      color:
                      ColorConstants.primaryColorDark)),
            )),

      body: RefreshIndicator(
        color: ColorConstants.primaryColorDark,
        onRefresh: () async{
          ref.read(getWalletProvider.notifier).getWallet();
          ref.read(getRecentTransactionProvider.notifier).getTransaction();
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                margin:
                EdgeInsets.only(left: 2.h,right: 2.h,top: 2.h,bottom: 2.h),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height/3.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.h)
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2.h),
                  child: CustomPaint(
                    painter: ProfileCard(circleWidth: 64.0),
                    child: Container(
                      margin: EdgeInsets.all(2.h),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2.h)
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            flex:2,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text("Tipsu Card",style: GoogleFonts.ptSansCaption(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15.sp
                                  ),),
                                ),
                                Icon(Icons.credit_card,color: ColorConstants.secondaryColorLight,)
                              ],
                            ),
                          ),
                          Expanded(flex:3,child: Container(
                            child: Column(
                              children: [
                                SizedBox(height: 1.h,),
                              Align(
                                alignment: Alignment.centerLeft,
                                  child: Text("Balance",style: GoogleFonts.ptSansCaption(color: ColorConstants.geryMenu,),)),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Consumer(
                                    builder: (context, ref, child) {
                                    final state=ref.watch(getWalletProvider);
                                    if(state is GetWalletResult){
                                      if(state.entity.response=="Success"){
                                        return RichText(text: TextSpan(text: "₹ ",style: TextStyle(fontSize: 17.sp,color: ColorConstants.secondaryColorLight)
                                            ,children: [TextSpan(text: state.entity.wallet![0].amount??"",style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight,
                                                fontSize: 17.sp))]));
                                      }
                                      else{
                                        return RichText(text: TextSpan(text: "₹ ",style: TextStyle(fontSize: 17.sp,color: ColorConstants.secondaryColorLight)
                                            ,children: [TextSpan(text: "0.0",style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight,
                                                fontSize: 17.sp))]));
                                      }

                                    }
                                    else if(state is GetWalletError || state is GetWalletInitial || state is GetWalletLoading){
                                      return Text("");
                                    }
                                    return Text("");

                                  },),
                                )
                            ],),
                          )),
                          Expanded(flex:2,child: Container(
                            child: Row(
                              children: [
                                Expanded(flex:1,child: Consumer(
                                  builder: (context, ref, child) {
                                    final state=ref.watch(getBankStatusProvider);
                                    if(state is BankStatusResult){
                                      if(state.entity.response=="Success"&&state.entity.banklist!.length!=0){
                                        return Column(
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: InkWell(
                                                onTap: () {
                                                  showModalBottomSheet(context: context,
                                                      backgroundColor: Colors.transparent,
                                                      isScrollControlled: true,
                                                      builder: (context) => BankAccountInfo(
                                                        id: state.entity.banklist![0].id.toString(),
                                                      ),);
                                                },
                                                child: Row(
                                                  children: [
                                                    Text("Status",style: GoogleFonts.ptSansCaption(
                                                        color: ColorConstants.geryMenu
                                                    ),),
                                                    SizedBox(width: 1.h,),
                                                    Icon(Icons.info_outline,color: ColorConstants.secondaryColorLight,)
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(state.entity.banklist![0].status.toString()
                                                ,style: GoogleFonts.ptSansCaption(
                                                    color: ColorConstants.secondaryColorLight,
                                                    fontSize: 15.sp
                                                ),),
                                            )
                                          ],
                                        );
                                      }
                                      else if(state.entity.response=="Warning"){
                                       return Row(
                                         children: [
                                           TextButton(onPressed:() {
                                             Get.to(AddBankAccount());
                                           }, child: Text("+ Add Bank Account",style: GoogleFonts.ptSansCaption(
                                             color: ColorConstants.secondaryColorLight
                                           )
                                           ),),
                                         ],
                                       );
                                      }

                                    }
                                    return Container();
                                  },
                                ),),
                                Expanded(
                                  flex:1,
                                  child: Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Text("name",style: GoogleFonts.ptSansCaption(
                                          color: ColorConstants.geryMenu
                                        ),),
                                      ),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Text(ref.read(userDataProvider.notifier).state.logindetails!.username.toString(),
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.ptSansCaption(
                                            color: ColorConstants.secondaryColorLight,
                                          fontSize: 15.sp
                                        ),),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ))
                        ],
                      ),
                    )
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(left: 2.h,right: 2.h,bottom: 2.h,top: 1.h),
                child: InkWell(
                  onTap: () {
                    Get.to(PayOutList());
                  },
                  child: Container(
                    height: 7.h,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 2.h,),
                          child: Text("View Pay Out History",style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight,
                            fontSize: 15.sp
                          ),),
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 2.h),
                          child: Icon(Icons.payment,color: ColorConstants.secondaryColorLight,),
                        )
                      ],
                    ),
                    margin: EdgeInsets.only(),
                    decoration: BoxDecoration(
                      color: ColorConstants.darkGery,
                      borderRadius: BorderRadius.circular(3.h)
                    ),
                  ),
                ),
              )
            ),
            SliverToBoxAdapter(
              child: Container(
                child: ListTile(
                  title: Text("Transactions",style: GoogleFonts.ptSansCaption(
                    color: ColorConstants.secondaryColorLight,
                    fontSize: 14.sp
                  ),),
                  trailing: InkWell(
                    onTap: () => Get.to(TransactionList()),
                    child: Text("",style: GoogleFonts.ptSansCaption(
                      color: Colors.grey
                    ),),
                  ),
                ),
              ),
            ),
            Consumer(
              builder: (context, ref, child) {
                final state=ref.watch(getRecentTransactionProvider);
                if(state is GetRecentTransactionResult){
                  if(state.entity.response=="Success"&& state.entity.transactionlist!.length!=0){
                    return  SliverList(
                        delegate: SliverChildBuilderDelegate(
                          childCount: state.entity.transactionlist!.length,
                                (context, index) {
                      return ListTile(
                        title: Text("Added to wallet ",style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.geryMenu,
                            fontSize: 12.sp
                        ),),
                        trailing: Icon(Icons.arrow_upward,color: Colors.green,),

                        subtitle:  Column(
                          children: [
                            SizedBox(height: 0.5.h,),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: RichText(text: TextSpan(text: "₹ ",style: TextStyle(color: ColorConstants.secondaryColorLight,fontSize: 10.sp)
                                  ,children: [TextSpan(text: state.entity.transactionlist![index].useramount.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight,
                                      fontSize: 10.sp
                                  ))])),
                            ),
                            SizedBox(height: 0.2.h,),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: RichText(text: TextSpan(text: "Date : ",style: TextStyle(color: Colors.green,fontSize: 9.sp)
                                  ,children: [TextSpan(text: state.entity.transactionlist![index].orderdate.toString(),style: GoogleFonts.ptSansCaption(color: Colors.green,
                                      fontSize: 9.sp
                                  ))])),
                            ),
                            SizedBox(height: 1.h,),
                          ],
                        ),
                      );
                    }));
                  }
                  else {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: MessageText(text: state.entity.message.toString(),),
                      ),
                    );
                  }
                }
                else if( state is GetRecentTransactionInitial || state is GetRecentTransactionLoading || state is GetRecentTransactionError){
                  return SliverToBoxAdapter(
                    child: Center(
                      child: MessageText(text: "Loading..",),
                    ),
                  );
                }
                return SliverToBoxAdapter(
                  child: Center(
                    child: MessageText(text: "Loading..",),
                  ),
                );

            }

            ,)
          ],
        ),
      ),
    );
  }
}
