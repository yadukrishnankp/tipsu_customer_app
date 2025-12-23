

import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/ShortVideo/ui/TipsuShortVideo.dart';
import 'package:video_player/video_player.dart';

import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Helper/color_filter_helper.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import 'options_screen.dart';

class VideoPlayerVideo extends StatefulHookConsumerWidget {
  final GetPostListPostlist entity;
  final int index;
  const VideoPlayerVideo({required this.entity, required this.index, Key? key}) : super(key: key);

  @override
  ConsumerState<VideoPlayerVideo> createState() => _VideoPlayerVideoState();
}

class _VideoPlayerVideoState extends ConsumerState<VideoPlayerVideo> {

  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  Size? size ;
  List<double> filterList=[];
  List<Map<String,List<double>>> filterMap=[];
  ColorFilterHelper? colorFilterHelper;
  List filterName=[];

  Future initializePlayer() async {

    String path =widget.entity.videourl.toString();
    _videoPlayerController=VideoPlayerController.networkUrl(Uri.parse(path));
    await Future.wait([_videoPlayerController!.initialize()]);
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: true,
      showControls: false,
      looping: true,
      allowMuting: true,
      // aspectRatio: 9/16,
      // aspectRatio: double.parse(widget.entity.hlsaspectratio.toString()),
      // aspectRatio: 1,
      // aspectRatio: _videoPlayerController!.value.size.aspectRatio,
      allowFullScreen: true,
      showControlsOnInitialize: false,
      allowPlaybackSpeedChanging: false,
    );



    setState(() {
      size= _videoPlayerController !.value.size;


    });
  }
  setColorFilter(){
    colorFilterHelper=ColorFilterHelper();
    colorFilterHelper!.loadFilterList();
    colorFilterHelper!.loadFilterMap();
    filterMap=colorFilterHelper!.filterListMap;
    if(filterMap.length!=0){
      for(int i=0;i<filterMap.length;i++){
        String result = filterMap[i].keys.toString().replaceAll(RegExp('[^A-Za-z0-9]'), '');
        if(result==widget.entity.videofilter.toString()){
          filterList=filterMap[i][result]!;
        }
      }
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    initializePlayer();
    setColorFilter();
    super.initState();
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
    var state= TipsuShortVideoState.of(context);
    final isMute=useState(false);
    final buttonVisible=useState(false);
    return GestureDetector(
      onTap: () {
        print("onTapPressed");
        buttonVisible.value=true;
        if(isMute.value==false){
          _videoPlayerController!.setVolume(0.0);
          isMute.value=true;
        }
        else if(isMute.value==true) {
          _videoPlayerController!.setVolume(1);
          isMute.value=false;
        }
        Future.delayed(Duration(seconds:2 )).then((value){
          buttonVisible.value=false;
        });
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          _chewieController != null &&
              _chewieController!.videoPlayerController.value.isInitialized
              ?_videoPlayerController!.value.size.height<_videoPlayerController!.value.size.width? Center(
            child: ColorFiltered(
                colorFilter: ColorFilter.matrix(filterList),
                child: AspectRatio(
                  // aspectRatio: 9/16,
                    aspectRatio: _videoPlayerController!.value.size.aspectRatio,
                    child: VideoPlayer(_videoPlayerController!)
                  // child: Chewie(
                  //    controller: _chewieController!,
                  //  ),
                  // ),
                )),
          ):
          ColorFiltered(
              colorFilter: ColorFilter.matrix(filterList),
              child: AspectRatio(
                // aspectRatio: 9/16,
                  aspectRatio: _videoPlayerController!.value.size.aspectRatio,
                  child: VideoPlayer(_videoPlayerController!)
                // child: Chewie(
                //    controller: _chewieController!,
                //  ),
                // ),
              ))
              :ColorFiltered(
            colorFilter: ColorFilter.matrix(filterList),
            child: Container(
                child: Center(
                  child: Container(
                    // height: 100.h,
                    width: 100.w,
                    child: CachedNetworkImage(
                        errorWidget: (context, url, error) {
                          return Container(
                            child: Container(
                              height: 25.h,
                              width: double.infinity,
                              // color: Colors.black,
                            ),
                          );
                        },
                        fit: BoxFit.cover,
                        imageUrl: ApiConstant.BASE_URL + widget.entity.thumbnailurl.toString(),
                        placeholder: (context, url) => Container(
                          height: 50.h,
                          width: double.infinity,
                          // color: Colors.black,
                        )),
                  ),
                )),
          ),
          Center(
            child: Container(
              child: Visibility(
                visible: buttonVisible.value,
                child:isMute.value? Icon(Icons.volume_off,color: ColorConstants.secondaryColorLight,size: 5.h,):
                Icon(Icons.volume_up,color: ColorConstants.secondaryColorLight,size: 5.h,),
              ),
            ),
          ),


          // Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           CircularProgressIndicator(),
          //           SizedBox(height: 10),
          //           Text('Loading...')
          //         ],
          //       ),
          // if (_liked)
          //   Center(
          //     child: LikeIcon(),
          //   ),

          Align(
            alignment: Alignment.bottomCenter,
            child: OptionsScreen(
              entity: widget.entity!,
              videoPlayerController: _videoPlayerController!,
              index: widget.index,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 3.h),
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                child:  Padding(
                  padding: EdgeInsets.only(top: 1.h),
                  child: Container(
                    height: 5.h,
                    child: Row(
                      children: [
                        Expanded(
                            flex: 1,
                            child: Container(
                              child: InkWell(
                                onTap: (){
                                  Get.back();
                                },
                                child: Padding(
                                  padding: EdgeInsets.all(1.h),
                                  child: Icon(
                                    Icons.arrow_back_ios,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )),
                        Expanded(
                            flex: 4,
                            child: Padding(
                              padding: EdgeInsets.only(right: 1.h),
                              child: Container(
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: Container(
                                    // decoration: BoxDecoration(
                                    //     borderRadius: BorderRadius.all(
                                    //         Radius.circular(1.h)),
                                    //     border: Border.all(color: Colors.white)),
                                    child: Padding(
                                      padding: EdgeInsets.only(left: 1.h,right: 1.h,top: 0.5.h,bottom: 0.5.h),
                                      child: Text(
                                        widget.entity.foodname.toString(),
                                        style: GoogleFonts.ptSansCaption(
                                            textStyle: TextStyle(
                                                color: Colors.white,
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w700
                                            )
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ))
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
