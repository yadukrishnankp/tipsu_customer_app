import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Domain/model/get_address_list_entity.dart';
import 'package:tipsu_user_app/Helper/location_helper.dart';
import 'package:tipsu_user_app/Presntation/AppHome/ui/AppHome.dart';
import 'package:tipsu_user_app/Presntation/Cart/controller/CartController.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/GetCartState.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/Dialog/custom_toast.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/app%20constant/CustomText.dart';
import 'package:tuple/tuple.dart';
import 'package:tipsu_user_app/phone_pe_payment.dart';
import '../../../Data/Local/SharedPreferenceUser.dart';
import '../../../Helper/MathHelper.dart';
import '../../../app constant/ColorConstants.dart';
import '../../Dialog/CustomDialog.dart';
import '../../GoogleMap/controller/ViewAddressController.dart';
import '../../GoogleMap/ui/ViewAddress.dart';
import '../../widgets/shimmer/ListTileShimmer.dart';
import 'cart_bottom_sheet.dart';

class Cart extends StatefulHookConsumerWidget {
  Cart({Key? key}) : super(key: key);
  @override
  ConsumerState<Cart> createState() => _CartState();
}

class _CartState extends ConsumerState<Cart> {
  CartController _controller = CartController();
  String locality="";
  String subLocality="";

