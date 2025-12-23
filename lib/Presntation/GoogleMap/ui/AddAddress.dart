import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../../app constant/ColorConstants.dart';
import '../../../app constant/CustomText.dart';
import '../../Home/state/FetchLocationState.dart';
import '../controller/GoogleMapController.dart';
import 'GoogleMapScreen.dart';

class AddAddress extends StatefulHookConsumerWidget {
  const AddAddress({Key? key}) : super(key: key);

  @override
  ConsumerState<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends ConsumerState<AddAddress> {
  GoogleMapsController _controller = GoogleMapsController();

  String adressType = "Home";
  String type = "My self";
  final formGlobalKey = GlobalKey<FormState>();
  List<String> addressList = [
    "Home",
    "Work",
    "Others",
  ];
  TextEditingController nameController = TextEditingController();
  TextEditingController completeAddressController = TextEditingController();
  TextEditingController street1 = TextEditingController();
  TextEditingController street2 = TextEditingController();
  TextEditingController nearByController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        title: Text(
          "Add Address",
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
      body: Container(
        decoration: BoxDecoration(
          color: ColorConstants.primaryColorDark,
        ),
        child: Form(
          key: formGlobalKey,
          child: ListView(
            children: [
              Container(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  decoration: BoxDecoration(
                    borderRadius: new BorderRadius.only(
                      topLeft: const Radius.circular(25.0),
                      topRight: const Radius.circular(25.0),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 2.h, right: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex:1,
                              child: Container(
                                child: Row(
                                  children: [
                                    Icon(Icons.location_pin,color: ColorConstants.secondaryColorLight,),
                                    Text(
                                        'Location',
                                        style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              color: ColorConstants.secondaryColorLight,
                                              fontSize: 13.sp,
                                              letterSpacing: 0.4,
                                              height: .18.h),)
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              flex:1,
                              child: Container(
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: InkWell(
                                    onTap: (){
                                      if (ref.read(locationProvider.notifier).currentPosition==null||
                                          ref.read(locationProvider.notifier).currentPosition=='null') {
                                        print("jooo");
                                        ref.read(locationProvider.notifier).handleLocationPermission();
                                      }
                                      else{
                                        Get.to(GoogleMapScreen());
                                      }
                                    },
                                    child: Text('Change Location',
                                      style: GoogleFonts.ptSansCaption(
                                          color: ColorConstants.secondaryColorLight
                                      ),),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        Consumer(builder: (context, ref, child) {
                          FetchLocationState state = ref.watch(locationProvider);
                          if(state is FetchLocationResult){
                            String locality=state.placeList[0].locality.toString();
                            return Container(
                              child: Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: 3.h,
                                        // top: 0.5.h,
                                        bottom: 1.h,
                                        right: 2.h),
                                    child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          state.placeList[0].locality.toString(),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: ColorConstants.secondaryColorLight,
                                          ),
                                        )),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: 3.h, bottom: 1.h, right: 2.h),
                                    child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          ref.watch(locationProvider.notifier).street![0].toString()+","
                                              +ref.watch(locationProvider.notifier).street![0].toString(),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 11.sp,
                                            fontWeight: FontWeight.w500,
                                            color: ColorConstants.secondaryColorLight,
                                          ),
                                        )),
                                  )
                                ],
                              ),
                            );
                          }

                          return Container(
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                      left: 2.h,
                                      // top: 0.5.h,
                                      bottom: 1.h,
                                      right: 2.h),
                                  child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "No location",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: ColorConstants.secondaryColorLight,
                                        ),
                                      )),
                                ),
                                // Padding(
                                //   padding: EdgeInsets.only(
                                //       left: 2.h, bottom: 1.h, right: 2.h),
                                //   child: Align(
                                //       alignment: Alignment.centerLeft,
                                //       child: Text(
                                //         "Select location",
                                //         maxLines: 1,
                                //         overflow: TextOverflow.ellipsis,
                                //         style: TextStyle(
                                //           fontSize: 12.sp,
                                //           fontWeight: FontWeight.w500,
                                //           color: ColorConstants.secondaryColorLight,
                                //         ),
                                //       )),
                                // )
                              ],
                            ),
                          );

                        },),
                        SizedBox(height: 1.h,),
                        SizedBox(height: 1.h,),
                        NormalText(
                          'Who are you ordering for?',
                        ),
                        Column(
                          children: <Widget>[
                            Theme(
                              data: Theme.of(context).copyWith(
                                  unselectedWidgetColor:
                                      ColorConstants.darkGery),
                              child: RadioListTile(
                                activeColor: ColorConstants.secondaryColorLight,
                                title: Text(
                                  "My self",
                                  style: TextStyle(
                                      color:
                                          ColorConstants.secondaryColorLight),
                                ),
                                value: "My self",
                                onChanged: (value) {
                                  setState(() {
                                    type = value.toString();
                                  });
                                },
                                groupValue: type,
                              ),
                            ),
                            Theme(
                              data: Theme.of(context).copyWith(
                                  unselectedWidgetColor:
                                      ColorConstants.darkGery),
                              child: RadioListTile(
                                activeColor: ColorConstants.secondaryColorLight,
                                title: Text(
                                  "Someone else",
                                  style: TextStyle(
                                      color:
                                          ColorConstants.secondaryColorLight),
                                ),
                                value: "Someone else",
                                onChanged: (value) {
                                  setState(() {
                                    type = value.toString();
                                  });
                                },
                                groupValue: type,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )),
              Container(
                margin: EdgeInsets.only(left: 2.h, right: 2.h),
                child: Wrap(
                  // list of length 3
                  children: List.generate(
                    addressList.length,
                    (int index) {
                      // choice chip allow us to
                      // set its properties.
                      return Padding(
                        padding: EdgeInsets.only(
                          left: 1.h,
                          right: 1.h,
                        ),
                        child: Container(
                          child: ChoiceChip(
                            elevation: 0,
                            backgroundColor: addressList[index] == adressType
                                ? ColorConstants.darkGery
                                : ColorConstants.primaryColorDark,
                            padding: EdgeInsets.all(8),
                            label: Container(
                              child: Padding(
                                padding: EdgeInsets.only(left: 1.h, right: 1.h),
                                child: Text(
                                  addressList[index],
                                  style: TextStyle(
                                      color: addressList[index] == adressType
                                          ? ColorConstants.secondaryColorLight
                                          : ColorConstants.secondaryColorLight),
                                ),
                              ),
                            ),
                            // color of selected chip
                            selectedColor: ColorConstants.appThemeColorRed,

                            // selected chip value
                            selected: adressType == index,
                            // onselected method
                            onSelected: (bool selected) {
                              setState(() {
                                adressType = selected ? addressList[index] : '';
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ).toList(),
                ),
              ),
              Visibility(
                visible: type == "Someone else",
                child: Padding(
                  padding:
                      EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                  child: TextFormField(
                      controller: nameController,
                      validator: (value) {
                        if (type == 'Someone else' &&
                            value.toString().isEmpty) {
                          return "enter name";
                        } else {
                          return null;
                        }
                      },
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      style:
                          TextStyle(color: ColorConstants.secondaryColorLight),
                      // maxLength: 100,
                      // maxLines: null,
                      decoration: InputDecoration(
                          // label: Text(
                          //     'Name'),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: 'Name*',
                          labelStyle: TextStyle(
                            color: Colors.black26,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 2.h, horizontal: 1.8.h),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                                color: ColorConstants.secondaryColorLight,
                                width: .2.h),
                          ),
                          errorStyle: TextStyle(
                              color: ColorConstants.appThemeColorRed,
                              fontWeight: FontWeight.bold),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                                color: ColorConstants.secondaryColorLight,
                                width: .2.h),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                                color: ColorConstants.secondaryColorLight,
                                width: .2.h),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.9,
                            ),
                          ),
                          // border: OutlineInputBorder(
                          //     borderRadius: BorderRadius.circular(10),
                          //     borderSide:
                          //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                          filled: true,
                          fillColor: ColorConstants.primaryColorDark)),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter complete address";
                      } else {
                        return null;
                      }
                    },
                    controller: completeAddressController,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                        // label: Text(
                        //     'Complete Address'),
                        hintText: 'Complete Address*',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    controller: street1,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value.toString().length == 0) {
                        return "enter street address ";
                      } else {
                        return null;
                      }
                    },
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                      // label: Text(
                      //     'Complete Address'),
                        hintText: 'Street address *',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              // Padding(
              //   padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
              //   child: TextFormField(
              //       controller: street2,
              //       textInputAction: TextInputAction.next,
              //       keyboardType: TextInputType.name,
              //       validator: (value) {
              //         if (value.toString().length == 0) {
              //           return "enter street address 2";
              //         } else {
              //           return null;
              //         }
              //       },
              //       // maxLength: 100,
              //       // maxLines: null,
              //       style: TextStyle(color: ColorConstants.secondaryColorLight),
              //       decoration: InputDecoration(
              //         // label: Text(
              //         //     'Complete Address'),
              //           hintText: 'Street address 2*',
              //           hintStyle: TextStyle(
              //             color: Colors.grey,
              //           ),
              //           contentPadding: EdgeInsets.symmetric(
              //               vertical: 2.h, horizontal: 1.8.h),
              //           focusedBorder: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(3.h),
              //             borderSide: BorderSide(
              //                 color: ColorConstants.secondaryColorLight,
              //                 width: .2.h),
              //           ),
              //           errorStyle: TextStyle(
              //               color: ColorConstants.appThemeColorRed,
              //               fontWeight: FontWeight.bold),
              //           errorBorder: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(3.h),
              //             borderSide: BorderSide(
              //                 color: ColorConstants.secondaryColorLight,
              //                 width: .2.h),
              //           ),
              //           focusedErrorBorder: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(3.h),
              //             borderSide: BorderSide(
              //                 color: ColorConstants.secondaryColorLight,
              //                 width: .2.h),
              //           ),
              //           enabledBorder: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(3.h),
              //             borderSide: BorderSide(
              //               color: ColorConstants.secondaryColorLight,
              //               width: 0.9,
              //             ),
              //           ),
              //           // border: OutlineInputBorder(
              //           //     borderRadius: BorderRadius.circular(10),
              //           //     borderSide:
              //           //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
              //           filled: true,
              //           fillColor: ColorConstants.primaryColorDark)),
              // ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    controller: nearByController,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(color: ColorConstants.secondaryColorLight),
                    decoration: InputDecoration(
                        // label: Text(
                        //     'Nearby Landmark'),
                        hintText: 'Nearby Landmark(optional)',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Padding(
                padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.5.h),
                child: TextFormField(
                    validator: (value) {
                      if (value.toString().length != 10) {
                        return "enter valid mobile number";
                      } else {
                        return null;
                      }
                    },
                    controller: phoneController,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.phone,
                    // maxLength: 100,
                    // maxLines: null,
                    style: TextStyle(
                      color: ColorConstants.secondaryColorLight,
                    ),
                    decoration: InputDecoration(
                        // label: Text(
                        //     'Contact Number'),
                        hintText: 'Contact Number*',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 2.h, horizontal: 1.8.h),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        errorStyle: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: .2.h),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3.h),
                          borderSide: BorderSide(
                            color: ColorConstants.secondaryColorLight,
                            width: 0.9,
                          ),
                        ),
                        // border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(10),
                        //     borderSide:
                        //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                        filled: true,
                        fillColor: ColorConstants.primaryColorDark)),
              ),
              Center(
                child: Container(
                    height: 5.h,
                    margin: EdgeInsets.fromLTRB(2.5.h, 3.h, 2.5.h, 1.h),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (formGlobalKey.currentState!.validate()) {
                          formGlobalKey.currentState!.save();
                          final status = await _controller.saveAddress(
                              context,
                              ref,
                              nameController.text.toString(),
                              completeAddressController.text.toString(),
                              nearByController.text.toString(),
                              phoneController.text.toString(),
                              type,
                              adressType,
                              street1.text.toString(),
                              street2.text.toString(),
                              "false");
                          // if(status=="Success"){
                          //   // Get.back();
                          //   Navigator.of(context).pop();
                          //   setState(() {
                          //     onbackPressed=true;
                          //   });
                          //
                          //   Get.back();
                          // }
                        }
                        // if(completeAddressController.text.isEmpty){
                        //   // CustomSnackBar().messageSnackBar(context, 'Enter Complete address');
                        // }
                        // else if(adressType==""){
                        //   // CustomSnackBar().messageSnackBar(context, 'Select Address Type');
                        // }
                        // else if(phoneController.text.toString().length!=10){
                        //   // CustomSnackBar().messageSnackBar(context, 'Enter valid phone number');
                        // }
                        // else{
                        //
                        // }
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 3.h,
                          right: 3.h,
                        ),
                        child: Text(
                          "Save Address",
                          style: TextStyle(
                              color: ColorConstants.primaryColorDark,
                              fontSize: 13.sp),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: ColorConstants.secondaryColorLight,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3.h)),
                          textStyle: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                              color: ColorConstants.primaryColorDark)),
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
