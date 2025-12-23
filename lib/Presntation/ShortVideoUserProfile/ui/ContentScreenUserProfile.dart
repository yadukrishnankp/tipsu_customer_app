// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:sizer/sizer.dart';
// import 'package:video_player/video_player.dart';
//
// import '../../../Domain/model/user_profile_entity.dart';
// import '../../../app constant/ApiConstant.dart';
// import 'OptionsScreenUserProfile.dart';
//
// class ContentScreenUserProfile extends StatefulWidget {
//   final UserProfileSelfpostdtl entity;
//
//   const ContentScreenUserProfile({Key? key, required this.entity})
//       : super(key: key);
//
//   @override
//   State<ContentScreenUserProfile> createState() =>
//       _ContentScreenUserProfileState();
// }
//
// class _ContentScreenUserProfileState extends State<ContentScreenUserProfile> {
//   VideoPlayerController? _videoPlayerController;
//   ChewieController? _chewieController;
//   bool _liked = false;
//   Size? size;
//
//   @override
//   void initState() {
//     super.initState();
//     initializePlayer();
//   }
//
//   Future initializePlayer() async {
//     _videoPlayerController = VideoPlayerController.networkUrl(Uri(path: "https://firebasestorage.googleapis.com/v0/b/tips-a471c.appspot.com/o/mynewfilename_NoDzmxw.mp4?alt=media&token=a4685f23-4258-4c17-a556-baa4d4db12d2"));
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
//     setState(() {
//       size = _videoPlayerController!.value.size;
//     });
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
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             _chewieController != null &&
//                     _chewieController!.videoPlayerController.value.isInitialized
//                 ? GestureDetector(
//                     onDoubleTap: () {
//                       setState(() {
//                         _liked = !_liked;
//                       });
//                     },
//                     child: OverflowBox(
//                       maxWidth: double.infinity,
//                       maxHeight: double.infinity,
//                       alignment: Alignment.center,
//                       child: FittedBox(
//                         fit: BoxFit.cover,
//                         alignment: Alignment.center,
//                         child: Container(
//                           height: size!.height/2,
//                           width: size!.width/2,
//                           child:
//                           AspectRatio(
//                               aspectRatio: 9 / 16,
//                               // aspectRatio: _videoPlayerController!.value.size.aspectRatio,
//                               child: VideoPlayer(_videoPlayerController!)
//                               // Chewie(
//                               //   controller: _chewieController!,
//                               // ),
//                               ),
//                         ),
//                       ),
//                     ),
//                   )
//                 : Container(
//                     child: Center(
//                     child: Container(
//                       // height: 100.h,
//                       width: 100.w,
//                       child: CachedNetworkImage(
//                           errorWidget: (context, url, error) {
//                             return Container(
//                               child: Container(
//                                 height: 25.h,
//                                 width: double.infinity,
//                                 // color: Colors.black,
//                               ),
//                             );
//                           },
//                           fit: BoxFit.fill,
//                           imageUrl: ApiConstant.BASE_URL +
//                               widget.entity.thumbnailurl.toString(),
//                           placeholder: (context, url) => Container(
//                                 height: 50.h,
//                                 width: double.infinity,
//                                 color: Colors.black,
//                               )),
//                     ),
//                   )),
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
//               child: OptionsScreenUserProfile(
//                 entity: widget.entity,
//               ),
//             ),
//             Align(
//               alignment: Alignment.topCenter,
//               child: Container(
//                 child: Padding(
//                   padding: EdgeInsets.only(top: 1.h),
//                   child: Container(
//                     height: 5.h,
//                     child: Row(
//                       children: [
//                         Expanded(
//                             flex: 1,
//                             child: Container(
//                               child: InkWell(
//                                 onTap: () {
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
//                                         border:
//                                             Border.all(color: Colors.white)),
//                                     child: Padding(
//                                       padding: EdgeInsets.only(
//                                           left: 1.h,
//                                           right: 1.h,
//                                           top: 0.5.h,
//                                           bottom: 0.5.h),
//                                       child: Text(
//                                         widget.entity.foodname.toString(),
//                                         style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 12.sp,
//                                             fontWeight: FontWeight.w500),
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
