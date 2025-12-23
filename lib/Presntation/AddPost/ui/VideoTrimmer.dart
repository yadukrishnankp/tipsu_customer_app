import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:fraction/fraction.dart';
import 'package:tipsu_user_app/Presntation/AddPost/controller/VideoTrimmerController.dart';
import 'package:tipsu_user_app/Presntation/AddPost/ui/video_edit_screen.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:video_trimmer/video_trimmer.dart';
import 'AddPostScreen.dart';

class VideoTrimmer extends ConsumerStatefulWidget {
  final File media;

  const VideoTrimmer({Key? key, required this.media}) : super(key: key);

  @override
  ConsumerState<VideoTrimmer> createState() => _VideoTrimmerState();
}

class _VideoTrimmerState extends ConsumerState<VideoTrimmer> {
  final Trimmer _trimmer = Trimmer();
  VideoPlayerController? controller;

  double _startValue = 0.0;
  double _endValue = 0.0;

  bool _isPlaying = false;
  bool _progressVisibility = false;
  var SEPIA_MATRIX = [0.39, 0.769, 0.189, 0.0,
    0.0, 0.349, 0.686, 0.168,
    0.0, 0.0, 0.272, 0.534, 0.131,
    0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0];


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    {
      Map<String,dynamic> map={
        "aaa":SEPIA_MATRIX
      };
      if ('https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8'
          .trim()
          .isEmpty) return;
//incase our text is new text then again initializing
      controller = VideoPlayerController.file(
        widget.media,
        videoPlayerOptions: VideoPlayerOptions(
            allowBackgroundPlayback: false, mixWithOthers: true),
        // formatHint: VideoFormat.ss
      )
        ..addListener(() => setState(() {}))
        ..setLooping(true)
        ..initialize().then((value) {
          print("AspectValue"+controller!.value.aspectRatio.toString());
          print("FractionAspect"+Fraction.fromDouble(controller!.value.aspectRatio).toString());
          final fraction = Fraction.fromString(Fraction.fromDouble(1.71).toString());
          print("ReduceedAspect"+1.71.toFraction().toString());
          // final smallestRatio = MathFn().doubleToSmallestRatio(1.7);
          // print("smallestRatio"+smallestRatio); // Output: 3/4
          // controller!.play();
        });
      //
    }
   _loadVideo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bottomNavigationBar: BottomAppBar(
      //   child: Container(
      //     height: 7.h,
      //       child: Text('save')),
      // ),
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        leading: InkWell(
            onTap: (){
              Navigator.pop(context);
            },
            child:Icon(Icons.close,color: Colors.white,size: 3.h,)),
        actions: [
          ElevatedButton(
            onPressed: () async{
              // if(controller!=null){

                // controller!.dispose();
              // }
              if(_isPlaying==true){
                bool playbackState = await _trimmer.videoPlaybackControl(
                  startValue: _startValue,
                  endValue: _endValue,
                );
                setState(() {
                  _isPlaying = playbackState;
                });
              }

              // setState(() {
              //   _isPlaying = playbackState;
              // });
              _saveVideo();

            },
            child: Padding(
              padding: EdgeInsets.only(
                left: 1.h,
                right: 1.h,
              ),
              child: Text(
                "Next",
                style: GoogleFonts.ptSansCaption(
                  textStyle: TextStyle(color: Colors.white, fontSize: 13.sp),
                )
              ),
            ),
            style: ElevatedButton.styleFrom(
                backgroundColor: ColorConstants.primaryColorDark,
                shape: ContinuousRectangleBorder(
                    borderRadius: BorderRadius.circular(2.h)),
                textStyle:
                TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: Container(
        color: Colors.black,
        child: Stack(
          children: [
            Container(
              child: Stack(children: [
                VideoViewer(trimmer: _trimmer),
                Center(
                  child: TextButton(
                    child: _isPlaying
                        ? Icon(
                      Icons.pause,
                      size: 80.0,
                      color: Colors.white,
                    )
                        : Icon(
                      Icons.play_arrow,
                      size: 80.0,
                      color: Colors.white,
                    ),
                    onPressed: () async {
                      bool playbackState = await _trimmer.videoPlaybackControl(
                        startValue: _startValue,
                        endValue: _endValue,
                      );
                      setState(() {
                        _isPlaying = playbackState;
                      });
                    },
                  ),
                ),
                // Positioned(
                //   top: 2.h,
                //     right: 2.h,
                //     child: InkWell(
                //       onTap: (){
                //
                //       },
                //         child:Container(
                //           // margin: EdgeInsets.fromLTRB(5.h, 3.h, 5.h, 1.h),
                //           // width: double.infinity,
                //             child: ElevatedButton(
                //               onPressed: () {
                //                 _saveVideo();
                //
                //               },
                //               child: Padding(
                //                 padding: EdgeInsets.only(
                //                   left: 1.h,
                //                   right: 1.h,
                //                 ),
                //                 child: Text(
                //                   "Next >>",
                //                   style: TextStyle(color: Colors.white, fontSize: 13.sp),
                //                 ),
                //               ),
                //               style: ElevatedButton.styleFrom(
                //                   backgroundColor: ColorConstants.primaryColorDark,
                //                   shape: ContinuousRectangleBorder(
                //                       borderRadius: BorderRadius.circular(2.h)),
                //                   textStyle:
                //                   TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold)),
                //             )) )),
                // Positioned(
                //     top: 3.h,
                //     left: 2.h,
                //     child: InkWell(
                //         onTap: (){
                //           Navigator.pop(context);
                //         },
                //         child:Icon(Icons.close,color: Colors.white,size: 3.h,)))
              ],),
            ),
            Positioned(
              bottom: 7.h,
              left: 0.1.h,
              right: 0.1.h,
              child: Center(
                child: TrimViewer(
                  trimmer: _trimmer,
                  viewerHeight: 50.0,
                  areaProperties: TrimAreaProperties(
                  ),
                  viewerWidth: MediaQuery.of(context).size.width,
                  maxVideoLength: const Duration(seconds: 60),
                  onChangeStart: (value) => _startValue = value,
                  onChangeEnd: (value) => _endValue = value,
                  onChangePlaybackState: (value) =>
                      setState(() => _isPlaying = value),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<String?> _saveVideo() async {
    // setState(() {
    //   _progressVisibility = true;
    // });
    CustomDialog().loadingDialog(context);

    String? _value;

    await _trimmer
        .saveTrimmedVideo(
        startValue: _startValue,
        endValue: _endValue,
        videoFileName:ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()+DateTime.now().toString(),
        applyVideoEncoding: false,
        onSave: (String? outputPath)async {
          print("binu" + outputPath.toString());
          // Navigator.of(context).pushReplacement(
          //   MaterialPageRoute(
          //     builder: (context) => Preview(outputVideoPath: outputPath.toString(),),
          //   ),
          // );
          final uint8list = await VideoThumbnail.thumbnailFile(
            video: outputPath.toString(),
            imageFormat: ImageFormat.JPEG,
            maxWidth: 128, // specify the width of the thumbnail, let the height auto-scaled to keep the source aspect ratio
            quality: 100,
            thumbnailPath: (await getTemporaryDirectory()).path,
          );
          print("thumb"+uint8list.toString());
          // final tempDir = await getTemporaryDirectory();
          // await File(
          //     '${tempDir.path}${DateTime.now().toString()}-${DateTime.now().microsecondsSinceEpoch}.png')
          //     .create()
          //     .then((value2) {
          //   value2.writeAsBytesSync(uint8list);
          controller!.pause();
          Get.to(VideoEditScreen(filePath: outputPath.toString(),thumbnail: uint8list.toString(),));

          Uint8List bytes;

        })
        .then((value) {
      // setState(() {
      //   _progressVisibility = false;
      //   // _value = value;
      // });
      Navigator.of(context).pop();
    });

    return _value;
  }

  void _loadVideo() {
    _trimmer.loadVideo(videoFile: widget.media);
  }




}
