// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:tipsu_user_app/widgets/FeedTileThumbnail.dart';
// import 'package:visibility_detector/visibility_detector.dart';
//
// import '../HomeFeed.dart';
// import 'VideoPlayerWidget.dart';
//
// class HomeFeedTile extends ConsumerStatefulWidget {
//   final String imgUrl;
//   final int index;
//
//   const HomeFeedTile({required this.index, required this.imgUrl, Key? key})
//       : super(key: key);
//
//   @override
//   ConsumerState<HomeFeedTile> createState() => _HomeFeedTileState();
// }
//
// class _HomeFeedTileState extends ConsumerState<HomeFeedTile> {
//   bool _isVisible = false;
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final count = ref.watch(counterProvider);
//     return VisibilityDetector(
//       key: Key(widget.index.toString()),
//         onVisibilityChanged: (visible) {
//           // Change the flag value of _isVisible
//           // If it is greater than 0 means it is visible
//           setState(() {
//             _isVisible = visible.visibleFraction > 0;
//           });
//
//
//
//           // It will show how much percentage the widget is visible
//           var visiblePercentage = visible.visibleFraction * 100;
//           print('Widget is ${visiblePercentage}% visible');
//         },
//         // child: _isVisible?VideoPlayerWidget(url: 'url'):FeedTileThumbnail(imgUrl: widget.imgUrl));
//   }
// }
