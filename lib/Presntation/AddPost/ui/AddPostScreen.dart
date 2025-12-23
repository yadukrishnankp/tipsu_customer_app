import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/AddPost/controller/AddPostController.dart';
import 'package:tipsu_user_app/Presntation/AddPost/ui/SelectFood.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:video_player/video_player.dart';

import '../../../Domain/model/food_list_entity.dart';
import '../../../Domain/model/restaurant_list_entity.dart';
import '../../Dialog/CustomDialog.dart';
import '../state/GetRestaurantState.dart';
import 'SelectRestaurant.dart';

class AddPostScreen extends StatefulHookConsumerWidget {
  final String thumbnail;
  final String video;
  final String filter;

  AddPostScreen({required this.filter, required this.video, Key? key, required this.thumbnail})
      : super(key: key);

  @override
  ConsumerState<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends ConsumerState<AddPostScreen> {
  AddPostController _controller = AddPostController();
  VideoPlayerController? _videoPlayerController;
  final formGlobalKey = GlobalKey <FormState>();
  FocusNode? _focusNode;


  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // _controller!.getRestaurant(ref, context);
      if(ref.read(userDataProvider.notifier).state.logindetails!.type.toString()=="Restaurant"){
        _controller.getRestaurantAddress(ref);
      }
      _focusNode = FocusNode();
      _videoPlayerController =
          VideoPlayerController.file(File(widget.video.toString()));
      ref
          .read(thumbnailProvider.notifier)
          .state = widget.thumbnail;
      if (ref
          .read(userDataProvider.notifier)
          .state
          .logindetails!
          .type ==
          "Restaurant") {
        print("hai");
        RestaurantListRestaurantlist restaurantlist =
        RestaurantListRestaurantlist();
        ref
            .read(restaurantSelectedProvider.notifier)
            .state =
            restaurantlist.copyWith(
                id: int.parse(ref
                    .read(userDataProvider.notifier)
                    .state
                    .logindetails!
                    .profileid
                    .toString()),
                restauratname: ref
                    .read(userDataProvider.notifier)
                    .state
                    .logindetails!
                    .username
                    .toString(),
                loginId: ref
                    .read(userDataProvider.notifier)
                    .state
                    .logindetails!
                    .loginId
                    .toString());
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose

    if (_focusNode != null) {
      _focusNode!.dispose();
    }
    if (_videoPlayerController != null) {
      _videoPlayerController!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final restList = ref.watch(restaurantListProvider);
    final foodList = ref.watch(foodListProvider);
    print("res" + restList.toString());
    final restaurantSelect = useState(false);
    final foodSelect = useState(false);
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: ColorConstants.secondaryColorLight,
          ),
        ),
        // iconTheme: IconThemeData(
        //   color: Colors.black, //change your color here
        // ),
        backgroundColor: ColorConstants.primaryColorDark,
        title: Text(
          "New Post",
          style: GoogleFonts.ptSansCaption(
              textStyle: TextStyle(
                color: ColorConstants.secondaryColorLight,
              )),
        ),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(new FocusNode());
        },
        child: SingleChildScrollView(
          child: Container(
            child: Form(
              key: formGlobalKey,
              child: Column(
                children: [
                  Consumer(
                    builder: (context, ref, child) {
                      String thumbnail = ref.watch(thumbnailProvider);
                      if (thumbnail.toString() != "" || thumbnail != null) {
                        return Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2.h)),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(1.h),
                                child: Image.file(
                                  File(thumbnail),
                                  height: 30.h,
                                  fit: BoxFit.fill,
                                  // width: 12.h,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                _controller.videoPickFromGallery(context, ref);
                              },
                              child: Padding(
                                padding: EdgeInsets.only(
                                    left: 2.h,
                                    right: 2.h,
                                    top: 1.h,
                                    bottom: 1.h),
                                child: Text(
                                  'Change Thumbnail',
                                  style: GoogleFonts.ptSansCaption(
                                      textStyle: TextStyle(
                                          color: ColorConstants
                                              .secondaryColorLight,
                                          fontSize: 11.sp)),
                                ),
                              ),
                            )
                          ],
                        );
                      } else
                      if (thumbnail.toString() == "" || thumbnail == null) {
                        return Column(
                          children: [
                            Container(
                              height: 30.h,
                              // child: Image.file(
                              //   File(thumbnail),
                              //   height: 20.h,
                              //   fit: BoxFit.fill,
                              //   // width: 12.h,
                              // ),
                            ),
                            InkWell(
                              onTap: () {
                                _controller.videoPickFromGallery(context, ref);
                              },
                              child: Padding(
                                padding: EdgeInsets.only(
                                    left: 2.h,
                                    right: 2.h,
                                    top: 1.h,
                                    bottom: 1.h),
                                child: Text(
                                  'Change Thumbnail',
                                  style: GoogleFonts.ptSansCaption(
                                      textStyle: TextStyle(
                                          color: ColorConstants
                                              .secondaryColorLight,
                                          fontSize: 11.sp)),
                                ),
                              ),
                            )
                          ],
                        );
                      }
                      return Column(
                        children: [
                          Container(
                            height: 20.h,
                            // child: Image.file(
                            //   File(thumbnail),
                            //   height: 20.h,
                            //   fit: BoxFit.fill,
                            //   // width: 12.h,
                            // ),
                          ),
                          InkWell(
                            onTap: () {
                              _controller.videoPickFromGallery(context, ref);
                            },
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 1.h, right: 1.h, top: 1.h, bottom: 1.h),
                              child: Text(
                                'Change Thumbnail',
                                style: GoogleFonts.ptSansCaption(
                                    textStyle: TextStyle(
                                        color: ColorConstants
                                            .secondaryColorLight,
                                        fontSize: 11.sp)),
                              ),
                            ),
                          )
                        ],
                      );
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        left: 2.5.h, right: 2.5.h, top: 2.h),
                    child: TextFormField(
                      validator: (value) {
                        if (value
                            .toString()
                            .isEmpty) {
                          return "Enter post title";
                        }
                        else {
                          return null;
                        }
                      },
                      textAlignVertical: TextAlignVertical.top,
                      controller: _controller.titleController,
                      style: TextStyle(
                          color: ColorConstants.secondaryColorLight),
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: ColorConstants.primaryColorDark,
                          // label: Text('Bio'),
                          hintText: 'Title',
                          hintStyle: GoogleFonts.ptSansCaption(
                              textStyle: TextStyle(
                                color: Colors.grey,
                              )),
                          // prefixIcon: Padding(
                          //   padding: EdgeInsets.only(
                          //       left: 1.h, top: 1.5.h, bottom: 1.5.h, right: 2.h),
                          //   child: ClipRRect(
                          //       borderRadius: BorderRadius.circular(1.h),
                          //       child: Image.file(
                          //         File(thumbnail),
                          //         height: 12.h,
                          //         fit: BoxFit.fill,
                          //         width: 12.h,
                          //       )),
                          // ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                                color: ColorConstants.secondaryColorLight,
                                width: .2.h),
                          ),
                          errorStyle: GoogleFonts.ptSansCaption(
                              color: ColorConstants.appThemeColorRed,
                              fontWeight: FontWeight.bold
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.9,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.9,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                              color: ColorConstants.secondaryColorLight,
                              width: 0.9,
                            ),
                          )),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        left: 2.5.h, right: 2.5.h, top: 2.5.h),
                    child: TextFormField(
                        controller: _controller.descriptionController,
                        style: TextStyle(
                            color: ColorConstants.secondaryColorLight),
                        textInputAction: TextInputAction.newline,
                        keyboardType: TextInputType.multiline,
                        maxLength: 100,
                        maxLines: null,
                        onTapOutside: (onTapOutside) {
                          _focusNode!.unfocus();
                        },
                        onEditingComplete: () {
                          _focusNode!.unfocus();
                        },

                        decoration: InputDecoration(
                          // label: Text('Description'),
                            hintText: 'Description',
                            hintStyle: GoogleFonts.ptSansCaption(
                                textStyle: TextStyle(
                                  color: Colors.grey,
                                )),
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

                  Container(
                    child: ref
                        .read(userDataProvider.notifier)
                        .state
                        .logindetails!
                        .type ==
                        "Restaurant"
                        ? Container()
                        : Consumer(
                      builder: (context, ref, child) {
                        RestaurantListRestaurantlist state =
                        ref.watch(restaurantSelectedProvider);
                        if (state.restauratname.toString() != null &&
                            state.restauratname.toString() != "null") {
                          return InkWell(
                              onTap: () {
                                FocusScope.of(context).requestFocus(new FocusNode());

                                Get.to(SelectRestaurant());
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color:
                                      ColorConstants.secondaryColorLight),
                                  borderRadius: BorderRadius.circular(3.h),
                                ),
                                margin:
                                EdgeInsets.only(left: 2.5.h, right: 2.5.h),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      left: 1.h,
                                      right: 1.h,
                                      top: 1.5.h,
                                      bottom: 1.5.h),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Padding(
                                          padding: EdgeInsets.only(left: 2.h),
                                          child: Text(
                                              state.restauratname.toString(),
                                              style:
                                              GoogleFonts.ptSansCaption(
                                                  textStyle: TextStyle(
                                                    color: ColorConstants
                                                        .secondaryColorLight,
                                                    fontSize: 12.sp,
                                                  ))),
                                        ),
                                      ),
                                      Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            color: ColorConstants
                                                .secondaryColorLight,
                                          ))
                                    ],
                                  ),
                                ),
                              ));
                        }
                        if (state.restauratname.toString() == null ||
                            state.restauratname.toString() == "null") {
                          return InkWell(
                              onTap: () {
                                FocusScope.of(context).requestFocus(new FocusNode());

                                Get.to(SelectRestaurant());
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color:
                                      ColorConstants.secondaryColorLight),
                                  borderRadius: BorderRadius.circular(3.h),
                                ),
                                margin:
                                EdgeInsets.only(left: 2.5.h, right: 2.5.h),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      left: 1.h,
                                      right: 1.h,
                                      top: 1.5.h,
                                      bottom: 1.5.h),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Padding(
                                          padding: EdgeInsets.only(left: 2.h),
                                          child: Text('Select Restaurant',
                                              style:
                                              GoogleFonts.ptSansCaption(
                                                  textStyle: TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: 12.sp,
                                                  ))),
                                        ),
                                      ),
                                      Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            color: ColorConstants
                                                .secondaryColorLight,
                                          ))
                                    ],
                                  ),
                                ),
                              ));
                        }
                        return InkWell(
                            onTap: () {
                              FocusScope.of(context).requestFocus(new FocusNode());

                              Get.to(SelectRestaurant());
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color:
                                    ColorConstants.secondaryColorLight),
                                borderRadius: BorderRadius.circular(3.h),
                              ),
                              margin: EdgeInsets.only(left: 2.5.h, right: 2.5.h),
                              child: Padding(
                                padding: EdgeInsets.only(
                                    left: 1.h,
                                    right: 1.h,
                                    top: 1.5.h,
                                    bottom: 1.5.h),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 4,
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 2.h),
                                        child: Text('Select Restaurant',
                                            style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 12.sp,
                                                ))),
                                      ),
                                    ),
                                    Expanded(
                                        flex: 1,
                                        child: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: ColorConstants
                                              .secondaryColorLight,
                                        ))
                                  ],
                                ),
                              ),
                            ));
                      },
                    ),
                  ),
                  Visibility(
                    visible: restaurantSelect.value,
                    child: Padding(
                    padding: EdgeInsets.only(left: 3.5.h, top: 0.5.h),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('select a restaurant', style: TextStyle(
                          color: ColorConstants.appThemeColorRed,
                          fontWeight: FontWeight.bold
                      ),),
                    ),
                  ),),
                  SizedBox(
                      height: ref
                          .read(userDataProvider.notifier)
                          .state
                          .logindetails!
                          .type ==
                          "Restaurant"
                          ? 1.h
                          : 3.h),
                  Consumer(
                    builder: (context, ref, child) {
                      FoodListFoodlist state = ref.watch(foodSelectedProvider);
                      if (state.foodname.toString() != null &&
                          state.foodname.toString() != "null") {
                        return Column(
                          children: [
                            InkWell(
                                onTap: () {
                                  if (ref
                                      .read(userDataProvider.notifier)
                                      .state
                                      .logindetails!
                                      .type ==
                                      "Restaurant") {
                                    Get.to(SelectFood(
                                        rid: ref
                                            .read(userDataProvider.notifier)
                                            .state
                                            .logindetails!
                                            .profileid
                                            .toString(),
                                        logId: ref
                                            .read(userDataProvider.notifier)
                                            .state
                                            .logindetails!
                                            .loginId
                                            .toString()));
                                  } else {
                                    if (ref
                                        .read(restaurantSelectedProvider
                                        .notifier)
                                        .state
                                        .restauratname
                                        .toString() ==
                                        'null' ||
                                        ref
                                            .read(restaurantSelectedProvider
                                            .notifier)
                                            .state
                                            .restauratname ==
                                            null) {
                                      print("uid" +
                                          ref
                                              .read(restaurantSelectedProvider
                                              .notifier)
                                              .state
                                              .loginId
                                              .toString());
                                      restaurantSelect.value=true;
                                      print("hellobinu");
                                    } else {
                                      Get.to(SelectFood(
                                          rid: ref
                                              .read(restaurantSelectedProvider
                                              .notifier)
                                              .state
                                              .id
                                              .toString(),
                                          logId: ref
                                              .read(restaurantSelectedProvider
                                              .notifier)
                                              .state
                                              .loginId
                                              .toString()));
                                    }
                                  }

                                  // if (ref
                                  //     .read(restaurantSelectedProvider
                                  //     .notifier)
                                  //     .state
                                  //     .restauratname
                                  //     .toString() ==
                                  //     'null' ||
                                  //     ref
                                  //         .read(restaurantSelectedProvider
                                  //         .notifier)
                                  //         .state
                                  //         .restauratname ==
                                  //         null) {
                                  //   Get.to(SelectFood(
                                  //       rid: ref
                                  //           .read(
                                  //           restaurantSelectedProvider.notifier)
                                  //           .state
                                  //           .id
                                  //           .toString(),
                                  //       logId: ref
                                  //           .read(
                                  //           restaurantSelectedProvider.notifier)
                                  //           .state
                                  //           .loginId
                                  //           .toString()));
                                  //
                                  //   // CustomSnackBar().messageSnackBar(
                                  //   //     context, 'Select Restaurant');
                                  //   print("hellobinu");
                                  // } else {
                                  //   Get.to(SelectFood(
                                  //       rid: ref
                                  //           .read(
                                  //           restaurantSelectedProvider.notifier)
                                  //           .state
                                  //           .id
                                  //           .toString(),
                                  //       logId: ref
                                  //           .read(
                                  //           restaurantSelectedProvider.notifier)
                                  //           .state
                                  //           .loginId
                                  //           .toString()));
                                  // }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: ColorConstants
                                            .secondaryColorLight),
                                    borderRadius: BorderRadius.circular(3.h),
                                  ),
                                  margin: EdgeInsets.only(
                                      left: 2.5.h, right: 2.5.h),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 1.h,
                                        right: 1.h,
                                        top: 1.5.h,
                                        bottom: 1.5.h),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 4,
                                          child: Padding(
                                            padding: EdgeInsets.only(left: 2.h),
                                            child: Text(
                                                state.foodname.toString(),
                                                style: GoogleFonts
                                                    .ptSansCaption(
                                                    textStyle: TextStyle(
                                                      color: ColorConstants
                                                          .secondaryColorLight,
                                                      fontSize: 12.sp,
                                                    ))),
                                          ),
                                        ),
                                        Expanded(
                                            flex: 1,
                                            child: Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: ColorConstants
                                                  .secondaryColorLight,
                                            ))
                                      ],
                                    ),
                                  ),
                                )),
                          ],
                        );
                      }
                      if (state.foodname.toString() == null ||
                          state.foodname.toString() == "null") {
                        return Column(
                          children: [
                            InkWell(
                                onTap: () {
                                  if (ref
                                      .read(userDataProvider.notifier)
                                      .state
                                      .logindetails!
                                      .type ==
                                      "Restaurant") {
                                    Get.to(SelectFood(
                                        rid: ref
                                            .read(userDataProvider.notifier)
                                            .state
                                            .logindetails!
                                            .profileid
                                            .toString(),
                                        logId: ref
                                            .read(userDataProvider.notifier)
                                            .state
                                            .logindetails!
                                            .loginId
                                            .toString()));
                                  } else {
                                    if (ref
                                        .read(restaurantSelectedProvider
                                        .notifier)
                                        .state
                                        .restauratname
                                        .toString() ==
                                        'null' ||
                                        ref
                                            .read(restaurantSelectedProvider
                                            .notifier)
                                            .state
                                            .restauratname ==
                                            null) {
                                      print("uid" +
                                          ref
                                              .read(restaurantSelectedProvider
                                              .notifier)
                                              .state
                                              .loginId
                                              .toString());
                                      restaurantSelect.value=true;
                                      print("hellobinu");
                                    } else {
                                      Get.to(SelectFood(
                                          rid: ref
                                              .read(restaurantSelectedProvider
                                              .notifier)
                                              .state
                                              .id
                                              .toString(),
                                          logId: ref
                                              .read(restaurantSelectedProvider
                                              .notifier)
                                              .state
                                              .loginId
                                              .toString()));
                                    }
                                  }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: ColorConstants
                                            .secondaryColorLight),
                                    borderRadius: BorderRadius.circular(3.h),
                                  ),
                                  margin: EdgeInsets.only(
                                      left: 2.5.h, right: 2.5.h),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 1.h,
                                        right: 1.h,
                                        top: 1.5.h,
                                        bottom: 1.5.h),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 4,
                                          child: Padding(
                                            padding: EdgeInsets.only(left: 2.h),
                                            child: Text('Select Food',
                                                style: GoogleFonts
                                                    .ptSansCaption(
                                                    textStyle: TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 12.sp,
                                                    ))),
                                          ),
                                        ),
                                        Expanded(
                                            flex: 1,
                                            child: Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: ColorConstants
                                                  .secondaryColorLight,
                                            ))
                                      ],
                                    ),
                                  ),
                                )),

                          ],
                        );
                      }
                      return Column(
                        children: [
                          InkWell(
                              onTap: () {
                                if (ref
                                    .read(
                                    restaurantSelectedProvider.notifier)
                                    .state
                                    .restauratname
                                    .toString() ==
                                    'null' ||
                                    ref
                                        .read(
                                        restaurantSelectedProvider.notifier)
                                        .state
                                        .restauratname ==
                                        null) {
                                  restaurantSelect.value=true;

                                  // CustomSnackBar().messageSnackBar(
                                  //     context, 'Select Restaurant');
                                } else {
                                  Get.to(SelectFood(
                                      rid: ref
                                          .read(
                                          restaurantSelectedProvider.notifier)
                                          .state
                                          .id
                                          .toString(),
                                      logId: ref
                                          .read(
                                          restaurantSelectedProvider.notifier)
                                          .state
                                          .loginId
                                          .toString()));
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: ColorConstants
                                          .secondaryColorLight),
                                  borderRadius: BorderRadius.circular(3.h),
                                ),
                                margin: EdgeInsets.only(left: 2.h, right: 2.h),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      left: 1.h,
                                      right: 1.h,
                                      top: 1.5.h,
                                      // bottom: 1.5.h
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Padding(
                                          padding: EdgeInsets.only(left: 2.h),
                                          child: Text('Select Food',
                                              style: GoogleFonts.ptSansCaption(
                                                  textStyle: TextStyle(
                                                    color: ColorConstants
                                                        .secondaryColorLight,
                                                    fontSize: 12.sp,
                                                  ))),
                                        ),
                                      ),
                                      Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            color:
                                            ColorConstants.secondaryColorLight,
                                          ))
                                    ],
                                  ),
                                ),
                              )),

                        ],
                      );
                    },
                  ),
                  Visibility(
                    visible: foodSelect.value,
                    child: Padding(
                      padding: EdgeInsets.only(left: 3.5.h, top: 0.5.h),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('select a food', style: TextStyle(
                            color: ColorConstants.appThemeColorRed,
                            fontWeight: FontWeight.bold
                        ),),
                      ),
                    ),),
                  // Padding(
                  //   padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 2.h),
                  //   child: DropdownSearch<String>(
                  //     dropdownDecoratorProps: DropDownDecoratorProps(
                  //         baseStyle:
                  //             TextStyle(color: ColorConstants.secondaryColorLight),
                  //         dropdownSearchDecoration: InputDecoration(
                  //             label: Text('Restaurant'),
                  //             hintText: 'Restaurant',
                  //             labelStyle: TextStyle(
                  //               color: ColorConstants.secondaryColorLight,
                  //               fontSize: 14.sp,
                  //             ),
                  //             hintStyle: TextStyle(
                  //                 fontSize: 13.sp,
                  //                 color: ColorConstants.secondaryColorLight),
                  //             contentPadding: EdgeInsets.symmetric(
                  //                 vertical: 0.h, horizontal: 1.8.h),
                  //             focusedBorder: OutlineInputBorder(
                  //               borderRadius: BorderRadius.circular(3.h),
                  //               borderSide: BorderSide(
                  //                   color: ColorConstants.secondaryColorLight,
                  //                   width: .2.h),
                  //             ),
                  //             enabledBorder: OutlineInputBorder(
                  //               borderRadius: BorderRadius.circular(3.h),
                  //               borderSide: BorderSide(
                  //                   color: ColorConstants.secondaryColorLight,
                  //                   width: 0.15.h),
                  //             ),
                  //             // border: OutlineInputBorder(
                  //             //     borderRadius: BorderRadius.circular(10),
                  //             //     borderSide:
                  //             //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                  //             filled: true,
                  //             fillColor: ColorConstants.darkGery)),
                  //     popupProps: PopupProps.menu(
                  //         itemBuilder: (context, item, isSelected) {
                  //           return Container(
                  //               child: Padding(
                  //             padding: EdgeInsets.only(
                  //                 left: 1.h, right: 1.h, bottom: 2.5.h),
                  //             child: Text(
                  //               item,
                  //               style: TextStyle(
                  //                   color: ColorConstants.secondaryColorLight,
                  //                   fontSize: 14.sp),
                  //             ),
                  //           ));
                  //         },
                  //         listViewProps: ListViewProps(),
                  //         menuProps: MenuProps(
                  //           backgroundColor: ColorConstants.darkGery,
                  //         ),
                  //         showSelectedItems: true,
                  //         showSearchBox: true,
                  //         searchFieldProps: TextFieldProps(
                  //           style: TextStyle(
                  //               color: ColorConstants.secondaryColorLight),
                  //           decoration: InputDecoration(
                  //               // label: Text('Name'),
                  //               hintText: 'Search Restaurant',
                  //               labelStyle: TextStyle(
                  //                 color: ColorConstants.secondaryColorLight,
                  //                 fontSize: 14.sp,
                  //               ),
                  //               hintStyle: TextStyle(
                  //                   fontSize: 13.sp,
                  //                   color: ColorConstants.secondaryColorLight),
                  //               contentPadding: EdgeInsets.symmetric(
                  //                   vertical: 0.h, horizontal: 1.8.h),
                  //               focusedBorder: OutlineInputBorder(
                  //                 borderRadius: BorderRadius.circular(3.h),
                  //                 borderSide: BorderSide(
                  //                     color: ColorConstants.secondaryColorLight,
                  //                     width: .2.h),
                  //               ),
                  //               enabledBorder: OutlineInputBorder(
                  //                 borderRadius: BorderRadius.circular(3.h),
                  //                 borderSide: BorderSide(
                  //                     color: ColorConstants.secondaryColorLight,
                  //                     width: 0.15.h),
                  //               ),
                  //               // border: OutlineInputBorder(
                  //               //     borderRadius: BorderRadius.circular(10),
                  //               //     borderSide:
                  //               //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                  //               filled: true,
                  //               fillColor: ColorConstants.darkGery),
                  //         )),
                  //     items: restList,
                  //     onChanged: (s) {
                  //       _controller.setRestaurant(s!, ref, context);
                  //     },
                  //     selectedItem: _controller.restaurantSelected,
                  //   ),
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 4.h),
                  //   child: DropdownSearch<String>(
                  //     dropdownDecoratorProps: DropDownDecoratorProps(
                  //         baseStyle:
                  //             TextStyle(color: ColorConstants.secondaryColorLight),
                  //         dropdownSearchDecoration: InputDecoration(
                  //             label: Text('Food Item'),
                  //             hintText: 'Food Item',
                  //             labelStyle: TextStyle(
                  //               color: ColorConstants.secondaryColorLight,
                  //               fontSize: 14.sp,
                  //             ),
                  //             hintStyle: TextStyle(fontSize: 13.sp),
                  //             contentPadding: EdgeInsets.symmetric(
                  //                 vertical: 0.h, horizontal: 1.8.h),
                  //             focusedBorder: OutlineInputBorder(
                  //               borderRadius: BorderRadius.circular(3.h),
                  //               borderSide: BorderSide(
                  //                   color: ColorConstants.secondaryColorLight,
                  //                   width: .2.h),
                  //             ),
                  //             enabledBorder: OutlineInputBorder(
                  //               borderRadius: BorderRadius.circular(3.h),
                  //               borderSide: BorderSide(
                  //                   color: ColorConstants.secondaryColorLight,
                  //                   width: 0.15.h),
                  //             ),
                  //             // border: OutlineInputBorder(
                  //             //     borderRadius: BorderRadius.circular(10),
                  //             //     borderSide:
                  //             //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                  //             filled: true,
                  //             fillColor: ColorConstants.darkGery)),
                  //     popupProps: PopupProps.menu(
                  //         itemBuilder: (context, item, isSelected) {
                  //           return Container(
                  //               child: Padding(
                  //             padding: EdgeInsets.only(
                  //                 left: 1.h, right: 1.h, bottom: 2.5.h),
                  //             child: Text(
                  //               item,
                  //               style: TextStyle(
                  //                   color: ColorConstants.secondaryColorLight,
                  //                   fontSize: 14.sp),
                  //             ),
                  //           ));
                  //         },
                  //         menuProps: MenuProps(
                  //           backgroundColor: ColorConstants.darkGery,
                  //         ),
                  //         showSelectedItems: true,
                  //         showSearchBox: true,
                  //         searchFieldProps: TextFieldProps(
                  //             decoration: InputDecoration(
                  //                 // label: Text('Name'),
                  //                 hintText: 'Search Food Item',
                  //                 labelStyle: TextStyle(
                  //                   color: ColorConstants.secondaryColorLight,
                  //                   fontSize: 14.sp,
                  //                 ),
                  //                 hintStyle: TextStyle(
                  //                   fontSize: 13.sp,
                  //                   color: ColorConstants.secondaryColorLight,
                  //                 ),
                  //                 contentPadding: EdgeInsets.symmetric(
                  //                     vertical: 0.h, horizontal: 1.8.h),
                  //                 focusedBorder: OutlineInputBorder(
                  //                   borderRadius: BorderRadius.circular(3.h),
                  //                   borderSide: BorderSide(
                  //                       color: ColorConstants.secondaryColorLight,
                  //                       width: .2.h),
                  //                 ),
                  //                 enabledBorder: OutlineInputBorder(
                  //                   borderRadius: BorderRadius.circular(3.h),
                  //                   borderSide: BorderSide(
                  //                       color: ColorConstants.secondaryColorLight,
                  //                       width: 0.15.h),
                  //                 ),
                  //                 // border: OutlineInputBorder(
                  //                 //     borderRadius: BorderRadius.circular(10),
                  //                 //     borderSide:
                  //                 //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                  //                 filled: true,
                  //                 fillColor: ColorConstants.darkGery),
                  //             style: TextStyle())),
                  //     items: foodList,
                  //     onChanged: (s) {
                  //       _controller.setFoodItem(s!, ref);
                  //     },
                  //     // selectedItem: ref.watch(foodSelectedProvider),
                  //   ),
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.only(left: 2.5.h, right: 2.5.h, top: 4.h),
                  //   child: TextFormField(
                  //     controller: _controller.categoryController,
                  //     textInputAction: TextInputAction.next,
                  //     keyboardType: TextInputType.none,
                  //     style: TextStyle(color: ColorConstants.secondaryColorLight),
                  //     enabled: true,
                  //     readOnly: true,
                  //     validator: (value) {
                  //       if (value!.isEmpty) {
                  //         return "Enter Category";
                  //       }
                  //     },
                  //     decoration: InputDecoration(
                  //         label: Text('Category'),
                  //         hintText: 'Category',
                  //         labelStyle: TextStyle(
                  //           color: ColorConstants.secondaryColorLight,
                  //         ),
                  //         contentPadding: EdgeInsets.symmetric(
                  //             vertical: 0.h, horizontal: 1.8.h),
                  //         focusedBorder: OutlineInputBorder(
                  //           borderRadius: BorderRadius.circular(3.h),
                  //           borderSide: BorderSide(
                  //               color: ColorConstants.secondaryColorLight,
                  //               width: 0.2.h),
                  //         ),
                  //         enabledBorder: OutlineInputBorder(
                  //           borderRadius: BorderRadius.circular(3.h),
                  //           borderSide: BorderSide(
                  //             color: ColorConstants.secondaryColorLight,
                  //             width: 0.16.h,
                  //           ),
                  //         ),
                  //         filled: true,
                  //         fillColor: ColorConstants.darkGery),
                  //   ),
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.only(right: 2.5.h, top: 3.h),
                  //   child: Align(
                  //     alignment: Alignment.topRight,
                  //     child: Container(
                  //         child: ElevatedButton(
                  //       onPressed: () {
                  //       },
                  //       child: Padding(
                  //         padding: EdgeInsets.only(
                  //           left: 3.h,
                  //           right: 3.h,
                  //         ),
                  //         child: Text(
                  //           "Upload",
                  //           style: TextStyle(color: Colors.white, fontSize: 13.sp),
                  //         ),
                  //       ),
                  //       style: ElevatedButton.styleFrom(
                  //           primary: ColorConstants.appThemeColorRed,
                  //           shape: ContinuousRectangleBorder(
                  //               borderRadius: BorderRadius.circular(2.h)),
                  //           textStyle: TextStyle(
                  //               fontSize: 10.sp, fontWeight: FontWeight.bold)),
                  //     )),
                  //   ),
                  // ),
                  Padding(
                    padding: EdgeInsets.only(right: 3.h, top: 3.h),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Container(
                          height: 5.h,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formGlobalKey.currentState!.validate()) {
                                formGlobalKey.currentState!.save();

                                if (ref
                                    .read(userDataProvider.notifier)
                                    .state
                                    .logindetails!
                                    .type ==
                                    "Restaurant") {

                                   if (ref
                                      .read(foodSelectedProvider.notifier)
                                      .state
                                      .foodname
                                      .toString() ==
                                      'null' ||
                                      ref
                                          .read(foodSelectedProvider.notifier)
                                          .state
                                          .foodname ==
                                          null) {
                                     foodSelect.value=true;
                                     restaurantSelect.value=false;

                                  } else if (ref
                                      .read(thumbnailProvider.notifier)
                                      .state ==
                                      "" ||
                                      ref.read(thumbnailProvider.notifier).state ==
                                          "null" ||
                                      ref.read(thumbnailProvider.notifier).state ==
                                          null) {
                                    CustomSnackBar().messageSnackBar(
                                        context, 'Select thumbnail for video');
                                  } else {
                                     foodSelect.value=false;
                                     restaurantSelect.value=false;
                                    _controller.addPostRestaurant(
                                        widget.video, widget.thumbnail,widget.filter ,ref, context);


                                  }
                                } else {

                                    if (ref
                                      .read(
                                      restaurantSelectedProvider.notifier)
                                      .state
                                      .restauratname
                                      .toString() ==
                                      'null' ||
                                      ref
                                          .read(
                                          restaurantSelectedProvider.notifier)
                                          .state
                                          .restauratname ==
                                          null) {
                                    restaurantSelect.value=true;

                                  } else if (ref
                                      .read(foodSelectedProvider.notifier)
                                      .state
                                      .foodname
                                      .toString() ==
                                      'null' ||
                                      ref
                                          .read(foodSelectedProvider.notifier)
                                          .state
                                          .foodname ==
                                          null) {
                                    foodSelect.value=true;
                                    restaurantSelect.value=false;

                                  } else if (ref
                                      .read(thumbnailProvider.notifier)
                                      .state ==
                                      "" ||
                                      ref.read(thumbnailProvider.notifier).state ==
                                          "null" ||
                                      ref.read(thumbnailProvider.notifier).state ==
                                          null) {
                                    // CustomSnackBar().messageSnackBar(
                                    //     context, 'Select thumbnail for video');
                                      CustomDialog().messageDialog(context, 'Select thumbnail for video');
                                  } else {
                                      foodSelect.value=false;
                                      restaurantSelect.value=false;
                                    _controller.addPost(
                                        widget.video, widget.thumbnail,widget.filter, ref, context);
                                  }
                                }

                              }


                            },
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 3.h,
                                right: 3.h,
                              ),
                              child: Text(
                                "Upload",
                                style: GoogleFonts.ptSansCaption(
                                    textStyle: TextStyle(
                                        color: ColorConstants.primaryColorDark,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: ColorConstants
                                    .secondaryColorLight,
                                shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                        color: ColorConstants
                                            .secondaryColorLight),
                                    borderRadius: BorderRadius.circular(3.h)),
                                textStyle: GoogleFonts.ptSansCaption(
                                    textStyle: TextStyle(
                                        color: ColorConstants.primaryColorDark,
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.bold))),
                          )),
                    ),
                  )
                  // ElevatedButton(onPressed: (){
                  //   Get.to(AddPostScreen(thumbnail: thumbnail),preventDuplicates: false);
                  // }, child:Text('next') )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
