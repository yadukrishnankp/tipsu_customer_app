// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:sizer/sizer.dart';
// import 'package:video_player/video_player.dart';
//
// import '../../../Domain/model/get_restaurant_profile_entity.dart';
// import '../../../app constant/ApiConstant.dart';
// import 'OptionsScreenProfile.dart';
// class ContentScreenProfile extends StatefulWidget {
//  final GetRestaurantProfileSelfpostdtl entity;
//    ContentScreenProfile({Key? key, required this.entity}) : super(key: key);
//
//   @override
//   State<ContentScreenProfile> createState() => _ContentScreenProfileState();
// }
//
// class _ContentScreenProfileState extends State<ContentScreenProfile> {
//
//   VideoPlayerController? _videoPlayerController;
//   ChewieController? _chewieController;
//   bool _liked = false;
//
//   @override
//   void initState() {
//     super.initState();
//     initializePlayer();
//   }
//
//   Future initializePlayer() async {
//     _videoPlayerController = VideoPlayerController.network(
//
//         ApiConstant.BASE_URL +widget.entity.videourl.toString()
//     );
//     await Future.wait([_videoPlayerController!.initialize()]);
//     _chewieController = ChewieController(
//       videoPlayerController: _videoPlayerController!,
//       autoPlay: true,
//       showControls: false,
//       looping: true,
//       allowMuting: false,
//       // aspectRatio: 1,
//       // aspectRatio: _videoPlayerController!.value.aspectRatio,
//       allowFullScreen: true,
//       showControlsOnInitialize: false,
//       allowPlaybackSpeedChanging: false,
//     );
//     setState(() {});
//   }
//
//   @override
//   void dispose() {
//     _videoPlayerController!.dispose();
//     if (_chewieController != null) {
//       _chewieController!.dispose();
//     }
//     super.dispose();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             _chewieController != null &&
//                 _chewieController!.videoPlayerController.value.isInitialized
//                 ? GestureDetector(
//               onDoubleTap: () {
//                 setState(() {
//                   _liked = !_liked;
//                 });
//               },
//               child: AspectRatio(
//                 aspectRatio: _videoPlayerController!.value.aspectRatio,
//                 child: Chewie(
//                   controller: _chewieController!,
//                 ),
//               ),
//             )
//                 : Container(
//                 child: Center(
//                   child: Container(
//                     // height: 100.h,
//                     width: 100.w,
//                     child: CachedNetworkImage(
//                         errorWidget: (context, url, error) {
//                           return Container(
//                             child: Container(
//                               height: 25.h,
//                               width: double.infinity,
//                               // color: Colors.black,
//                             ),
//                           );
//                         },
//                         fit: BoxFit.fill,
//                         imageUrl: ApiConstant.BASE_URL + widget.entity.thumbnailurl.toString(),
//                         placeholder: (context, url) => Container(
//                           height: 50.h,
//                           width: double.infinity,
//                           color: Colors.black,
//                         )),
//                   ),
//                 )),
//
//
//             // Column(
//             //         mainAxisAlignment: MainAxisAlignment.center,
//             //         children: [
//             //           CircularProgressIndicator(),
//             //           SizedBox(height: 10),
//             //           Text('Loading...')
//             //         ],
//             //       ),
//             // if (_liked)
//             //   Center(
//             //     child: LikeIcon(),
//             //   ),
//
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: OtionsScreenProfile(
//                 entity: widget.entity,
//               ),
//             ),
//             Align(
//               alignment: Alignment.topCenter,
//               child: Container(
//                 child:  Padding(
//                   padding: EdgeInsets.only(top: 1.h),
//                   child: Container(
//                     height: 5.h,
//                     child: Row(
//                       children: [
//                         Expanded(
//                             flex: 1,
//                             child: Container(
//                               child: InkWell(
//                                 onTap: (){
//                                   Get.back();
//                                 },
//                                 child: Padding(
//                                   padding: EdgeInsets.all(1.h),
//                                   child: Icon(
//                                     Icons.arrow_back_ios,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ),
//                             )),
//                         Expanded(
//                             flex: 4,
//                             child: Padding(
//                               padding: EdgeInsets.only(right: 1.h),
//                               child: Container(
//                                 child: Align(
//                                   alignment: Alignment.centerRight,
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.all(
//                                             Radius.circular(1.h)),
//                                         border: Border.all(color: Colors.white)),
//                                     child: Padding(
//                                       padding: EdgeInsets.only(left: 1.h,right: 1.h,top: 0.5.h,bottom: 0.5.h),
//                                       child: Text(
//                                         widget.entity.foodname.toString(),
//                                         style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 12.sp,
//                                             fontWeight: FontWeight.w500
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ))
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
