import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/cupertino.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/controller/ViewAddressController.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import '../../Home/state/FetchLocationState.dart';
import '../state/GetAddressListState.dart';
import 'AddAddress.dart';
import 'GoogleMapScreen.dart';

class ViewAddress extends ConsumerWidget {
  ViewAddress({Key? key}) : super(key: key);
  ViewAddressController _controller = ViewAddressController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        title: Text(
          "My Address",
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
        // iconTheme: IconThemeData(
        //   color: Colors.black, //change your color here
        // ),
      ),
      body: ListView(
        children: [
          Container(
            color: ColorConstants.primaryColorDark,
            child: Container(
              margin: EdgeInsets.only(left: 3.h, top: 0.5.h, right: 3.h),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      // if (ref.read(locationProvider.notifier).currentPosition==null||
                      //     ref.read(locationProvider.notifier).currentPosition=='null') {
                      //   print("jooo");
                      //   ref.read(locationProvider.notifier).getCurrentPosition();
                      // }
                      // else{
                      //   Get.to(GoogleMapScreen());
                      // }
                      Get.to(AddAddress());

                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.add,
                          color: ColorConstants.secondaryColorLight,
                        ),
                        Text(
                          'Add Address',
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: ColorConstants.secondaryColorLight),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                ],
              ),
            ),
          ),
          Consumer(
            builder: (context, ref, child) {
              GetAddressListState state = ref.watch(getAddressListProvider);
              if (state is GetAddressListResult) {
                if (state.entity.response == "Success") {
                  return Container(
                    child: Padding(
                      padding: EdgeInsets.only(left: 2.h, right: 2.h),
                      child: ListView.separated(
                        itemCount: state.entity.addresslist!.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: ()async {
                              _controller.setDefaultAddress(
                                  state.entity.addresslist![index], ref).then((value) => Get.back());
                            },
                            child: Container(
                              color: ColorConstants.primaryColorDark,
                              child: ListTile(
                                leading: Container(
                                  height: 4.h,
                                  width: 4.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(1.h),
                                    color: Colors.grey,
                                  ),
                                  child: state.entity.addresslist![index].addresstype.toString()=="Home"?
                                  Icon(
                                    CupertinoIcons.home,
                                    color: Colors.black,
                                  ):Icon(
                                    Icons.work,
                                    color: Colors.black,
                                  ),
                                ),
                                title: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(bottom: 0.3.h),
                                      child: Text(
                                        state.entity.addresslist![index]
                                            .addresstype
                                            .toString(),
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w400,
                                            color: ColorConstants
                                                .secondaryColorLight),
                                      ),
                                    ),
                                    state.entity.addresslist![index].name
                                                .toString() ==
                                            ""
                                        ? Container(
                                            height: 0,
                                          )
                                        : Text(
                                            state
                                                .entity.addresslist![index].name
                                                .toString(),
                                            style: TextStyle(
                                                fontSize: 12.sp,
                                                color: ColorConstants
                                                    .secondaryColorLight,
                                                fontWeight: FontWeight.w400),
                                          ),
                                    Text(
                                      state.entity.addresslist![index].apartmentAddress
                                              .toString() +
                                          "," +
                                          state.entity.addresslist![index].streetAddress1
                                              .toString() +
                                          "," +
                                          state.entity.addresslist![index].streetAddress2
                                              .toString() +
                                          "," +
                                          state.entity.addresslist![index]
                                              .landmark
                                              .toString() +
                                          "," +
                                          state.entity.addresslist![index]
                                              .pincode
                                              .toString(),
                                      style: TextStyle(
                                          fontSize: 11.sp,
                                          color: ColorConstants
                                              .secondaryColorLight,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      state.entity.addresslist![index].contactno
                                          .toString(),
                                      style: TextStyle(
                                          fontSize: 11.sp,
                                          color: ColorConstants
                                              .secondaryColorLight,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            top: 0.5.h, bottom: 0.2.h),
                                        child: InkWell(
                                          onTap: (){
                                            _controller.deleteAddress(context, ref, state.entity.addresslist![index].id.toString());
                                          },
                                          child: CircleAvatar(
                                            radius: 1.5.h,
                                            backgroundColor: Colors.grey,
                                            child: Icon(
                                              Icons.delete,
                                              color: ColorConstants
                                                  .secondaryColorLight,
                                              size: 2.h,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider(
                            color: ColorConstants.secondaryColorLight,
                          );
                        },
                      ),
                    ),
                  );
                } else if (state.entity.response == "Warning") {
                  return Container(
                    child: Center(
                      child: Text(state.entity.message.toString()),
                    ),
                  );
                }
              } else if (state is GetAddressListLoading ||
                  state is GetAddressError ||
                  state is GetAddressListInitial) {
                return Container(
                  child: Center(
                    child: Text('Loading...'),
                  ),
                );
              }
              return Container(
                child: Center(
                  child: Text("Loading..."),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
