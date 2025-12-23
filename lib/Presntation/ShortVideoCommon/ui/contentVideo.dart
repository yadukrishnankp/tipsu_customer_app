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
import 'package:tipsu_user_app/Presntation/ShortVideoCommon/ui/VideoPlayerCommon.dart';
import 'package:tipsu_user_app/Presntation/ShortVideoCommon/ui/shortVideo.dart';
import 'package:video_player/video_player.dart';

import '../../../Domain/model/self_post_entity.dart';
import '../../../Helper/color_filter_helper.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../controller/contentVideoController.dart';
import '../controller/short_video_controller.dart';
import 'OptionsVideo.dart';
class ContentVideo extends StatefulHookConsumerWidget {
  final String thumbnail;
  final SelfPostPostlist entity;
  final ShortVideoController shortVideoController;
  final int index;
  const ContentVideo({required this.index, required this.shortVideoController, required this.thumbnail, required this.entity, Key? key}) : super(key: key);

  @override
  ConsumerState<ContentVideo> createState() => _ContentVideoState();
}

class _ContentVideoState extends ConsumerState<ContentVideo> {

  final FlareControls flareControls = FlareControls();
  bool _liked = false;
  Size? size ;
  SelfPostPostlist? getPostListPostlist;
  late ContentVideoController contentVideoController;
  List<double> filterList=[];
  List<Map<String,List<double>>> filterMap=[];
  ColorFilterHelper? colorFilterHelper;
  List filterName=[];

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
    contentVideoController =ContentVideoController(entity: getPostListPostlist!);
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




  @override
  void dispose() {

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {

    var state= ShortVideoState.of(context);

    return
      Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        body: GestureDetector(
          onTap: (){

            if(state.alive==true){
              state.toggleAlive();
            }

          },
          onDoubleTap: () async{

            // likePopUp(context);
            flareControls.play("like");
            if(state!.postlist![widget.index]!.liked==false){
              print("insidelike");
              bool val=await contentVideoController.likePost(ref, getPostListPostlist!.id.toString());
                if(val==true){
                  setState(() {
                    state!.addLike(widget.index);
                    contentVideoController.addNotification(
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
             state!.alive==false? VideoPlayerCommon(entity: widget.entity,shortVideoController: widget.shortVideoController,index: widget.index,)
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
              // Center(
              //   child: Container(
              //
              //   ),
              // ),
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
      );
  }
}