  getLocAndSubLoc()async{
    GetAddressListAddresslist? defaultAddress;
    defaultAddress =await (SharedPreferenceUser().readAddress()!);
    if(defaultAddress!=null){
      print("addresslist"+defaultAddress.apartmentAddress.toString());
      ref.read(defaultAddressProvider.notifier).state=defaultAddress;;
      print("addresslist"+ref.read(defaultAddressProvider.notifier).state.name.toString());
    }
    if(defaultAddress!.apartmentAddress!=null || defaultAddress!.apartmentAddress.toString()!="null"){
      try{
        double lat=double.parse(defaultAddress.lat.toString());
        double lng=double.parse(defaultAddress.long.toString());
        LatLng latLng= LatLng(lat,lng);
        Tuple2 t2=await LocationHelper().getAddress(latLng);
        setState(() {
          locality=t2.item1[0].toString();
          subLocality=t2.item2[0].toString()+","+t2.item2[1].toString();
        });
      }
      catch(e){

      }
    }

  }

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getLocAndSubLoc();
      if(ref.read(cartVisibleProvider.notifier).state==true){
        ref.read(fabVisibilityProvider.notifier).state=false;
        if(ref.read(containerVisibleProvider)){
          ref.read(containerVisibleProvider.notifier).state=false;
        }
        else{
          ref.read(containerVisibleProvider.notifier).state=false;
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final delivery=useState(true);
    return Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: ColorConstants.primaryColorDark,
          title: BoldText('My cart'),
          centerTitle: true,
          automaticallyImplyLeading: false,
          // leading: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
        ),
        body: RefreshIndicator(
          color: ColorConstants.primaryColorDark,
          onRefresh: () async {
           await ref.read(getcartProvider.notifier).getCart();
           if(ref.read(cartVisibleProvider.notifier).state==true){
             ref.read(fabVisibilityProvider.notifier).state=false;
             ref.read(containerVisibleProvider.notifier).state=false;
           }
          },
          child: Consumer(
            builder: (context, ref, child) {
              GetCartState state = ref.watch(getcartProvider);
              if (state is GetCartResults) {
                if (state.entity.response == "Success" || state.entity.response == "Error") {
                  if(state.entity.response == "Success"){
                    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                      delivery.value=true;
                    });

                  }
                  else if(state.entity.response == "Error"){
                    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                      delivery.value=false;
                      ref.read(fabVisibilityProvider.notifier).state=false;
                      ref.read(containerVisibleProvider.notifier).state=false;
                    });

                  }
                  double grandTotal = 0;
                  double estTime=0;
                  double del=0;
                  double gst=0;
                  double distance=0;
                  double subTotal=0;
                  double packTotal=0.0;

                  String pickUpId="";
                  String dropId="";
                  state.entity.cartlist!.forEach((element) {
                    double total = double.parse(MathHelper().getPercentageAmount(double.parse(element.price.toString()), ref)) *
                        double.parse(element.qty.toString());
                    if(element.offertype!=null){
                      if(element.offertype=="Dis"){
                        total = double.parse(MathHelper().getPercentageAmount(double.parse(element.price.toString()), ref)) *
                            double.parse(element.qty.toString());
                        if(double.parse(element.minordervalue.toString())<total){
                          total = double.parse(MathHelper().getDiscountAmount(double.parse(element.price.toString()), double.parse(element.discountpercentage.toString()),ref)) *
                              double.parse(element.qty.toString());
                        }

                      }
                      else if(element.offertype=="Flat"){
                        total = double.parse(MathHelper().getPercentageAmount(double.parse(element.flatamount.toString()), ref)) *
                            double.parse(element.qty.toString());
                      }
                      else if(element.offertype=="Buy"){
                         total = double.parse(MathHelper().getPercentageAmount(double.parse(element.price.toString()), ref)) *
                            double.parse(element.qty.toString());
                      }
                    }

                    double adTotal=0.0;
                    double pTotal=double.parse(element.qty.toString())*double.parse(element.packaging.toString());
                    packTotal=packTotal+pTotal;

                    if(element.addonstotal!=null || element.addonstotal.toString()!='null'){
                      adTotal=double.parse(element.addonstotal.toString());
                    }
                    subTotal = subTotal + total+adTotal;
                  });
                  if(state.entity.response=="Success" && state.entity.deliverylist!.length!=0){

                    pickUpId=state.entity.deliverylist![0].pickupreferenceid.toString();
                    dropId=state.entity.deliverylist![0].dropreferenceid.toString();
                    double dropTime=state.entity.deliverylist![0].dropoff!.toDouble();
                    double pickup=state.entity.deliverylist![0].pickup!.toDouble();
                    // print("deleverydetails"+dropTime.toString()+pickup.toString());
                    estTime=dropTime+pickup;
                    distance=state.entity.deliverylist![0].distance!.toDouble();
                     del=state.entity.deliverylist![0].deliveryCharge!.toDouble();
                     // gst=state.entity.deliverylist![0].deliveryChargeBreakup!.totalGstAmount!.toDouble();
                     gst=double.parse(MathHelper().getGstPercentageAmount(subTotal,ref));
                    grandTotal=grandTotal+del+gst+subTotal+packTotal;
                    print("deleverydetails"+grandTotal.toString());
                  }
                  return ListView(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 2.h,top: 1.h,bottom: 0.5.h),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Restaurant',style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight,
                                fontSize: 12.sp
                              ),),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(left: 2.h,right: 2.h),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(1.h),
                                child: CachedNetworkImage(imageUrl:ApiConstant.BASE_URL+state.entity.restaurantdetails![0].profileurl.toString(),
                                  fit: BoxFit.cover,
                                  width: 100,
                                  height: 100,
                                  errorWidget: (context, url, error) => Container(color: Colors.grey,),
                                ),
                              ),
                              title: Text(
                                state.entity.restaurantdetails![0].profilename.toString(),
                                style: GoogleFonts.ptSansCaption(
                                    textStyle: TextStyle(
                                        color: ColorConstants.secondaryColorLight,
                                        fontWeight: FontWeight.w400
                                    )
                                ),
                              ),
                              subtitle:Text(
                                state.entity.restaurantdetails![0].city.toString(),
                                style: GoogleFonts.ptSansCaption(
                                    textStyle: TextStyle(
                                        color: ColorConstants.secondaryColorLight,
                                        fontWeight: FontWeight.w400
                                    )
                                ),
                              ) ,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 2.h,right: 2.h),
                            child: Divider(
                              color: ColorConstants.secondaryColorLight,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 2.h,top: 1.h,bottom: 0.5.h),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Products',style: GoogleFonts.ptSansCaption(
                                  color: ColorConstants.secondaryColorLight,
                                  fontSize: 12.sp
                              ),),
                            ),
                          ),
                          Container(
                              padding: EdgeInsets.only(
                                right: 0.h,
                                left: 0.h,
                              ),
                              color: ColorConstants.primaryColorDark,
                              width: double.infinity,
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: state.entity.cartlist!.length,
                                  itemBuilder: (
                                    BuildContext context,
                                    int index,
                                  ) {
                                    String price=double.parse(
                                        MathHelper().getPercentageAmount(double.parse(state
                                            .entity.cartlist![index].price
                                            .toString()), ref)
                                    ).toString();
                                    double total = double.parse(
                                      MathHelper().getPercentageAmount(double.parse(state
                                          .entity.cartlist![index].price
                                          .toString()), ref)
                                        ) *
                                        double.parse(state
                                            .entity.cartlist![index].qty
                                            .toString());
                                    if(state.entity.cartlist![index].offertype!=null){
                                      if(state.entity.cartlist![index].offertype=="Dis"){
                                        total = double.parse(
                                            MathHelper().getPercentageAmount(double.parse(state
                                                .entity.cartlist![index].price
                                                .toString()), ref)
                                        ) *
                                            double.parse(state
                                                .entity.cartlist![index].qty
                                                .toString());
                                        price=MathHelper().getPercentageAmount(double.parse(state
                                            .entity.cartlist![index].price
                                            .toString()), ref);




                                        if(double.parse(state.entity.cartlist![index].minordervalue.toString())<total){
                                          total = double.parse(
                                              MathHelper().getDiscountAmount(double.parse(state
                                                  .entity.cartlist![index].price
                                                  .toString()),double.parse(state
                                                  .entity.cartlist![index].discountpercentage
                                                  .toString()), ref)
                                          ) *
                                              double.parse(state
                                                  .entity.cartlist![index].qty
                                                  .toString());
                                          price=double.parse(
                                              MathHelper().getDiscountAmount(double.parse(state
                                                  .entity.cartlist![index].price
                                                  .toString()),double.parse(state
                                                  .entity.cartlist![index].discountpercentage
                                                  .toString()), ref)
                                          ).toString();

                                        }

                                      }
                                      else if(state.entity.cartlist![index].offertype=="Flat"){
                                        total = double.parse(
                                            MathHelper().getPercentageAmount(double.parse(state
                                                .entity.cartlist![index].flatamount
                                                .toString()), ref)
                                        ) *
                                            double.parse(state
                                                .entity.cartlist![index].qty
                                                .toString());
                                        price=double.parse(
                                            MathHelper().getPercentageAmount(double.parse(state
                                                .entity.cartlist![index].flatamount
                                                .toString()), ref)
                                        ).toString();
                                      }
                                      else if(state.entity.cartlist![index].offertype=="Buy"){
                                        total = double.parse(
                                            MathHelper().getPercentageAmount(double.parse(state
                                                .entity.cartlist![index].price
                                                .toString()), ref)
                                        ) *
                                            double.parse(state
                                                .entity.cartlist![index].qty
                                                .toString());
                                        price=double.parse(
                                            MathHelper().getPercentageAmount(double.parse(state
                                                .entity.cartlist![index].price
                                                .toString()), ref)
                                        ).toString();
                                      }
                                    }
                                    double addTotal=double.parse(state.entity.cartlist![index].addonstotal.toString());
                                    total=total+addTotal;
                                    return Padding(
                                      padding: EdgeInsets.only(
                                          bottom: 0.1.h, left: 2.h, right: 2.h),
                                      child: Container(
                                        padding: EdgeInsets.only(
                                            top: 1.5.h,
                                            bottom: 1.5.h,
                                            left: 1.5.h),
                                        color: ColorConstants.primaryColorDark,
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 4,
                                                  child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.start,
                                                      children: [
                                                        Container(
                                                            width: 6.5.h,
                                                            height: 6.5.h,
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(5),
                                                              child: Image.network(
                                                                ApiConstant
                                                                        .BASE_URL +
                                                                    state
                                                                        .entity
                                                                        .cartlist![
                                                                            index]
                                                                        .imageurl
                                                                        .toString(),
                                                                fit: BoxFit.fill,
                                                                errorBuilder:(context, error, stackTrace) => Container(color: Colors.grey,),
                                                              ),
                                                            )),
                                                        SizedBox(width: 1.h),
                                                        Expanded(
                                                          child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SmallText(state
                                                                    .entity
                                                                    .cartlist![index]
                                                                    .foodname
                                                                    .toString()+"  "+state.entity
                                                                    .cartlist![index]
                                                                    .qtyname
                                                                    .toString()),
                                                                Container(
                                                                  child: state.entity.cartlist![index].addons.toString()==""?Container():
                                                                  Text(
                                                                    state
                                                                        .entity
                                                                        .cartlist![
                                                                    index]
                                                                        .addons
                                                                        .toString(),
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      textStyle: TextStyle(
                                                                          color: Colors
                                                                              .grey,
                                                                          fontSize:
                                                                          10.sp,
                                                                          letterSpacing:
                                                                          0.4,
                                                                          height:
                                                                          .18.h),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Text(
                                                                  "₹" +
                                                                      price.toString(),
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    textStyle: TextStyle(
                                                                        color: Colors
                                                                            .green,
                                                                        fontSize:
                                                                        10.sp,
                                                                        letterSpacing:
                                                                        0.4,
                                                                        height:
                                                                        .18.h),
                                                                  ),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.only(right: 2.h),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        Column(
                                                          children: [
                                                            Container(
                                                              padding:
                                                              EdgeInsets.all(
                                                                  .2.h),
                                                              decoration:
                                                              BoxDecoration(
                                                                shape:
                                                                BoxShape.circle,
                                                                color: Color(
                                                                    0x40C4C4C4),
                                                              ),
                                                              child: InkWell(
                                                                onTap: () {
                                                                  int qty = int
                                                                      .parse(state
                                                                      .entity
                                                                      .cartlist![
                                                                  index]
                                                                      .qty
                                                                      .toString());
                                                                  qty = qty + 1;
                                                                  ref
                                                                      .read(getcartProvider
                                                                      .notifier)
                                                                      .updateCart(
                                                                      context,
                                                                      qty
                                                                          .toString(),
                                                                      state
                                                                          .entity
                                                                          .cartlist![
                                                                      index]
                                                                          .id
                                                                          .toString());
                                                                },
                                                                child: Icon(
                                                                  Icons.add,
                                                                  color: ColorConstants
                                                                      .secondaryColorLight,
                                                                  size: 3.h,
                                                                ),
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                              EdgeInsets.only(
                                                                  top: 0.5.h,
                                                                  bottom:
                                                                  0.5.h),
                                                              child: Container(
                                                                  padding:
                                                                  EdgeInsets
                                                                      .all(
                                                                      .5.h),
                                                                  decoration:
                                                                  BoxDecoration(
                                                                    shape: BoxShape
                                                                        .circle,
                                                                    color: ColorConstants
                                                                        .secondaryColorLight,
                                                                  ),
                                                                  child: Padding(
                                                                    padding:
                                                                    EdgeInsets
                                                                        .all(0.2
                                                                        .h),
                                                                    child: Text(
                                                                      state
                                                                          .entity
                                                                          .cartlist![
                                                                      index]
                                                                          .qty
                                                                          .toString(),
                                                                      style: TextStyle(
                                                                          color: ColorConstants
                                                                              .primaryColorDark,
                                                                          fontSize:
                                                                          13.sp),
                                                                    ),
                                                                  )),
                                                            ),
                                                            InkWell(
                                                              onTap: () {
                                                                int qty = int.parse(
                                                                    state
                                                                        .entity
                                                                        .cartlist![
                                                                    index]
                                                                        .qty
                                                                        .toString());
                                                                if (qty != 0) {
                                                                  qty = qty - 1;
                                                                  ref
                                                                      .read(getcartProvider
                                                                      .notifier)
                                                                      .updateCart(
                                                                      context,
                                                                      qty
                                                                          .toString(),
                                                                      state
                                                                          .entity
                                                                          .cartlist![
                                                                      index]
                                                                          .id
                                                                          .toString());
                                                                }
                                                              },
                                                              child: Container(
                                                                padding:
                                                                EdgeInsets.all(
                                                                    .2.h),
                                                                decoration:
                                                                BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Color(
                                                                      0x40C4C4C4),
                                                                ),
                                                                child: Icon(
                                                                  Icons.remove,
                                                                  color: ColorConstants
                                                                      .secondaryColorLight,
                                                                  size: 3.h,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      flex:3,
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.end,
                                                        crossAxisAlignment: CrossAxisAlignment.end,
                                                        children: [
                                                          Container(
                                                            child: state.entity.cartlist![index].addons==""?Container():
                                                            Align(
                                                              alignment: Alignment.centerLeft,
                                                              child: Text(
                                                                "Ad ons (gst incl) : " +
                                                                    "₹" +
                                                                    MathHelper().getDecimal(state.entity.cartlist![index].addonstotal.toString()),
                                                                style: TextStyle(
                                                                    color: ColorConstants.secondaryColorLight,
                                                                    fontSize: 9.sp,
                                                                    letterSpacing:
                                                                    0.4,
                                                                    height: .18.h),
                                                              ),
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment: Alignment.centerLeft,
                                                            child: Text(
                                                              "Total : " +
                                                                  "₹" +
                                                                  MathHelper().getDecimal(total
                                                                      .toString()),
                                                              style: TextStyle(
                                                                  color: ColorConstants.secondaryColorLight,
                                                                  fontSize: 9.sp,
                                                                  letterSpacing:
                                                                  0.4,
                                                                  height: .18.h),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Expanded(flex:2,child: Container(
                                                      child: Align(
                                                        alignment: Alignment.centerRight,
                                                        child: InkWell(
                                                          onTap: (){
                                                            showModalBottomSheet(
                                                              backgroundColor: Colors.transparent,
                                                              isScrollControlled: true,
                                                              context: context,
                                                              builder: (_) => CartBottomSheet(
                                                                foodId: state.entity.cartlist![index].foodid.toString(),
                                                                rid: state.entity.cartlist![index].rid.toString(),
                                                                rLoginId: state.entity.cartlist![index].rloginid.toString(),
                                                                postId: state.entity.cartlist![index].postid.toString(),
                                                                screen: "cart",
                                                                cartId: state.entity.cartlist![index].id.toString(),
                                                              ),
                                                            );
                                                          },
                                                          child: Padding(
                                                            padding: EdgeInsets.only(left: 2.h,right: 2.h,top: 1.h),
                                                            child: Text("Edit",style: GoogleFonts.ptSansCaption(
                                                              color: ColorConstants.secondaryColorLight,
                                                              fontSize: 12.sp,
                                                            ),),
                                                          ),
                                                        ),
                                                      ),
                                                    ))
                                                  ],
                                                ),

                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  })),
                          SizedBox(
                            height: 2.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 2.h,top: 1.h,bottom: 0.5.h),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Payment Type',style: GoogleFonts.ptSansCaption(
                                  color: ColorConstants.secondaryColorLight,
                                  fontSize: 12.sp
                              ),),
                            ),
                          ),
                          Consumer(
                            builder: (context, ref, child) {
                              String paymentType =
                                  ref.watch(paymentTypeProvider);
                              return Column(
                                children: <Widget>[
                                  Theme(
                                    data: Theme.of(context).copyWith(
                                        unselectedWidgetColor:
                                            ColorConstants.darkGery),
                                    child: RadioListTile(
                                      activeColor:
                                          ColorConstants.secondaryColorLight,
                                      title: Text("Online Payment",
                                          style: GoogleFonts.ptSansCaption(
                                            textStyle: TextStyle(
                                                color: ColorConstants
                                                    .secondaryColorLight)
                                          )),
                                      value: "Online Payment",
                                      onChanged: (value) {
                                        ref
                                            .read(paymentTypeProvider.notifier)
                                            .state = value.toString();
                                      },
                                      groupValue: paymentType,
                                    ),
                                  ),
                                  // Theme(
                                  //   data: Theme.of(context).copyWith(
                                  //       unselectedWidgetColor:
                                  //           ColorConstants.darkGery),
                                  //   child: RadioListTile(
                                  //     title: Text(
                                  //       "Online Payment",
                                  //       style: GoogleFonts.ptSansCaption(
                                  //           textStyle: TextStyle(
                                  //               color: ColorConstants
                                  //                   .secondaryColorLight)
                                  //       ),
                                  //     ),
                                  //     value: "Online Payment",
                                  //     activeColor:
                                  //         ColorConstants.secondaryColorLight,
                                  //     onChanged: (value) {
                                  //       ref
                                  //           .read(paymentTypeProvider.notifier)
                                  //           .state = value.toString();
                                  //     },
                                  //     groupValue: paymentType,
                                  //   ),
                                  // ),
                                ],
                              );
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 3.h, right: 3.h),
                            child: Divider(
                              color: ColorConstants.secondaryColorLight,
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(
                                left: 4.h, right: 4.h, top: 1.h),
                            child: Container(
                              // height: 4.h,
                              width: double.infinity,
                              padding: EdgeInsets.only(left: 2.h, right: 2.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                // color: ColorConstants.darkGery,
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SmallText('Delivery address'),
                                      InkWell(
                                        onTap: () {
                                          Get.to(ViewAddress());
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: ColorConstants.darkGery,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(1.h))),
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                                left: 0.7.h,
                                                right: 0.7.h,
                                                top: 0.2.h,
                                                bottom: 0.2.h),
                                            child: Text(
                                              'Select address',
                                              style: GoogleFonts.poppins(
                                                  textStyle: TextStyle(
                                                      color: ColorConstants
                                                          .secondaryColorLight,
                                                      fontSize: 8.sp,
                                                      letterSpacing: 0.4,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      height: .18.h)),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  Consumer(
                                    builder: (context, ref, child) {
                                      final defaultAddress =
                                          ref.watch(defaultAddressProvider);
                                      if (defaultAddress == null) {
                                        print("defaultaddressnill");
                                        return Container();
                                      } else if (defaultAddress != null) {
                                        print("defaultaddress"+defaultAddress.streetAddress1.toString());
                                        if (defaultAddress.apartmentAddress.toString() == "null" ||
                                            defaultAddress.apartmentAddress == null) {
                                          print("gettingaddress");
                                          return Container();
                                        } else if (defaultAddress.apartmentAddress.toString() !=
                                                "null" ||
                                            defaultAddress.apartmentAddress != null) {
                                          getLocAndSubLoc();
                                          return Column(
                                            children: [
                                              Align(
                                                alignment: Alignment.topLeft,
                                                child: Text(
                                                  defaultAddress.name
                                                      .toString(),
                                                  style: TextStyle(
                                                    color: Color(0xFFC4C4C4),
                                                    fontSize: 9.sp,
                                                    letterSpacing: 0.4,
                                                    height: .18.h,
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topLeft,
                                                child: Text(
                                                  locality.toString()+","+subLocality.toString()
                                                      .toString(),
                                                  style: TextStyle(
                                                    color: Color(0xFFC4C4C4),
                                                    fontSize: 9.sp,
                                                    letterSpacing: 0.4,
                                                    height: .18.h,
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topLeft,
                                                child: Text(
                                                  defaultAddress.apartmentAddress
                                                          .toString() +
                                                      "," +
                                                      defaultAddress.streetAddress1
                                                          .toString() +
                                                      "," +
                                                      defaultAddress.streetAddress1
                                                          .toString() +
                                                      "," +
                                                      defaultAddress.landmark
                                                          .toString() +
                                                      "," +
                                                      defaultAddress.pincode
                                                          .toString(),
                                                  style: TextStyle(
                                                    color: Color(0xFFC4C4C4),
                                                    fontSize: 9.sp,
                                                    letterSpacing: 0.4,
                                                    height: .18.h,
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topLeft,
                                                child: Text(
                                                  defaultAddress.contactno
                                                      .toString(),
                                                  style: TextStyle(
                                                    color: Color(0xFFC4C4C4),
                                                    fontSize: 9.sp,
                                                    letterSpacing: 0.4,
                                                    height: .18.h,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }
                                      }
                                      return Container();
                                    },
                                  ),
                                  SizedBox(
                                    height: 3.h,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 3.h, right: 3.h),
                            child: Divider(
                              color: ColorConstants.secondaryColorLight,
                            ),
                          ),
                         delivery.value==false? Container(
                            margin: EdgeInsets.only(left: 3.h,right: 3.h,top: 2.h,bottom: 2.h),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.redAccent
                            ),
                            child: ListTile(
                              title: Text("Important Message *",style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.primaryColorDark
                              ),),
                              subtitle: Text(state.entity.message.toString(),
                                  style: GoogleFonts.ptSansCaption(
                                      color: ColorConstants.darkGery
                                  )
                              ),
                            ),
                          ):SizedBox(),
                          Padding(
                            padding: EdgeInsets.only(
                                left: 4.h, right: 4.h, top: 3.h),
                            child: Container(
                              // height: 4.h,
                              width: double.infinity,
                              padding: EdgeInsets.only(left: 2.h, right: 2.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                // color: ColorConstants.darkGery,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                 Container(
                                   child:delivery.value==true? Column(
                                     children: [
                                       SizedBox(
                                         height: 1.h,
                                       ),
                                       Row(
                                         mainAxisAlignment:
                                         MainAxisAlignment.spaceBetween,
                                         children: [
                                           SmallText('Est. Time'),
                                           SmallText("${estTime} Min")
                                         ],
                                       ),
                                       SizedBox(
                                         height: 1.h,
                                       ),
                                       Row(
                                         mainAxisAlignment:
                                         MainAxisAlignment.spaceBetween,
                                         children: [
                                           SmallText('Total distance'),
                                           SmallText("${distance} Km")
                                         ],
                                       ),

                                       SizedBox(
                                         height: 1.h,
                                       ),
                                       Row(
                                         mainAxisAlignment:
                                         MainAxisAlignment.spaceBetween,
                                         children: [
                                           SmallText(
                                             'Delivery charge',
                                           ),
                                           Text(
                                             "₹ "+ MathHelper().getDecimal(del.toString()),
                                             style: TextStyle(
                                                 color: ColorConstants
                                                     .secondaryColorLight,
                                                 fontSize: 10.sp,
                                                 letterSpacing: 0.4,
                                                 height: .18.h,
                                                 fontWeight: FontWeight.bold),
                                           )
                                         ],
                                       ),
                                       // SizedBox(
                                       //   height: 1.h,
                                       // ),
                                       // Row(
                                       //   mainAxisAlignment:
                                       //   MainAxisAlignment.spaceBetween,
                                       //   children: [
                                       //     SmallText('Product Total'),
                                       //     SmallText("₹ "+MathHelper().getDecimal(subTotal.toString()))
                                       //   ],
                                       // ),
                                       // SizedBox(
                                       //   height: 1.5.h,
                                       // ),
                                       SizedBox(
                                         height: 1.h,
                                       ),
                                       Row(
                                         mainAxisAlignment:
                                         MainAxisAlignment.spaceBetween,
                                         children: [
                                           SmallText(
                                             'Gst (cgst + sgst)',
                                           ),
                                           Text(
                                             "₹ "+MathHelper().getDecimal(gst.toString()),
                                             style: TextStyle(
                                                 color: ColorConstants
                                                     .secondaryColorLight,
                                                 fontSize: 10.sp,
                                                 letterSpacing: 0.4,
                                                 height: .18.h,
                                                 fontWeight: FontWeight.bold),
                                           )
                                         ],
                                       ),
                                       SizedBox(
                                         height: 1.h,
                                       ),
                                       Row(
                                         mainAxisAlignment:
                                         MainAxisAlignment.spaceBetween,
                                         children: [
                                           SmallText(
                                             'Packaging Price',
                                           ),
                                           Text(
                                             "₹ "+MathHelper().getDecimal(packTotal.toString()),
                                             style: TextStyle(
                                                 color: ColorConstants
                                                     .secondaryColorLight,
                                                 fontSize: 10.sp,
                                                 letterSpacing: 0.4,
                                                 height: .18.h,
                                                 fontWeight: FontWeight.bold),
                                           )
                                         ],
                                       ),


                                     ],
                                   ):SizedBox(),
                                 ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      SmallText('Product Total'),
                                      SmallText("₹ "+MathHelper().getDecimal(subTotal.toString()))
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.5.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.only(
                                          bottom: 0
                                              .h, // Space between underline and text
                                        ),
                                        decoration: BoxDecoration(
                                            border: Border(
                                                bottom: BorderSide(
                                          color: ColorConstants
                                              .secondaryColorLight,
                                          width: 1.2, // Underline thickness
                                        ))),
                                        child: Text(
                                          ' Grand Total',
                                          style: TextStyle(
                                            color: ColorConstants
                                                .secondaryColorLight,
                                            fontSize: 14.sp,
                                            letterSpacing: 0.4,
                                            height: .18.h,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.only(
                                          bottom: 0
                                              .h, // Space between underline and text
                                        ),
                                        decoration: BoxDecoration(
                                            border: Border(
                                                bottom: BorderSide(
                                          color: ColorConstants
                                              .secondaryColorLight,
                                          width: 1.2, // Underline thickness
                                        ))),
                                        child: Text(
                                          MathHelper().getDecimal(grandTotal.toString()),
                                          style: TextStyle(
                                            color: ColorConstants
                                                .secondaryColorLight,
                                            fontSize: 14.sp,
                                            letterSpacing: 0.4,
                                            height: .18.h,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 3.h, right: 3.h),
                            child: Divider(
                              color: ColorConstants.secondaryColorLight,
                            ),
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          Center(
                            child: Container(
                                height: 5.h,
                                margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: ()async {
                                    if(
                                        ref.read(defaultAddressProvider.notifier).state.streetAddress1==null){
                                      CustomToast().messageToast("Select your delivery Address");
                                    }
                                    else{
                                      Get.to(PhonePePayment(
                                        cartEntity: state.entity,
                                        total: grandTotal.toString(),
                                        deliveryCharge: del.toString(),
                                      ));
                                    }



                                  },
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 3.h,
                                      right: 3.h,
                                    ),
                                    child: Text(
                                      "Place Order",
                                      style: TextStyle(
                                          color:
                                              ColorConstants.primaryColorDark,
                                          fontSize: 13.sp),
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:delivery.value==false ? Colors.grey:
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
                          ),
                        ],
                      ),
                    ],
                  );
                } else if (state.entity.response == "Success" &&
                    state.entity.cartlist!.length == 0) {
              WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                ref.read(fabVisibilityProvider.notifier).state=false;
                ref.read(containerVisibleProvider.notifier).state=false;
              });
                  return Container(
                    child: Center(
                      child: Text("No Items Found"),
                    ),
                  );
                } else if (state.entity.response == "Warning") {
                  return Container(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Text(
                          //   state.entity.message.toString(),
                          //   style: TextStyle(
                          //       color: ColorConstants.secondaryColorLight),
                          // ),
                          // Image.asset('Assets/emptycart.png'),
                          // SizedBox(
                          //   height: 2.h,
                          // ),
                          Text("Add Products To Cart",
                              style: GoogleFonts.ptSansCaption(
                                textStyle: TextStyle(
                                  fontSize: 15.sp,
                                    color: ColorConstants.secondaryColorLight)
                              )),
                        ],
                      ),
                    ),
                  );
                }
              } else if (state is GetCartInitial ||
                  state is GetCartLoading ||
                  state is GetCartError) {
                return Container(
                  child: ListTileShimmer(),
                );
              }
              return Container(
                child: ListTileShimmer()
              );
            },
          ),
        ));
  }
}
