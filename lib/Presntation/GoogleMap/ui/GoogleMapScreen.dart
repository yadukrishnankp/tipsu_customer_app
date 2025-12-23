import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/state/GoogleMapSearchState.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/state/map_loaction_state.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/ui/ViewAddress.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../app constant/CustomText.dart';
import '../../Home/state/FetchLocationState.dart';
import '../../Home/ui/HomePage.dart';
import '../controller/GoogleMapController.dart';

class GoogleMapScreen extends ConsumerStatefulWidget {
  const GoogleMapScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends ConsumerState<GoogleMapScreen> {
  GoogleMapsController _controller = GoogleMapsController();
  var _isPopped = false;
 bool onbackPressed=false;
  LatLng? initialLatLng;

  TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }




  Future<void> _delayedPop(BuildContext context) async {
    unawaited(
      Navigator.of(context, rootNavigator: false).push(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => WillPopScope(
            onWillPop: () async => false,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: const Center(
                child: CircularProgressIndicator.adaptive(),
              ),
            ),
          ),
          transitionDuration: Duration.zero,
          barrierDismissible: true,
          barrierColor: Colors.black45,
          opaque: false,
        ),
      ),
    );
    await Future.delayed(const Duration(seconds: 1));
    Navigator.of(context)
      ..pop()
      ..pop();
  }



  @override
  Widget build(BuildContext context) {
    print("moooone");
    FetchLocationState state = ref.watch(locationProvider);
    if (state is FetchLocationResult) {
      _controller.kMapCenter =
          LatLng(state.position.latitude, state.position.longitude);
      initialLatLng=LatLng(state.position.latitude, state.position.longitude);

      _controller.kInitialPosition = CameraPosition(
          target: _controller.kMapCenter!, zoom: 11.0, tilt: 0, bearing: 0);
      // ref.read(locationProvider.notifier).setAddressFromMap(state.position.latitude, state.position.longitude);



      return WillPopScope(
        onWillPop: ()async{
          setState(() {
            onbackPressed=true;
          });
          ref.read(locationProvider.notifier).getAddress(initialLatLng!);
          // await Future.delayed(const Duration(seconds: 1));
          Get.back();
          return true;
        },
        child: Scaffold(
          resizeToAvoidBottomInset : false,
            appBar: AppBar(
              title: Text(
                "Select Location",
                style: TextStyle(color: ColorConstants.secondaryColorLight),
              ),
              centerTitle: true,
              elevation: 0,
              leading: InkWell(
                  onTap: () async {
                    setState(() {
                      onbackPressed=true;
                    });
                    CustomDialog().loadingDialog(context);
                    Future.delayed(Duration(milliseconds: 100)).then((value) => Get.back());
                    Get.back();
                    ref.read(locationProvider.notifier).setAddressFromMap(_controller.kInitialPosition!.target.latitude, _controller.kInitialPosition!.target.longitude);


                  },
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: ColorConstants.secondaryColorLight,
                  )),
              // iconTheme: IconThemeData(
              //   color: Colors.black, //change your color here
              // ),
              backgroundColor: ColorConstants.primaryColorDark,
            ),
            body: onbackPressed?Container():
            Container(
              child: Stack(
                children: [
                  GoogleMap(
                      initialCameraPosition: _controller.kInitialPosition!,
                      myLocationEnabled: false,
                      mapType: MapType.normal,
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: false,
                      zoomGesturesEnabled: true,
                      onMapCreated: (controller) {


                        setState(() {
                          _controller.mapController = controller;
                          _controller.mapController?.animateCamera(
                              CameraUpdate.newCameraPosition(CameraPosition(
                                      target: _controller.kMapCenter!, zoom: 17)
                                  //17 is new zoom level
                                  ));
                        });
                      },
                      onCameraMove: (CameraPosition cameraPositiona) {
                        _controller.kInitialPosition =
                            cameraPositiona; //when map is dragging
                      },
                      onCameraIdle: () async {
                        //when map drag stops
                        LatLng latlng=LatLng(_controller.kInitialPosition!.target.latitude, _controller.kInitialPosition!.target.longitude);
                        ref.read(locationProvider.notifier).getAddress(latlng);

                      }),
                  Padding(
                    padding: EdgeInsets.only(top: 2.h, left: 2.h, right: 2.h),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: TextFormField(
                        // controller: textEditingController,
                        keyboardType: TextInputType.text,
                        style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.primaryColorDark),
                        onChanged: (value) {
                          _controller.searchPlace(context, ref, value);
                          setState(() {
                            _controller.isSearch = true;
                          });
                        },
                        decoration: InputDecoration(
                            hintText: "Find places...",
                            hintStyle: GoogleFonts.ptSansCaption(
                                color: ColorConstants.primaryColorDark),
                            contentPadding: EdgeInsets.only(top: 1.h),
                            prefixIcon: Icon(
                              Icons.search,
                              color: ColorConstants.primaryColorDark,
                            ),
                            suffixIcon: _controller.isSearch
                                ? InkWell(
                                    onTap: () {
                                      setState(() {
                                        _controller.isSearch = false;
                                        textEditingController.clear();
                                      });
                                    },
                                    child: Icon(
                                      Icons.close,
                                      color: ColorConstants.primaryColorDark,
                                    ),
                                  )
                                : SizedBox(),
                            filled: true,
                            fillColor: ColorConstants.secondaryColorLight,

                            // Set border for enabled state (default)
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  width: 0.1.h,
                                  color: ColorConstants.primaryColorDark),
                              borderRadius: BorderRadius.circular(3.h),
                            ),
                            // Set border for focused state
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  width: 0.1.h,
                                  color: ColorConstants.primaryColorDark),
                              borderRadius: BorderRadius.circular(3.h),
                            )),
                      ),
                    ),
                  ),
                  Center(
                    //picker image on google map
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 4.2.h),
                      child: Image.asset(
                        "Assets/locationpin.png",
                        width: 5.h,
                      ),
                    ),
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      GoogleMapSearchState state = ref.watch(placeSearchProvider);
                      if (state is GoogleMapSearchLoading) {
                        return Padding(
                          padding:
                              EdgeInsets.only(top: 8.5.h, left: 2.h, right: 2.h),
                          child: AnimatedSize(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                            child: Container(
                              child: Center(
                                child: Text("Finding Places..."),
                              ),
                              height: _controller.isSearch ? 40.h : 0.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2.h),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      } else if (state is GoogleMapSearchResults) {
                        if (state.mapPredictionEntity.status == "OK" &&
                            state.mapPredictionEntity.predictions!.length != 0) {
                          return Padding(
                            padding: EdgeInsets.only(
                                top: 8.5.h, left: 2.h, right: 2.h),
                            child: AnimatedSize(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                              child: Container(
                                child: ListView.separated(
                                  itemCount: state
                                      .mapPredictionEntity.predictions!.length,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      onTap: () async {
                                        await _controller.findPlace(
                                            state.mapPredictionEntity
                                                .predictions![index].placeId
                                                .toString(),
                                            ref,
                                            context);
                                        setState(() {
                                          _controller.isSearch = false;
                                        });
                                      },
                                      child: ListTile(
                                        title: Text(state.mapPredictionEntity
                                            .predictions![index].description
                                            .toString()),
                                      ),
                                    );
                                  },
                                  separatorBuilder:
                                      (BuildContext context, int index) {
                                    return Divider();
                                  },
                                ),
                                height: _controller.isSearch ? 40.h : 0.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2.h),
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        } else if (state.mapPredictionEntity.status ==
                            "INVALID_REQUEST") {
                          Padding(
                            padding: EdgeInsets.only(
                                top: 8.5.h, left: 2.h, right: 2.h),
                            child: AnimatedSize(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                              child: Container(
                                height: _controller.isSearch ? 40.h : 0.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2.h),
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        }
                      } else if (state is GoogleMapSearchError ||
                          state is GoogleMapSearchError) {
                        return Padding(
                          padding:
                              EdgeInsets.only(top: 8.5.h, left: 2.h, right: 2.h),
                          child: AnimatedSize(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                            child: Container(
                              height: _controller.isSearch ? 40.h : 0.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2.h),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      }

                      return Padding(
                        padding:
                            EdgeInsets.only(top: 8.5.h, left: 2.h, right: 2.h),
                        child: AnimatedSize(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                          child: Container(
                            child: Center(
                              child: Text(""),
                            ),
                            height: _controller.isSearch ? 40.h : 0.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2.h),
                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    bottom: 3.h,
                    right: 2.h,
                    child: FloatingActionButton(
                      mini: true,
                      backgroundColor: ColorConstants.primaryColorDark,
                      child: Icon(
                        Icons.my_location_rounded,
                        color: ColorConstants.secondaryColorLight,
                      ),
                      onPressed: () async {
                        print("pressed");
                        await ref
                            .read(locationProvider.notifier)
                            .getCurrentPosition();
                        // await ref
                        //     .read(locationProvider.notifier)
                        //     .setAddressFromMap(state.position.latitude,
                        //         state.position.longitude);
                        LatLng newlatlang = LatLng(
                            ref
                                .read(locationProvider.notifier)
                                .currentPosition!
                                .latitude,
                            ref
                                .read(locationProvider.notifier)
                                .currentPosition!
                                .longitude);
                        ref.watch(locationProvider.notifier).getAddress(newlatlang);
                        _controller.mapController?.animateCamera(
                            CameraUpdate.newCameraPosition(
                                CameraPosition(target: newlatlang, zoom: 17)
                                //17 is new zoom level
                                ));
                      },
                    ),
                  )
                ],
              ),
            ),
            bottomNavigationBar:            Container(
              height: 15.h,
              color: ColorConstants.primaryColorDark,

              // margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
              // width: double.infinity,
              child:  Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Consumer(builder: (context, ref, child) {
                      FetchLocationState state=ref.watch(locationProvider);
                      if(state is FetchLocationResult){
                        return
                          Container(
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                      left: 2.h,
                                      top: 1.h,
                                      bottom: 1.h,
                                      right: 2.h),
                                  child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        ref.watch(locationProvider.notifier).locality![0].toString(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: ColorConstants.secondaryColorLight,
                                        ),
                                      )),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                      left: 2.h, bottom: 1.h, right: 2.h),
                                  child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(ref.watch(locationProvider.notifier).street![0].toString()+","
                                          +ref.watch(locationProvider.notifier).street![0].toString(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: ColorConstants.secondaryColorLight,
                                        ),
                                      )),
                                )
                              ],
                            ),
                          );

                      }
                      else if( state is FetchLocationInitial || state is FetchLocationError){
                        return Container(
                          child: Center(
                            child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
                          ),
                        );
                      }
                      return Container(
                        child: Center(
                          child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
                        ),
                      );
                    },),
                  ),
                  Center(
                    child: Container(
                        height: 5.h,
                        margin: EdgeInsets.only(left: 2.h, right: 2.h),
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              onbackPressed=true;
                            });
                            CustomDialog().loadingDialog(context);
                            Future.delayed(Duration(milliseconds: 100)).then((value) => Get.back());
                            Get.back();
                            ref.read(locationProvider.notifier).setAddressFromMap(_controller.kInitialPosition!.target.latitude, _controller.kInitialPosition!.target.longitude);
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 3.h,
                              right: 3.h,
                            ),
                            child: Text(
                              "Confirm Address",
                              style: TextStyle(
                                  color: ColorConstants.primaryColorDark,
                                  fontSize: 13.sp),
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                              ColorConstants.secondaryColorLight,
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


            )
),
      );
    }
    return Container();
  }


}
