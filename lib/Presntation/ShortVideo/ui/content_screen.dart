import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:video_player/video_player.dart';

import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Helper/color_filter_helper.dart';
import '../../../app constant/ApiConstant.dart';
import '../controller/conten_screen_controller.dart';
import 'options_screen.dart';

class ContentScreen extends StatefulHookConsumerWidget {

  final String thumbnail;
  final GetPostListPostlist entity;
  final int index;

  const ContentScreen({required this.index,
      Key? key,
      required this.thumbnail,
      required this.entity})
      : super(key: key);

  @override
  _ContentScreenState createState() => _ContentScreenState();
}

class _ContentScreenState extends ConsumerState<ContentScreen> {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _liked = false;
  Size? size ;
  bool alive=false;
  GetPostListPostlist? getPostListPostlist;
  late ContentScreenController contentScreenController;
  List<double> filterList=[];
  List<Map<String,List<double>>> filterMap=[];
  ColorFilterHelper? colorFilterHelper;
  List filterName=[];

  @override
  void initState() {
    super.initState();
    initializePlayer();
    setState(() {
      getPostListPostlist=widget.entity;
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
    });
    contentScreenController =ContentScreenController(entity: getPostListPostlist!);

  }

  likePopUp(BuildContext context){
    showDialog(
        context: context,
        barrierDismissible: false,
        useRootNavigator: false,
        barrierColor: Colors.white.withOpacity(0),
        builder: (_) {
          Future.delayed(Duration(seconds: 1), () {
            Navigator.of(context).pop(true);
          });
          return WillPopScope(
              onWillPop: () async {
                print("backClicked");
                return false;
              },
              child: Padding(
                padding: EdgeInsets.only(left: 10.w, right: 10.w),
                child: Dialog(
                  // The background color
                  backgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.h)),
                  child: Container(
                      child: Lottie.asset('Assets/heartflutter.json',
                          fit: BoxFit.fill)),
                ),
              ));
        });
  }


  Future initializePlayer() async {
    // _videoPlayerController = VideoPlayerController.network(
    //
    //
    // );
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
    // _videoPlayerController!.addListener(() {
    //   if(alive==true){
    //     if(_videoPlayerController!=null){
    //       if(_videoPlayerController!.value.isPlaying==false){
    //         setState(() {
    //           _videoPlayerController!.play();
    //         });
    //       }
    //     }
    //   }
    //   else if(alive==false){
    //     if(_videoPlayerController!=null){
    //       if(_videoPlayerController!.value.isPlaying==true){
    //         setState(() {
    //           _videoPlayerController!.pause();
    //         });
    //       }
    //     }
    //   }
    // });


    setState(() {
      size= _videoPlayerController !.value.size;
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
    final isMute=useState(false);
    final buttonVisible=useState(false);
    return
      Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      body: VisibilityDetector(
          key: Key('my-widget-key'),
        onVisibilityChanged: (info) {
          // var visiblePercentage = info.visibleFraction * 100;
          // print("visibilitydetector");
          // debugPrint(
          //     'Widget ${info.key} is ${visiblePercentage}% visible');
          // if(visiblePercentage==100.0){
          //   alive=true;
          //   setState(() {
          //     _videoPlayerController!.play();
          //   });
          // }
          // else if(visiblePercentage!=100.0){
          //   alive=false;
          // }
        },
        child: GestureDetector(
          onTap: (){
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
          onDoubleTap: () async{

            likePopUp(context);
            if(getPostListPostlist!.liked==false){
              print("insidelike");
              bool val=await contentScreenController.likePost(ref, getPostListPostlist!.id.toString());
              if(val==true){
                setState(() {
                  int c=int.parse(getPostListPostlist!.likescount.toString());
                  c=c+1;
                  getPostListPostlist=getPostListPostlist!.copyWith(likescount:c.toString(),liked: true);
                });
              }
            }


          },
          child: Stack(
            // fit: StackFit.expand,
            children: [
              _chewieController != null &&
                      _chewieController!.videoPlayerController.value.isInitialized
                  ? ColorFiltered(
                colorFilter: ColorFilter.matrix(filterList),
                    child: OverflowBox(
                      maxWidth: double.infinity,
                      maxHeight: double.infinity,
                      alignment: Alignment.center,
                      child: FittedBox(
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        child: InkWell(
                          onTap: (){
                            print("lolo");
                          },
                          onDoubleTap: (){
                            print("lolo");
                          },
                          child: Center(
                            child: Container(
                              height: size!.height,
                              width: size!.width,
                              // child: AspectRatio(
                              //   aspectRatio: 9/16,
                              // aspectRatio: _videoPlayerController!.value.size.aspectRatio,
                              child: VideoPlayer(_videoPlayerController!)
                             // child: Chewie(
                             //    controller: _chewieController!,
                             //  ),
                        // ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  : ColorFiltered(
                colorFilter: ColorFilter.matrix(filterList),
                    child: Container(
                        child: Center(
                        child: Container(
                          height: 100.h,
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
                              imageUrl: ApiConstant.BASE_URL + widget.thumbnail,
                              placeholder: (context, url) => Container(
                                    height: 50.h,
                                    width: double.infinity,
                                    // color: Colors.black,
                                  )),
                        ),
                      )),
                  ),
              // Center(
              //   child: Container(
              //
              //   ),
              // ),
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
                  entity: getPostListPostlist!,
                  videoPlayerController: _videoPlayerController!,
                  index:widget.index ,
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
        ),
      ),
    );
  }
}
