import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/feed/HomeFeed.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../Domain/model/get_post_home_entity.dart';
import '../Helper/MathHelper.dart';
import '../Helper/color_filter_helper.dart';
import '../utils/MathFn.dart';
import 'basicOverlayingWidget.dart';

class VideoPlayerWidget extends StatefulHookConsumerWidget {
  final String url;
  final String imgurl;
  final GetPostHomePostlist entity;
  final int index;

  const VideoPlayerWidget(
      {Key? key, required this.url, required this.imgurl, required this.entity, required this.index})
      : super(key: key);

  @override
  ConsumerState<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends ConsumerState<VideoPlayerWidget> {
  VideoPlayerController? controller;
  bool _isVisible = false;
  bool isDispose = true;
  List<double> filterList=[];
  List<Map<String,List<double>>> filterMap=[];
  ColorFilterHelper? colorFilterHelper;
  List filterName=[];
  

  @override
  void dispose() {
    // TODO: implement dispose
    controller!.dispose();

    super.dispose();

    // setState(() {
    //   isDispose=true;
    // });
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    colorFilterHelper=ColorFilterHelper();
    colorFilterHelper!.loadFilterList();
    colorFilterHelper!.loadFilterMap();
    filterMap=colorFilterHelper!.filterListMap;
    if(filterMap.length!=0){
      for(int i=0;i<filterMap.length;i++){
        String result = filterMap[i].keys.toString().replaceAll(RegExp('[^A-Za-z0-9]'), '');
        print("filtertype"+result.toString());
        if(result==widget.entity.videofilter.toString()){
          print("filtername"+widget.entity.videofilter.toString());
          filterList=filterMap[i][result]!;
        }
      }
    }

    {
      if ('https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8'
          .trim()
          .isEmpty) return;
//incase our text is new text then again initializing
      controller = VideoPlayerController.network(
         widget.url,
        videoPlayerOptions: VideoPlayerOptions(
            allowBackgroundPlayback: false, mixWithOthers: true),
        // formatHint: VideoFormat.ss
      )
        ..addListener(() => setState(() {}))
        ..setLooping(false)
        ..initialize().then((value) {
          controller!.play();
          ref.read(videoStatusProvider.notifier).state=true;
        });
      //
    }
    controller!.addListener(() {
      if (!controller!.value.isPlaying &&controller!.value.isInitialized &&
          (controller!.value.duration ==controller!.value.position)) { //checking the duration and position every time
        //video completed//
        ref.read(videoStatusProvider.notifier).state=false;
        // if(ref.read(lastIndexProvider.notifier).state>widget.index){
          ref.read(videoIndexProvider.notifier).state=widget.index+1;
        // }

        print("videocompleted");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    controller!.setVolume(0);
    final _isvideofinished=useState(false);
    useEffect(() {
      void checkisfinished() {
        _isvideofinished.value = controller!.value.isInitialized &&
            controller!.value.position ==
                controller!.value.duration;
        print("videofinsh"+_isvideofinished.value.toString());
      }

      controller!.addListener(checkisfinished);
      return () {
        controller!.removeListener(checkisfinished);
      };
    },[]);
    return Stack(
      children: [
        Container(
          height: widget.index%2==0?30.h:40.h,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(1.h)),
          child: controller != null && controller!.value.isInitialized
              ? VisibilityDetector(
                  key: Key('value'),
                  child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(1.h)),
                      alignment: Alignment.topCenter,
                      child: buildVedio()),
                  onVisibilityChanged: (visible) {
                    // Change the flag value of _isVisible
                    // If it is greater than 0 means it is visible
//             _isVisible = visible.visibleFraction > 0;
//             if(_isVisible){
// //               if(controller==null){
// //                 super.initState();
// //                 if ('https://user-images.githubusercontent.com/64839053/233468187-4e5d8f6d-2c1b-4666-a9f0-4f8e0aa8823f.mp4'
// //                     .trim()
// //                     .isEmpty) return;
// // //incase our text is new text then again initializing
// //                 controller = VideoPlayerController.network(
// //                     'https://user-images.githubusercontent.com/64839053/233468187-4e5d8f6d-2c1b-4666-a9f0-4f8e0aa8823f.mp4')
// //                   ..addListener(() => setState(() {}))
// //                   ..setLooping(true)
// //                   ..initialize().then((value) {
// //                     setState(() {
// //                       isDispose==false;
// //                     });
// //                   });
// //               }
//                if(controller!=null)
//                 controller!.play();
//             }
//             else if(_isVisible==false){
//               // if(controller!=null){
//               //
//               //   controller!.dispose();
//               //   controller = null;
//               //   super.dispose();
//               //   setState(() {
//               //     isDispose=true;
//               //   });
//               // }
//               // controller!.pause();
//             }
//
//               // It will show how much percentage the widget is visible
//               var visiblePercentage = visible.visibleFraction * 100;
//               print('Widget is ${visiblePercentage}% visible');
                  })
              : Container(
                  // height: 200,
            height:  widget.index%2==0?30.h:40.h,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      child: AspectRatio(
                        aspectRatio: controller!.value.aspectRatio,
                        child: Container(
                          // color: Colors.black,
                          child: CachedNetworkImage(
                            imageUrl: ApiConstant.BASE_URL + widget.imgurl,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
        ),
        // Positioned(
        //     bottom: 0.0.h,
        //     child: Container(
        //         decoration: BoxDecoration(
        //             color: ColorConstants.primaryColorDark,
        //             borderRadius: BorderRadius.only(
        //                 topRight: Radius.circular(1.h),
        //                 bottomRight: Radius.circular(1.h))),
        //         child: Padding(
        //           padding: EdgeInsets.only(
        //               left: 0.5.h, right: 0.5.h, top: 0.2.h, bottom: 0.2.h),
        //           child: Row(
        //             children: [
        //               Text(
        //                 '₹',
        //                 style: TextStyle(
        //                     color: Colors.white, fontWeight: FontWeight.w400),
        //               ),
        //               Text(
        //                 widget.entity.price.toString(),
        //                 style: GoogleFonts.ptSansCaption(
        //                     textStyle: TextStyle(
        //                         color: Colors.white,
        //                         fontWeight: FontWeight.w400)),
        //               ),
        //             ],
        //           ),
        //         ))),
        Positioned(
          right: 0,
          bottom: 4.h,
          child: Container(
              decoration: BoxDecoration(
                // color: ColorConstants.secondaryColorLight,
                // color: Colors.grey.withOpacity(0.8),
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(2.h),topLeft: Radius.circular(2.h))),
              child: Row(
                children: [
                  Container(
                    height: 2.4.h,
                    decoration: BoxDecoration(
                        color: ColorConstants.geryMenu,
                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(3.h),topLeft: Radius.circular(3.h))

                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 0.5.h,top: 0.5.h,bottom: 0.5.h),
                          child: Text('₹',
                            style: TextStyle(color: Colors.green,fontWeight: FontWeight.w400,fontSize: 9.sp),),
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 0.5.h),
                          child: Text(
                            MathHelper().getPercentageAmount(double.parse(widget.entity.price.toString()), ref) ,
                            style: GoogleFonts.ptSansCaption(
                                textStyle: TextStyle(color: ColorConstants.primaryColorDark,fontWeight: FontWeight.w400,fontSize: 9.sp)
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 2.4.h,
                    decoration: BoxDecoration(
                        color: ColorConstants.secondaryColorLight
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 0.5.h,right: 0.5.h,top: 0.2.h,bottom: 0.2.h),
                          child: Icon(Icons.restaurant_menu,color: ColorConstants.primaryColorDark,size: 2.h,),
                        ),
                        Text(
                          widget.entity.foodname.toString().length > 10 ? widget.entity.foodname.toString().substring(0, 10)+'...' : widget.entity.foodname.toString(),
                          // widget.entity.foodname.toString()+"aaaaaaaaaaaaaaaaaaaaaa sssssssssssssss",
                          overflow: widget.entity.foodname.toString().length>12?TextOverflow.ellipsis:TextOverflow.visible,
                          style: GoogleFonts.ptSansCaption(
                              textStyle: TextStyle(color: ColorConstants.primaryColorDark,fontWeight: FontWeight.w400,
                                  fontSize: 9.sp)
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )),
        )
      ],
    );
  }

  Widget buildVedio() => Stack(children: <Widget>[
        buildVideoplayer(),
        // Positioned.fill(child: basicOverlayingWidget(controller: controller!)),
      ]);

  Widget buildVideoplayer() {

    final Size size = controller!.value.size;
   return ColorFiltered(
     colorFilter: ColorFilter.matrix(filterList),
     child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: OverflowBox(
          maxWidth: double.infinity,
          maxHeight: double.infinity,
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.cover,
            alignment: Alignment.center,
            child: Container(
              width: size.width,
              height: size.height,
              child: AspectRatio(
                  aspectRatio: controller!.value.aspectRatio,
                  child: VideoPlayer(controller!)),
            ),
          ),
        ),
      ),
   );
  }
}
