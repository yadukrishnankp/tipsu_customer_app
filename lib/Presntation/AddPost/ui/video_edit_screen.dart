import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Helper/color_filter_helper.dart';
import 'package:video_player/video_player.dart';
import '../../../app constant/ColorConstants.dart';
import 'AddPostScreen.dart';
class VideoEditScreen extends StatefulHookConsumerWidget {
  final String filePath;
  final String thumbnail;
  const VideoEditScreen({required this.thumbnail, required this.filePath, Key? key}) : super(key: key);

  @override
  ConsumerState<VideoEditScreen> createState() => _VideoEditScreenState();
}

class _VideoEditScreenState extends ConsumerState<VideoEditScreen> {
  late ColorFilterHelper colorFilterHelper;
  List<Map<String, List<double>>> filterList = [];
  List filterName = [];
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  List<double> filter=[];
  bool isButtonVisible=true;

  @override
  void initState() {
    // TODO: implement initState
    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    colorFilterHelper = ColorFilterHelper();
    colorFilterHelper.loadFilterList();
    filterList = colorFilterHelper.loadFilterMap();
    filterName = colorFilterHelper.filterListName;
    filter=filterList[0][filterName[0]]!;
    initializePlayer();
    // });
    super.initState();
  }

  Future initializePlayer() async {
    _videoPlayerController = VideoPlayerController.file(File(widget.filePath.toString()));
    await Future.wait([_videoPlayerController!.initialize()]);
    setState(() {
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: false,
        showControls: false,
        looping: true,
        allowMuting: false,
        allowFullScreen: true,
        showControlsOnInitialize: false,
        allowPlaybackSpeedChanging: false,
      );
    });


  }

  @override
  void dispose() {
    _videoPlayerController!.dispose();
    if (_chewieController != null) {
      _chewieController!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedFilterIndex=useState(0);
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
        appBar:AppBar(
          centerTitle: true,
          elevation: 0,
          actions: [
            ElevatedButton(
              onPressed: () async{
                if(_chewieController!.isPlaying){
                _chewieController!.pause();
                }
Get.to(AddPostScreen(
                  thumbnail: widget.thumbnail.tr,
                  video: widget.filePath.toString(),
filter: filterName[selectedFilterIndex.value].toString(),));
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
            "Filter",
            style: GoogleFonts.ptSansCaption(
                textStyle: TextStyle(
                  color: ColorConstants.secondaryColorLight,
                )),
          ),
        ),
      body: Container(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children:[
            Center(
              child: Container(
                child: _chewieController != null &&
                    _chewieController!.videoPlayerController.value.isInitialized
                    ? Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if(isButtonVisible){
                            isButtonVisible=false;
                          }
                          else{
                            isButtonVisible=true;
                          }
                        });
                      },
                      child: Center(
                        child: ColorFiltered(
                          colorFilter: ColorFilter.matrix(filter),
                          child: AspectRatio(
                            aspectRatio: _videoPlayerController!.value.size.aspectRatio,
                            child: Chewie(
                              controller: _chewieController!,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Container(
                        child: Visibility(
                          visible: isButtonVisible,
                          child: InkWell(
                            onTap: (){
                              if(_chewieController!.isPlaying){
                                setState(() {
                                  _chewieController!.pause();
                                });

                              }
                              else{

                                setState(() {
                                  _chewieController!.play();
                                  isButtonVisible=false;
                                });
                              }
                            },
                              child: _chewieController!.isPlaying ?Icon(Icons.pause,color: ColorConstants.secondaryColorLight,size: 10.h):
                              Icon(Icons.play_arrow,color: ColorConstants.secondaryColorLight,size: 10.h)),
                        ),
                      ),
                    )
                  ],
                )
                    : Container(
                    child: Center(
                      child: Container(
                        // height: 100.h,

                          child:CircularProgressIndicator(
                            color: ColorConstants.secondaryColorLight,
                          )
                      ),
                    )),
              ),
            ),
            Container(
              height: 20.h,
              child: ListView.builder(
                itemCount: filterList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  // print("filter"+filterList[index]["vintage"].toString());
                  List<double> key = filterList[index][filterName[index]]!;
                  print("filter" + key.toString());
                  return GestureDetector(
                    onTap: (){
                      setState(() {
                        filter=filterList[index][filterName[index]]!;
                        selectedFilterIndex.value=index;
                      });
                    },
                    child: Container(
                      child: Column(
                        children: [
                          Container(
                            height: 8.h,
                            width: 15.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(1.h),
                              border: Border.all(
                                width: 0.3.h,
                                color: selectedFilterIndex.value==index ? ColorConstants.secondaryColorLight:Colors.transparent
                              )
                            ),
                            margin: EdgeInsets.only(left: 1.5.h, right: 1.5.h),
                            child: ColorFiltered(
                                colorFilter: ColorFilter.matrix(key),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(1.h),
                                  child: Image.file(
                                    File(widget.thumbnail.toString()),
                                    fit: BoxFit.fill,
                                  ),
                                )),
                          ),
                          Text(filterName[index].toString(),style: GoogleFonts.ptSansCaption(
                              textStyle: TextStyle(
                                  color: ColorConstants
                                      .secondaryColorLight,
                                  fontSize: 11.sp)),)
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ]




        ),
      ),
    );
  }
}
