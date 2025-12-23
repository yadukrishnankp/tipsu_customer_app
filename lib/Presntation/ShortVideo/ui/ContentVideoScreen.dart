
import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/ShortVideo/ui/VideoPlayerVideo.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Helper/color_filter_helper.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../controller/conten_screen_controller.dart';
import 'options_screen.dart';
import 'TipsuShortVideo.dart';

class ContentVideoScreen extends StatefulHookConsumerWidget {
  final String thumbnail;
  final GetPostListPostlist entity;
  final int index;
  const ContentVideoScreen({required this.index, Key? key, required this.thumbnail, required this.entity}) : super(key: key);

  @override
  ConsumerState<ContentVideoScreen> createState() => _ContentVideoScreenState();
}

class _ContentVideoScreenState extends ConsumerState<ContentVideoScreen> {


  final FlareControls flareControls = FlareControls();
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
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies

    super.didChangeDependencies();

  }

  @override
  void initState() {
    super.initState();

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
        barrierColor: null,
        // barrierColor: Colors.white.withOpacity(0),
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
                  // backgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.h)),
                  child: Container(
                    color: Colors.transparent,
                      child: Lottie.asset('Assets/heartflutter.json',
                          fit: BoxFit.fill)),
                ),
              ));
        });
  }



  @override
  void dispose() {

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var state= TipsuShortVideoState.of(context);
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
              if(state.alive==true){
                state.toggleAlive();
              }
            },
            onDoubleTap: () async{

              // likePopUp(context);
              flareControls.play("like");

              if(state!.entity.postlist![widget.index]!.liked==false){
                bool val=await contentScreenController.likePost(ref, getPostListPostlist!.id.toString());
                if(val==true){
                  setState(() {
                    // int c=int.parse(getPostListPostlist!.likescount.toString());
                    // c=c+1;
                    // getPostListPostlist=getPostListPostlist!.copyWith(likescount:c.toString(),liked: true);
                    state!.addLike(widget.index);
                    contentScreenController.addNotification(
                      ref,
                      getPostListPostlist!.userid.toString(),
                      getPostListPostlist!.uloginid.toString(),
                      getPostListPostlist!.rid.toString(),
                      getPostListPostlist!.rloginid.toString(),
                      getPostListPostlist!.id.toString(),
                    );
                  });
                }
              }


            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                state!.alive==false?VideoPlayerVideo(entity: widget.entity, index: widget.index):
                ColorFiltered(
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
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Center(
                    child: SizedBox(
                      width: 80,
                      height: 80,
                      child: FlareActor(
                        'Assets/instagram_like.flr',
                        controller: flareControls,
                        animation: 'idle',
                      ),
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


              ],
            ),
          ),
        ),
      );
  }
}
