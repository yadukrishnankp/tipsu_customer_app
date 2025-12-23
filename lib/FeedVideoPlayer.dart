import 'package:flutter/material.dart';
import 'package:tipsu_user_app/widgets/FeedTileThumbnail.dart';
import 'package:tipsu_user_app/widgets/VideoPlayerWidget.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';



class FeedVideoPlayer extends StatefulWidget {
  final String url;
  final int index;
  const FeedVideoPlayer({Key? key, required this.url, required this.index}) : super(key: key);

  @override
  State<FeedVideoPlayer> createState() => _FeedVideoPlayerState();
}

class _FeedVideoPlayerState extends State<FeedVideoPlayer> {
  // VideoPlayerController? controller;

  @override
  void initState() {
    // TODO: implement initState
//     super.initState();
//     {
//       if( 'https://firebasestorage.googleapis.com/v0/b/todoflutter-39a8e.appspot.com/o/WhatsApp%20Video%202023-03-25%20at%2010.56.23%20PM.mp4?alt=media&token=d1e74156-a2d6-4fd7-8bd2-b8ecdfc7c757'.trim().isEmpty) return;
// //incase our text is new text then again initializing
//       controller = VideoPlayerController.network('https://firebasestorage.googleapis.com/v0/b/todoflutter-39a8e.appspot.com/o/WhatsApp%20Video%202023-03-25%20at%2010.56.23%20PM.mp4?alt=media&token=d1e74156-a2d6-4fd7-8bd2-b8ecdfc7c757')
//         ..addListener(() => setState(() {}))
//         ..setLooping(true)
//         ..initialize().then((value) => controller!.play());
//       //
//     }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      // child: widget.index==3||widget.index==10||widget.index==15||widget.index==18||widget.index==25||widget.index==30||widget.index==33?VideoPlayerWidget(url: ''):FeedTileThumbnail(imgUrl: widget.url),
    );

  }
}
