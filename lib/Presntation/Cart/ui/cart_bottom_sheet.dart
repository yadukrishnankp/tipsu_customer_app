import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Helper/MathHelper.dart';
import 'package:tipsu_user_app/Presntation/Cart/ui/cart_copy.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/cart_bottomsheet_state.dart';
import 'package:tipsu_user_app/Presntation/widgets/MessageText.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../app constant/ApiConstant.dart';
import '../../UserProfile/state/GetUserProfileState.dart';
import '../controller/cart_bottomsheet_controller.dart';

class CartBottomSheet extends StatefulHookConsumerWidget {
  final String foodId;
  final String rid;
  final String rLoginId;
  final String postId;
  final String screen;
  final String cartId;



  const CartBottomSheet({required this.cartId, required this.screen, required this.postId,
      required this.foodId,
      required this.rid,
      required this.rLoginId,
      Key? key})
      : super(key: key);

  @override
  ConsumerState<CartBottomSheet> createState() => _CartBottomSheetState();
}

class _CartBottomSheetState extends ConsumerState<CartBottomSheet> {
  CartBottomSheetController controller = CartBottomSheetController();
  bool loading=true;
  double sheetH=40.h;
  bool isCart=false;


  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
    await  ref.read(getCartSheetProvider.notifier).getCart(ref, widget.foodId.toString(), widget.rLoginId.toString(), widget.rid.toString(),widget.screen,widget.postId,widget.cartId);
    if(ref.read(getCartSheetProvider.notifier).getCartEntity.addonslist!.length==0 &&
        ref.read(getCartSheetProvider.notifier).getCartEntity.addonslist!.length==0){
      setState(() {
        sheetH=40.h;
      });
    }
    if(ref.read(getCartSheetProvider.notifier).getCartEntity.addonslist!.length!=0 &&
        ref.read(getCartSheetProvider.notifier).getCartEntity.addonslist!.length!=0){
      setState(() {
        sheetH=70.h;
      });
    }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: sheetH,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(3.h),
              topRight: Radius.circular(3.h)),
          color: ColorConstants.darkGery),
      child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: Consumer(
            builder: (context, ref, child) {
              GetCartSheetState state=ref.watch(getCartSheetProvider);
              if(state is GetCartSheetResult){
                if(state.entity.response=="Success"){
                  bool carted=ref.watch(getCartSheetProvider.notifier).carted;
                  String qty="1";
                  if(state.entity.cartexist==true && state.entity.cartlist!.length!=0){
                     qty=state.entity.cartlist![0].qty.toString();
                  }
                  return             Container(
                      color: ColorConstants.primaryColorDark,
                      child: state.entity.cartexist==true ? Container(
                        color: ColorConstants.darkGery,
                        height: 10.h,
                        child: Row(
                          children: [
                            Visibility(
                              visible:!( widget.screen!="cart" && carted),
                              child: Expanded(
                                  flex: 4,
                                  child: Container(
                                    height: 6.h,
                                    margin: EdgeInsets.only(
                                        left: 2.h, right: 2.h, top: 2.h, bottom: 1.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3.h),
                                      color: ColorConstants.darkGery,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            flex: 1,
                                            child: Container(
                                              child: InkWell(
                                                onTap: (){
                                                  if(ref.read(getCartSheetProvider.notifier).cartQty==1){
                                                    ref.read(getCartSheetProvider.notifier).cartQty=ref.read(getCartSheetProvider.notifier).cartQty-1;
                                                    ref.read(getCartSheetProvider.notifier).removeToCart();
                                                    ref.read(getCartSheetProvider.notifier).getTotal();
                                                  }
                                                  else{
                                                    ref.read(getCartSheetProvider.notifier).cartQty=ref.read(getCartSheetProvider.notifier).cartQty-1;
                                                    ref.read(getCartSheetProvider.notifier).getTotal();
                                                    ref.read(getCartSheetProvider.notifier).addToCart();
                                                  }
                                                },
                                                child: CircleAvatar(
                                                  backgroundColor:
                                                  ColorConstants.secondaryColorLight,
                                                  child: Icon(
                                                    Icons.remove,
                                                    color: ColorConstants.primaryColorDark,
                                                  ),
                                                ),
                                              ),
                                            )),
                                        Expanded(
                                            flex: 1,
                                            child: Center(
                                              child: Container(
                                                child: Text(
                                                  ref.watch(getCartSheetProvider.notifier).cartQty.toString(),
                                                  style: GoogleFonts.ptSansCaption(
                                                      color: ColorConstants
                                                          .secondaryColorLight,
                                                      fontSize: 14.sp),
                                                ),
                                              ),
                                            )),
                                        Expanded(
                                            flex: 1,
                                            child: Container(
                                              child: InkWell(
                                                onTap: (){
                                                  ref.read(getCartSheetProvider.notifier).cartQty=ref.read(getCartSheetProvider.notifier).cartQty+1;
                                                  ref.read(getCartSheetProvider.notifier).getTotal();
                                                  ref.read(getCartSheetProvider.notifier).addToCart();
                                                },
                                                child: CircleAvatar(
                                                  backgroundColor:
                                                  ColorConstants.secondaryColorLight,
                                                  child: Icon(
                                                    Icons.add,
                                                    color: ColorConstants.primaryColorDark,
                                                  ),
                                                ),
                                              ),
                                            )),
                                      ],
                                    ),
                                  )),
                            ),
                            Expanded(
                                flex: 6,
                                child: carted==false ? Container(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 2.h, right: 2.h, top: 2.h, bottom: 1.h),
                                    child: SizedBox(
                                      height: 6.h,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          ref.read(getCartSheetProvider.notifier).addCart(ref, context,widget.screen);
                                        },
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                            ColorConstants.secondaryColorLight,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                BorderRadius.circular(3.h))),
                                        child: RichText(
                                          text: TextSpan(children: [
                                            TextSpan(
                                              text: "Add ",
                                              style: GoogleFonts.ptSansCaption(
                                                  color: ColorConstants.primaryColorDark),
                                            ),
                                            TextSpan(
                                              text: " ₹ ",
                                              style: TextStyle(color: Colors.grey),
                                            ),
                                            TextSpan(
                                              text: MathHelper().getDecimal(ref.watch(getCartSheetProvider.notifier).totalPrice.toString()),
                                              style: GoogleFonts.ptSansCaption(
                                                fontWeight: FontWeight.w600,
                                                  color: ColorConstants.primaryColorDark),
                                            )
                                          ]),
                                        ),
                                      ),
                                    ),
                                  ),
                                ):
                                Container(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 2.h, right: 2.h, top: 2.h, bottom: 1.h),
                                    child: SizedBox(
                                      height: 6.h,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          // Get.back(result: false);
                                          Get.to(CartCopy());
                                        },
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                            ColorConstants.secondaryColorLight,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                BorderRadius.circular(3.h))),
                                        child: Text(
                                          "Go To Cart",
                                          style: GoogleFonts.ptSansCaption(
                                              color: ColorConstants.primaryColorDark),
                                        )
                                      ),
                                    ),
                                  ),
                                )
                            )
                          ],
                        ),
                      ):
                    Container(
                      color: ColorConstants.darkGery,
                      child: Padding(
                        padding: EdgeInsets.only(left: 2.h,right: 2.h,bottom: 2.h,top: 2.h),
                        child: SizedBox(
                          height: 5.h,
                          child: ElevatedButton(
                            onPressed: (){
                              ref.read(getCartSheetProvider.notifier).cartQty=1;
                              ref.read(getCartSheetProvider.notifier).addToCart();
                              ref.read(getCartSheetProvider.notifier).getTotal();

                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstants.secondaryColorLight,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(3.h)
                              )
                            ),
                            child: Text("Add To Cart",style: GoogleFonts.ptSansCaption(
                              color: ColorConstants.primaryColorDark
                            ),),
                          ),
                        ),
                      ),
                    ),
                  );

                }
              }
              else if(state is GetCartSheetInitial || state is GetCartSheetLoading){
                return    Container(height:2.h,color: ColorConstants.darkGery,);

              }
              return Container(height:2.h,color: ColorConstants.darkGery,);
            },
          ),
          body: Consumer(builder: (context, ref, child) {
            GetCartSheetState state=ref.watch(getCartSheetProvider);
            if(state is GetCartSheetResult){
              String price="";
              if(state.entity.response=="Success"){
                String defQty="";
                if(state.entity.quantitylist!.length!=0){
                  state.entity.quantitylist!.forEach((element) {
                    if(element.xDefault=="True"){
                      defQty=element.name.toString();
                    }
                  });
                }
                if(state.entity.foodlist![0].offertype==null){
                  price=MathHelper().getPercentageAmount(double.parse(state.entity.foodlist![0].price.toString()), ref);
                }
                else if(state.entity.foodlist![0].offertype=="Dis"){
                  price=double.parse(MathHelper().getDiscountAmount(double.parse(state.entity.foodlist![0].price.toString()), double.parse(state.entity.foodlist![0].discountpercentage.toString()), ref)).toString();
                }
                else if(state.entity.foodlist![0].offertype=="Flat"){
                  price=MathHelper().getPercentageAmount(double.parse(state.entity.foodlist![0].flatamount.toString()), ref);
                }
                else if(state.entity.foodlist![0].offertype=="Buy"){
                  price=MathHelper().getPercentageAmount(double.parse(state.entity.foodlist![0].price.toString()), ref);
                }
                return Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(3.h),
                            topRight: Radius.circular(3.h)),
                        color: ColorConstants.darkGery),
                    child: SingleChildScrollView(
                      child: Container(
                        child: Column(
                          children: [
                            SizedBox(
                              height: 3.h,
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 2.h, right: 2.h),
                              decoration: BoxDecoration(
                                  color: ColorConstants.darkGery,
                                  borderRadius: BorderRadius.circular(3.h)),
                              height: 20.h,
                              width: double.infinity,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(3.h),
                                child: CachedNetworkImage(
                                  imageUrl: ApiConstant.BASE_URL+state.entity.foodlist![0].imageurl.toString(),
                                  fit: BoxFit.cover,
                                  errorWidget: (context, url, error) => Container(
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 1.h, right: 1.h),
                              child: ListTile(
                                title: Text(
                                  state.entity.foodlist![0].foodname.toString(),
                                  style: GoogleFonts.ptSansCaption(
                                      color: ColorConstants.secondaryColorLight),
                                ),
                                trailing: RichText(
                                  text: TextSpan(children: [
                                    TextSpan(
                                      text: "₹ ",
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                    TextSpan(
                                      text: price,
                                      style: GoogleFonts.ptSansCaption(
                                          color: Colors.green),
                                    )
                                  ]),
                                ),
                                subtitle: Text(state.entity.foodlist![0].profilename.toString().toString(),
                                    style: GoogleFonts.ptSansCaption(
                                        color: Colors.grey)),
                              ),
                            ),
                            Container(
                              child: state.entity.addonslist!.length==0?Container():
                              Column(
                                children: [
                                  Container( margin:EdgeInsets.only(left: 2.h,right: 2.h),child: Divider(color: Colors.grey,)),
                                  Container(
                                    // margin: EdgeInsets.only(left: 2.h),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: ListTile(
                                        title: Text("Select your quantity",style: GoogleFonts.ptSansCaption(
                                            color: ColorConstants.secondaryColorLight,
                                            fontSize: 12.sp
                                        ),),
                                        subtitle:Text("Select any",style: GoogleFonts.ptSansCaption(
                                            color: Colors.grey,
                                        ),) ,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              color: ColorConstants.darkGery,
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: state.entity.quantitylist!.length,
                                itemBuilder: (context, index) {
                                return           Theme(
                                  data: Theme.of(context).copyWith(
                                      unselectedWidgetColor:  Colors.grey),
                                  child: RadioListTile(
                                    title: Text(
                                      state.entity.quantitylist![index].name.toString(),
                                      style: GoogleFonts.ptSansCaption(
                                          textStyle: TextStyle(
                                              color: ColorConstants
                                                  .secondaryColorLight)),
                                    ),
                                    subtitle:RichText(
                                      text: TextSpan(children: [
                                        TextSpan(
                                          text: "₹ ",
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                        TextSpan(
                                          text: state.entity.quantitylist![index].finalprice.toString(),
                                          style: GoogleFonts.ptSansCaption(
                                              color: Colors.green),
                                        )
                                      ]),
                                    ) ,
                                    value: state.entity.quantitylist![index].name.toString(),
                                    activeColor: ColorConstants.secondaryColorLight,
                                    onChanged: (value) {
                                      ref.read(getCartSheetProvider.notifier).selectQty(index);
                                    },
                                    groupValue: defQty,
                                  ),
                                );

                              },),
                            ),
                            Container(
                              child: state.entity.addonslist!.length==0?Container():
                              Column(
                                children: [
                                  Container( margin:EdgeInsets.only(left: 2.h,right: 2.h),child: Divider(color: Colors.grey,)),
                                  Container(
                                    // margin: EdgeInsets.only(left: 2.h),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: ListTile(
                                        title: Text("Add Ons",style: GoogleFonts.ptSansCaption(
                                            color: ColorConstants.secondaryColorLight,
                                            fontSize: 12.sp
                                        ),),
                                        subtitle:Text("Select add ons",style: GoogleFonts.ptSansCaption(
                                          color: Colors.grey,
                                        ),) ,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 1.h,right: 1.h),
                              color: ColorConstants.darkGery,
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: state.entity.addonslist!.length,
                                itemBuilder: (context, index) {
                                  bool? select;
                                  if(ref.read(getCartSheetProvider.notifier).addOnList.contains(state.entity.addonslist![index].addonsid.toString())){
                                    select=true;
                                  }
                                  else{
                                    select=false;
                                  }
                                  if(ref.read(getCartSheetProvider.notifier).carted==true){

                                  }
                                  return   StatefulBuilder(
                                      builder: (context, setState) {
                                        return Theme(
                                          data: Theme.of(context).copyWith(
                                            unselectedWidgetColor: Colors.grey,
                                          ),
                                          child: CheckboxListTile(
                                              activeColor: Colors.grey,
                                              title: Text(
                                                state.entity.addonslist![index].title.toString(),
                                                style: GoogleFonts.ptSansCaption(
                                                    textStyle: TextStyle(
                                                        color: ColorConstants
                                                            .secondaryColorLight)),
                                              ),
                                              subtitle: RichText(
                                                text: TextSpan(children: [
                                                  TextSpan(
                                                    text: "₹ ",
                                                    style: TextStyle(color: Colors.grey),
                                                  ),
                                                  TextSpan(
                                                    text: state.entity.addonslist![index].price.toString(),
                                                    style: GoogleFonts.ptSansCaption(
                                                        color: Colors.green),
                                                  )
                                                ]),
                                              ) ,
                                              value: select,
                                              onChanged: (value){
                                                print("onchange");
                                                if(ref.read(getCartSheetProvider.notifier).getCartEntity.cartexist==true){
                                                  ref.read(getCartSheetProvider.notifier).addToAddOn(state.entity.addonslist![index].addonsid.toString());
                                                  ref.read(getCartSheetProvider.notifier).addToCart();
                                                  setState(() {
                                                    select=value!;
                                                  });
                                                }

                                              }),
                                        );
                                      },
                                  );

                                },),
                            )

                          ],
                        ),
                      ),
                    ));
              }
              else {
               return Container(
                   decoration: BoxDecoration(
                       borderRadius: BorderRadius.only(
                           topLeft: Radius.circular(3.h),
                           topRight: Radius.circular(3.h)),
                       color: ColorConstants.darkGery,),
                 child: Center(child: MessageText(text: state.entity.message.toString(),),),);
              }

            }
            else if(state is GetCartSheetInitial || state is GetCartSheetLoading){
              return Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(3.h),
                        topRight: Radius.circular(3.h)),
                    color: ColorConstants.darkGery,),
                child: Center(child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),),);
            }
           return Container(
             decoration: BoxDecoration(
                 borderRadius: BorderRadius.only(
                     topLeft: Radius.circular(3.h),
                     topRight: Radius.circular(3.h)),
                 color: ColorConstants.darkGery,),
             child: Center(child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),),);
          },)

      ),
    );
  }
}
