import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Helper/date_time_helper.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/ShortVideo/ui/TipsuShortVideo.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/ui/other_profile.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:video_player/video_player.dart';

import '../../../Domain/model/get_post_list_entity.dart';
import '../../../Helper/life_cycle_event_handler.dart';
import '../../Cart/ui/cart_bottom_sheet.dart';
import '../../chat/ui/ChatListBottomSheet.dart';
import '../controller/OptionScreenController.dart';

class OptionsScreen extends StatefulHookConsumerWidget {
  final GetPostListPostlist entity;
  final VideoPlayerController videoPlayerController;
  final int index;


  OptionsScreen({required this.index, required this.videoPlayerController, required this.entity});

  @override
  ConsumerState createState() => _OptionsScreenState();
}

class _OptionsScreenState extends ConsumerState<OptionsScreen> {
  OptionScreenController? _controller ;
  String date="";


  @override
  void didUpdateWidget(covariant OptionsScreen oldWidget) {
    // TODO: implement didUpdateWidget
    print("heyhello");
    setState(() {
      _controller!.entity=widget.entity;
    });
    super.didUpdateWidget(oldWidget);
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies

    super.didChangeDependencies();
  }

  @override
  void initState() {
    // TODO: implement initState
    _controller=OptionScreenController(videoPlayerController: widget.videoPlayerController,ref: ref);
    widget.videoPlayerController.addListener((){
      if(widget.videoPlayerController.value.isPlaying){
        if(_controller!.alive==false){
          widget.videoPlayerController.pause();
        }
      }

    });



    setState(() {
      _controller!.entity=widget.entity;
      date=DateTiMeHelper().timeAgo(_controller!.entity!.createddate.toString())!;
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context,) {
    // final isLiked=useState(entity.liked);
    // final isSave=useState(entity.saved);
    // final likeCount=useState(entity.likescount);
    // final commentCount=useState(entity.commentcount);
    final titleExpand=useState(false);
    final descriptionExpand=useState(false);
    var state=TipsuShortVideoState.of(context);
    return Container(
      color: titleExpand.value||descriptionExpand.value ?Colors.black38:Colors.transparent,
      child: Row(
        children: [
          Expanded(
            flex: 13,
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    // height: double.infinity,
                    // color: Colors.red,
                    child: Row(
                      children: [
                        Expanded(
                          flex:3,
                          child: InkWell(
                            onTap: (){
                              state!.toggleAlive();
                              _controller!.goToProfile(widget.entity.userid.toString(), widget.entity.uloginid.toString());
                            },
                            child: Padding(
                              padding: EdgeInsets.only(top: 1.5.h),
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child:profileImage(),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                            flex: 10,
                            child: Container(
                              margin: EdgeInsets.only(top: 1.2.h),
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(

                                  // height: 10.h,
                                  child: Column(
                                    children: [
                                      Container(
                                        child: Column(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(top: 0.h),
                                              child: Row(
                                                children: [
                                                  Flexible(
                                                      child: InkWell(
                                                        onTap: (){
                                                          state!.toggleAlive();
                                                          _controller!.goToProfile(widget.entity.userid.toString(), widget.entity.uloginid.toString());


                                                          // if(widget.videoPlayerController!=null && widget.videoPlayerController.value.isPlaying){
                                                           //   widget.videoPlayerController.pause();
                                                           //   Get.to(OtherProfile(loginId: _controller!.entity!.uloginid.toString(),
                                                           //       userId: _controller!.entity!.userid.toString()))!.then((value) {
                                                           //     _controller!. alive=true;
                                                           //     widget.videoPlayerController.play();
                                                           //
                                                           //   });
                                                           // }
                                                           // else {
                                                           //   _controller!. alive=false;
                                                           //   Get.to(OtherProfile(loginId: _controller!.entity!.uloginid.toString(),
                                                           //       userId: _controller!.entity!.userid.toString()))!.then((value) {
                                                           //     _controller!. alive=true;
                                                           //     widget.videoPlayerController.play();
                                                           //   });
                                                           // }



                                                        },
                                                        child: Padding(
                                                    padding: EdgeInsets.only(
                                                          left: 0, right: 0.2.h),
                                                    child: Text(
                                                        _controller!.entity!.rloginid.toString()==_controller!.entity!.uloginid.toString()?
                                                        _controller!.entity!.restaurantname.toString():_controller!.entity!.name.toString(),
                                                        style: GoogleFonts.ptSansCaption(
                                                          textStyle: TextStyle(
                                                              color: ColorConstants.secondaryColorLight,
                                                              fontSize: 12.sp,
                                                              fontWeight:
                                                              FontWeight.w700)
                                                        ),
                                                        overflow:
                                                            TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                      )),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        right: 0.2.h, left: 0.2.h),
                                                    child: Text(_controller!.entity!.rloginid.toString()==_controller!.entity!.uloginid.toString()?'':"",
                                                        style: GoogleFonts.ptSansCaption(
                                                          textStyle: TextStyle(
                                                            color: ColorConstants.secondaryColorLight,
                                                            fontSize: 12.sp,
                                                          )
                                                        )),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(top: _controller!.entity!.rloginid==_controller!.entity!.uloginid?0: 0.5.h,
                                                  bottom:_controller!.entity!.rloginid==_controller!.entity!.uloginid?0: 0.5.h),
                                              child: Container(
                                                child: _controller!.entity!.rloginid==_controller!.entity!.uloginid?Container():
                                                InkWell(
                                                  onTap: (){
                                                    state!.toggleAlive();
                                                    _controller!.goToProfile(widget.entity.rid.toString(), widget.entity.rloginid.toString());


                                                  },
                                                  child: Row(
                                                    children: [
                                                      Align(
                                                        alignment: Alignment.centerLeft,
                                                        child: Padding(
                                                          padding: EdgeInsets.only(
                                                              left: 0, right: 0.2.h),
                                                          child: Icon(Icons.restaurant_menu_sharp,color: ColorConstants.secondaryColorLight,size: 2.h,),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment: Alignment.centerLeft,
                                                        child: Padding(
                                                          padding: EdgeInsets.only(
                                                              left: 0, right: 0.2.h),
                                                          child: Text(
                                                            _controller!.entity!.restaurantname.toString(),
                                                            style: GoogleFonts.ptSansCaption(
                                                              textStyle: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 11.sp,
                                                                  fontWeight: FontWeight.bold)
                                                            ),
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ),
                                                      ),

                                                    ],
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Container(
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                                left: 0.h, right: 0.2.h),
                                            child: Text(
                                              date.toString(),
                                              style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10.sp,
                                                )
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ))
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      // RegExp regex = RegExp(r'\s*\n\s*|<br>', multiLine: true);
                      // final descriptionLength =regex.allMatches(_controller!.entity!.description.toString()).length + 1;
                      // final titleLength = regex.allMatches(_controller!.entity!.title.toString()).length + 1;
                      // print("desclength"+descriptionLength.toString());
                      // if(titleLength>1 || descriptionLength>1){
                        if(titleExpand.value){
                          titleExpand.value=false;
                        }
                        else{
                          titleExpand.value=true;
                        }
                      // }
                    },
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 3.h, top: 1.h, right: 1.h, bottom: 0.3.h),
                              child: Container(
                                // height: 5.h,
                                child: InkWell(
                                  onTap: (){
                                    // final numLines = '\n'.allMatches(_controller!.entity!.title.toString()).length + 1;
                                    // if(numLines>1){
                                    //
                                    // }
                                    // final descriptionLength = '\n'.allMatches(_controller!.entity!.description.toString()).length + 1;
                                    // final titleLength = '\n'.allMatches(_controller!.entity!.title.toString()).length + 1;
                                    // if(titleLength>1 ||descriptionLength>1){
                                      if(titleExpand.value){
                                        titleExpand.value=false;
                                      }
                                      else{
                                        titleExpand.value=true;
                                      }
                                    // }

                                  },
                                  child: Text(
                                    _controller!.entity!.title.toString(),
                                    maxLines:titleExpand.value? null:1,
                                    style: GoogleFonts.ptSansCaption(
                                        textStyle: TextStyle(
                                          color: ColorConstants.secondaryColorLight,
                                          fontSize: 13.sp,
                                        )
                                    ),
                                    overflow:titleExpand.value? TextOverflow.visible:TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 3.h,  right: 1.h, bottom: 1.h),
                              child: Container(
                                // height: 5.h,
                                child: InkWell(
                                  onTap: (){
                                    // final descriptionLength = '\n'.allMatches(_controller!.entity!.description.toString()).length + 1;
                                    // final titleLength = '\n'.allMatches(_controller!.entity!.title.toString()).length + 1;
                                    // if(titleLength>1 ||descriptionLength>1){
                                      if(titleExpand.value){
                                        titleExpand.value=false;
                                      }
                                      else{
                                        titleExpand.value=true;
                                      }
                                    // }
                                  },
                                  child: Text(
                                    _controller!.entity!.description.toString(),
                                    maxLines:titleExpand.value? null:1,
                                    style: GoogleFonts.ptSansCaption(
                                        textStyle: TextStyle(
                                          color: ColorConstants.secondaryColorLight,
                                          fontSize: 11.sp,
                                        )
                                    ),
                                    overflow:titleExpand.value? null:TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 3.h,)
                ],
              ),
            ),
          ),
          // Expanded(
          //   flex: 6,
          //   child: Container(
          //     height: double.infinity,
          //     color: Colors.pink,
          //   ),
          // ),
          // Expanded(
          //   flex: 3,
          //   child: Container(
          //     height: double.infinity,
          //     child: Stack(
          //       children: [
          //         Positioned(
          //             bottom: 4.h,
          //             right: 0.2.h,
          //             child: Center(
          //                 child: Container(
          //               decoration: BoxDecoration(
          //                   border: Border.all(color: Colors.white),
          //                   borderRadius: BorderRadius.circular(2.h)),
          //               child: Padding(
          //                 padding: EdgeInsets.only(left: 1.5.h,right: 1.5.h,top: 0.5.h,bottom: 0.5.h),
          //                 child: Text(
          //                   'Follow',
          //                   style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.white,
          //                       fontWeight: FontWeight.w600),
          //                 ),
          //               ),
          //             )))
          //       ],
          //     ),
          //   ),
          // ),
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                Positioned(
                  bottom: 4.h,
                  child: Container(
                    child: Column(
                      children: [
                        FloatingActionButton(
                            child: Icon(Icons.shopping_bag,color: ColorConstants.secondaryColorLight,),
                            backgroundColor: ColorConstants.primaryColorDark,
                            mini: true,
                            onPressed: () {
                              if(ref.read(userDataProvider.notifier).state.logindetails!.type=="Restaurant"){
                                CustomDialog().messageDialog(context, 'Restaurant have no access to cart');
                                // CustomSnackBar().messageSnackBar(context, 'Restaurant have no access to cart');
                              }
                              else{
                                if(_controller!.videoPlayerController!=null && _controller!.videoPlayerController.value.isPlaying){
                                  _controller!.videoPlayerController.pause();
                                  showModalBottomSheet(
                                    backgroundColor: Colors.transparent,
                                    isScrollControlled: true,
                                    context: context,
                                    builder: (_) => CartBottomSheet(
                                      foodId: widget.entity.foodid.toString(),
                                      rid: widget.entity.rid.toString(),
                                      rLoginId: widget.entity.rloginid.toString(),
                                      postId: widget.entity.id.toString(),
                                      screen: "other",
                                      cartId: "",
                                    ),
                                  ).then((value) {
                                    if(value==true){
                                      _controller!.alive=false;
                                      _controller!.videoPlayerController.pause();
                                    }
                                    else{
                                      _controller!.alive=true;
                                      _controller!.videoPlayerController.play();
                                    }
                                  });
                                }
                                else {
                                  _controller!.alive=false;
                                  showModalBottomSheet(
                                    backgroundColor: Colors.transparent,
                                    isScrollControlled: true,
                                    context: context,
                                    builder: (_) => CartBottomSheet(
                                      foodId: widget.entity.foodid.toString(),
                                      rid: widget.entity.rid.toString(),
                                      rLoginId: widget.entity.rloginid.toString(),
                                      postId: widget.entity.id.toString(),
                                      screen: "other",
                                      cartId: "",
                                    ),
                                  ).then((value) {
                                    if(value==true){
                                      _controller!.alive=false;
                                      _controller!.videoPlayerController.pause();
                                    }
                                    else{
                                      _controller!.alive=true;
                                      _controller!.videoPlayerController.play();
                                    }

                                  });
                                }
                              }

                            }),
                        SizedBox(
                          height: 2.h,
                        ),
                        Column(
                          children: [
                            InkWell(
                              onTap: ()async{

                                  if(state!.entity.postlist![widget.index].liked==true){

                                    bool val=await _controller!.likePost(ref,_controller!. entity!.id.toString());
                                    if(val==true){
                                      state.addLike(widget.index);
                                    }
                                    else if(val==false){
                                      state.removeLike(widget.index);
                                    }

                                  }
                                  else if(state!.entity.postlist![widget.index].liked==false){
                                    bool val=await _controller!.likePost(ref, _controller!.entity!.id.toString());
                                    if(val==true){
                                      state.addLike(widget.index);
                                      _controller!.addLikeNotification(ref, state!.entity.postlist![widget.index].userid.toString(),
                                          state!.entity.postlist![widget.index].uloginid.toString(),
                                          state!.entity.postlist![widget.index].rid.toString(),
                                          state!.entity.postlist![widget.index].rloginid.toString(),
                                          state!.entity.postlist![widget.index].id.toString()
                                      );
                                    }
                                    else if(val==false){
                                      state.removeLike(widget.index);
                                    }

                                  }

                              },
                              child: Icon(state!.entity.postlist![widget.index].liked==true ? CupertinoIcons.heart_fill: CupertinoIcons.heart,
                                  size: 33,
                                  color:state!.entity.postlist![widget.index].liked==true ? Colors.red: Colors.white
                              ),
                            ),
                            Text(
                              state!.entity.postlist![widget.index].likescount.toString(),
                              // _controller!. entity!.likescount.toString(),
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        InkWell(
                          onTap: (){
                            _controller!..commentBottomSheet(context,ref,_controller!.entity!.id.toString(),widget.index,
                                _controller!.entity!.userid.toString(),
                                _controller!.entity!.uloginid.toString(),
                                _controller!.entity!.rid.toString(),
                                _controller!.entity!.rloginid.toString()
                            );
                          },
                            child: iconDetail(CupertinoIcons.chat_bubble,state!.entity.postlist![widget.index].commentcount.toString())),
                        SizedBox(
                          height: 2.h,
                        ),
                        InkWell(
                          onTap: (){
                            showModalBottomSheet(
                              backgroundColor: Colors.transparent,
                              isScrollControlled: true,
                              context: context,
                              builder: (_) => ChatLisBottomSheet(
                                postId: widget.entity.id.toString(),
                              ),
                            );
                          },
                            child: iconDetail(CupertinoIcons.arrow_turn_up_right, '')),
                        SizedBox(
                          height: 2.h,
                        ),
                        InkWell(
                          onTap: ()async{
                              _controller!.optionBottomSheet(context, ref,_controller!. entity!.id.toString());
                          },
                          child: Icon(CupertinoIcons.ellipsis_vertical,
                              size: 22, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  profileImage(){
    if(_controller!.entity!.rloginid.toString()==_controller!.entity!.uloginid.toString()){
      return Container(
        // color: Colors.blue,
        child: Padding(
          padding: EdgeInsets.only(
              left: 2.h, right: 1.h),
          child: CircleAvatar(
            backgroundColor: Colors.grey,
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: ApiConstant.BASE_URL +
                    _controller!. entity!.restaurantprofileurl.toString(),
                height: 100,
                width: 100,
                fit: BoxFit.cover,
                  errorWidget: (context, url, error) {
                    return Icon(Icons.person,color: ColorConstants.primaryColorDark,
                      size: 4.h,);
                  }
              ),
            ),
            radius: 2.h,
          ),
        ),
      );
    }
    else if(_controller!.entity!.rloginid.toString()!=_controller!.entity!.uloginid.toString()){
     return Container(
        // color: Colors.blue,
        child: Padding(
          padding: EdgeInsets.only(
              left: 2.h, right: 1.h),
          child: CircleAvatar(
            backgroundColor: Colors.grey,
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: ApiConstant.BASE_URL +
                    _controller!.entity!.profileurl.toString(),
                height: 100,
                width: 100,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) {
                 return Icon(Icons.person,color: ColorConstants.primaryColorDark,
                 size: 4.h,);
                },
              ),
            ),
            radius: 2.h,
          ),
        ),
      );
    }
  }

  Column iconDetail(IconData icon, String number) {
    return Column(
      children: [
        Icon(
          icon,
          size: 33,
          color: Colors.white,
        ),
        Text(
          '$number',
          style: TextStyle(
              fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white),
        )
      ],
    );
  }
  Column likeIconDetail(IconData icon, String number,bool status) {
    return Column(
      children: [
        Icon(status==true ? CupertinoIcons.heart_fill: CupertinoIcons.heart_fill,
          size: 33,
          color:status==true ? Colors.red: Colors.white
        ),
        Text(
          '$number',
          style: TextStyle(
              fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white),
        )
      ],
    );
  }


}

