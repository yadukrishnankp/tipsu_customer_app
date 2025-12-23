import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Helper/MathHelper.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/OrderDetalisState.dart';
import 'package:tipsu_user_app/Presntation/widgets/shimmer/ListTileShimmer.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:tuple/tuple.dart';

import '../../../Domain/model/get_order_list_entity.dart';
import '../../../Helper/InvoiceGenerator.dart';
import '../../../Helper/location_helper.dart';

class OrderDetails extends StatefulHookConsumerWidget {
  final GetOrderListOrderlist entity;
  const OrderDetails({Key? key, required this.entity}) : super(key: key);

  ConsumerState<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends ConsumerState<OrderDetails> {
  OrderDetailsFamily? orderDetailsFamily;


@override
  void initState() {
    // TODO: implement initState
   orderDetailsFamily=OrderDetailsFamily(orderId: widget.entity.id.toString(),
      rid: widget.entity.rid.toString(),
      rloginId: widget.entity.rloginid.toString(),
      rferenceId: widget.entity.referenceid.toString());
    super.initState();
  }




  @override
  Widget build(BuildContext context) {
  final locality=useState("");
  final subLocality=useState("");
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Order Details',
          style: TextStyle(color: ColorConstants.secondaryColorLight),
        ),
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: ColorConstants.secondaryColorLight,
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body:
        Consumer(builder: (context, ref, child) {
          OrderDetailsState state=ref.watch(getOrderDetailsProvider(orderDetailsFamily!));
          if(state is OrderDetailsResult){
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
              LatLng latLng=LatLng( double.parse(state.entity.orderdetails ![0].lat.toString()),
                double.parse(state.entity.orderdetails![0].long.toString())
              );
              print(double.parse(state.entity.orderdetails![0].lat.toString()));
              Tuple2 t2=await LocationHelper().getAddress(latLng);
              locality.value=t2.item1[0].toString();
              subLocality.value=t2.item2[0].toString()+","+t2.item2[1].toString();
            });
            String addOns="";
            double total=double.parse(state.entity.orderdetails![0].amountaftercomm.toString())+
                double.parse(state.entity.orderdetails![0].gsttotal.toString())+
                double.parse(state.entity.orderdetails![0].packingcharge.toString())+
                double.parse(state.entity.orderdetails![0].deliverycharge.toString())
          ;
            if(state.entity.addons!.length!=0){
              state.entity.addons!.forEach((element) {
                addOns=addOns+"${element.title.toString()},";
              });
            }
            return       Container(
              color: ColorConstants.primaryColorDark,
              child: ListView(
                // physics: NeverScrollableScrollPhysics(),
                // shrinkWrap: true,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 3.h),
                          child: Row(
                            children: [
                              Container(
                                // color: Colors.grey,
                                height: 7.h,
                                child: Icon(
                                  Icons.restaurant_menu,
                                  color: ColorConstants.secondaryColorLight,
                                  size: 5.h,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(top: 1.h, left: 0.3.h),
                                height: 7.h,
                                // color: Colors.grey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.entity.resataurantdetails![0].restaurantname.toString(),
                                      style: TextStyle(
                                          fontSize: 17,
                                          color: ColorConstants.secondaryColorLight,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    SizedBox(
                                      height: 0.4.h,
                                    ),
                                    Text(
                                      state.entity.resataurantdetails![0].city.toString(),
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: ColorConstants.secondaryColorLight,
                                          fontWeight: FontWeight.w300),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 3.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Your Order",
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500),
                              ),
                              InkWell(
                                onTap: () async{
                                  // Generate PDF content
                                  final pdf = await InvoiceGenerator().generatePDF(context,state.entity);

                                  File file=await InvoiceGenerator().saveDocument(name: state.entity.orderdetails![0].referenceid.toString()+DateTime.now().toString(), pdf: pdf);

                                  InvoiceGenerator().openFile(file);



                                  // Optional: Open the PDF using a PDF viewer
                                  // OpenFile.open(path);  // Uncomment this line if you want to open the generated PDF
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 2.h),
                                  height: 4.h,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: ColorConstants.lightGrey, width: 1.5),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Center(
                                      child: Text(
                                        "Download Invoice",
                                        style: TextStyle(color: ColorConstants.lightGrey,),
                                      )),
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        ListView.separated(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (BuildContext context, int index) {
                              double total=0;
                              // total=double.parse(state.entity.foodlist![index].qty.toString())*double.parse(state.entity.foodlist![index]..toString());
                              return
                                Container(
                                  // padding: EdgeInsets.symmetric(
                                  //     horizontal: 2.h, vertical: 1.h),
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 3.h, vertical: 1.h),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                    // color: ColorConstants.darkGery,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        state.entity.foodlist![index].foodname.toString(),
                                        style: TextStyle(
                                            fontSize: 17,
                                            color: ColorConstants.lightGrey,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        height: 1.h,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Qty : ${state.entity.foodlist![index].qty.toString()}",
                                            style: TextStyle(
                                                fontSize: 15,
                                                color: ColorConstants.lightGrey,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          // Text(
                                          //   total.toString(),
                                          //   style: TextStyle(
                                          //       fontSize: 17,
                                          //       fontWeight: FontWeight.w500,
                                          //     color: ColorConstants.lightGrey,),
                                          // ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                            },
                            separatorBuilder: (BuildContext context, int index) {
                              return Padding(
                                padding: EdgeInsets.only(left: 2.h,right: 2.h),
                                child: Divider(
                                  color: ColorConstants.secondaryColorLight,
                                ),
                              );
                            },
                            itemCount: state.entity.foodlist!.length),
                        Padding(
                          padding: EdgeInsets.only(left: 2.h,right: 2.h),
                          child: Divider(
                            color: ColorConstants.secondaryColorLight,
                          ),
                        ),
                       state.entity.addons!.length!=0? Column(
                          children: [
                            Container(
                              margin: EdgeInsets.only(left: 3.h,right: 3.h,top: 1.h),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Addons : ",
                                      style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 15, fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  SizedBox(height: .5.h,),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      addOns,
                                      style: TextStyle(
                                          color: ColorConstants.secondaryColorLight,
                                          fontSize: 15, fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 2.h,right: 2.h),
                              child: Divider(
                                color: ColorConstants.secondaryColorLight,
                              ),
                            ),
                          ],
                        ):SizedBox()
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 3.h, vertical: 3.h),
                      // height: 2.h,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Order Details",
                            style: TextStyle(
                                color: Colors.grey,
                                fontSize: 17, fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 2.5.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total",
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                              Text(
                                state.entity.orderdetails![0].amountaftercomm.toString(),
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Tax",
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                              Text(
                                  // state.entity.orderdetails![0].gsttotal.toString(),
                                MathHelper().getDecimal(state.entity.orderdetails![0].gsttotal.toString()),
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Packing charge",
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                              Text(
                                state.entity.orderdetails![0].packingcharge.toString(),
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Delivery charge",
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                              Text(
                                state.entity.orderdetails![0].deliverycharge.toString(),
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Grand Total",
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 17, fontWeight: FontWeight.w500),
                              ),
                              Text(
                                MathHelper().getDecimal(total.toString()),
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Divider(
                            color: ColorConstants.secondaryColorLight,
                          ),
                          SizedBox(
                            height: 1.5.h,
                          ),
                          Text(
                            "Order Details",
                            style: TextStyle(
                                color: Colors.grey,
                                fontSize: 17, fontWeight: FontWeight.w500),
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Order Number :",
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                              Text(
                                state.entity.orderdetails![0].id.toString(),
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 1.5.h,
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Order Type :",
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                              Text(
                                state.entity.orderdetails![0].paymenttype.toString(),
                                style: TextStyle(
                                    color: ColorConstants.secondaryColorLight,
                                    fontSize: 15, fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),

                          SizedBox(height: 3.h,),
                          Divider(
                            color: ColorConstants.secondaryColorLight,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 1.h, vertical: 2.h),
                            width: double.infinity,

                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                // color: ColorConstants.darkGery
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Delivered Details :",
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 17, fontWeight: FontWeight.w500),
                                ),
                                SizedBox(
                                  height: 1.5.h,
                                ),
                                Text(
                                  state.entity.orderdetails![0].name.toString(),
                                  style: TextStyle(
                                      fontSize: 15,
                                      color: ColorConstants.lightGrey,
                                      fontWeight: FontWeight.w400),
                                ),
                                SizedBox(height: 1.h,),
                                Text(
                                  state.entity.orderdetails![0].apartmentAddress.toString()+","+
                                      state.entity.orderdetails![0].streetAddress1.toString()+","+
                                      state.entity.orderdetails![0].streetAddress2.toString()+","+
                                      state.entity.orderdetails![0].contactno.toString(),
                                  style: TextStyle(
                                      fontSize: 15,
                                      color: ColorConstants.lightGrey,
                                      fontWeight: FontWeight.w400),
                                ),
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    locality.value.toString()+","+subLocality.value.toString()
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
                            ),
                          ),
                          Divider(
                            color: ColorConstants.secondaryColorLight,
                          ),
                          SizedBox(
                            height: 1.5.h,
                          ),
                        ],
                      ),
                    )
                  ]),
            );

        }
          else if(state is OrderDetailsLoading || state is OrderDetailsInitial || state is OrderDetailsError){
            return Container(
              child: ListTileShimmer(),
            );
          }
          return  Container(
            child: ListTileShimmer(),
          );
        },)
    );
  }
}