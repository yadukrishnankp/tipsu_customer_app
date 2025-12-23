import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/AddPost/ui/EditPost.dart';
import 'package:tipsu_user_app/Presntation/ShortVideoCommon/controller/short_video_controller.dart';
import 'package:video_player/video_player.dart';

import '../../../Data/Remote/Repository/CartRepository.dart';
import '../../../Data/Remote/Repository/NotificationRepository.dart';
import '../../../Data/Remote/Repository/post_inter_repo.dart';
import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/get_comment_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/self_post_entity.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../../AddPost/ui/ReportPost.dart';
import '../../Cart/state/GetCartState.dart';
import '../../Dialog/CustomDialog.dart';
import '../../OnBoard/controller/SplashScreenController.dart';
import '../../UserProfile/ui/other_profile.dart';
import '../../UserProfile/ui/restaurant_profile_copy.dart';
import '../../UserProfile/ui/user_profile_screen_copy.dart';
import '../ui/shortVideo.dart';
import 'contentVideoController.dart';

class OptionVideoController{


  final VideoPlayerController videoPlayerController;
  final WidgetRef ref;
  final ShortVideoController shortVideoController;
  final int index;
  NotificationRepo notificationRepo=NotificationRepo();



  SelfPostPostlist? entity;

  CartRepository repository = CartRepository();
  PostInterRepository postInterRepository=PostInterRepository();
  bool alive=true;

  OptionVideoController({required this.shortVideoController, required this.index, required this.ref, required this.videoPlayerController,});



  Future<ChatUserModel?> getUser(String id)async{
    try{
      ChatUserModel? chatUserModel=await FirebaseAuthRepository.getUser(id);
      return chatUserModel;
    }
    catch(e){
      print(e.toString());
    }
  }

  addCommentNotification(
      WidgetRef ref,
      String reid,
      String reLoginId,
      String rid,
      String rlLoginId,
      String postId,
      String comment
      )async{
    try{
      ResMessEntity? entity =await notificationRepo.sendNotification(
          ref, reid, reLoginId, "Commented on your post", comment, "post", "user", rid, rlLoginId, postId, "", "");
      if(entity!=null && entity.response.toString()=="Success"){
        ChatUserModel? userModel=await getUser(reLoginId.toString());
        if(userModel!=null){
          String from=ref.read(userDataProvider.notifier).state.logindetails!.username.toString();
          String title=" ${from.toString()}"+" Commented on your post".toString();
          FirebaseAuthRepository.sendPushNotification(userModel, comment, ref,title);
        }
      }

    }
    catch(e){

    }
  }


  addLikeNotification(
      WidgetRef ref,
      String reid,
      String reLoginId,
      String rid,
      String rlLoginId,
      String postId
      )async{
    try{

      ResMessEntity? entity =await notificationRepo.sendNotification(
          ref, reid, reLoginId, "Liked your post", "Liked your post", "post", "user", rid, rlLoginId, postId, "", "");
      if(entity!=null && entity.response.toString()=="Success"){
        ChatUserModel? userModel=await getUser(reLoginId.toString());
        if(userModel!=null){
          String from=ref.read(userDataProvider.notifier).state.logindetails!.username.toString();
          String title=" ${from.toString()}"+"Liked your post".toString();
          FirebaseAuthRepository.sendPushNotification(userModel, "Liked your post", ref,title);
        }
      }

    }
    catch(e){

    }
  }
goToEditPost(){
  Get.back();
  if(videoPlayerController!=null && videoPlayerController.value.isPlaying){
    videoPlayerController.pause();
    Get.to(EditPost(entity: entity!,))!.then((value) {
      if(value==true){
        Get.back();
        Get.back();
      }
      else{
        alive=true;
        videoPlayerController.play();
      }

    });
  }
  else {
    alive=false;
    Get.to(EditPost(entity: entity!,))!.then((value) {
      if(value==true){
        Get.back();
        Get.back();
      }
      else{
        print("resultback"+value.toString());
        alive=true;
        videoPlayerController.play();
      }

    });
  }
}
  goToReportPost(){
    if(videoPlayerController!=null && videoPlayerController.value.isPlaying){
      videoPlayerController.pause();
      Get.to(ReportPost(postId: entity!.id.toString()!!,))!.then((value) {
        alive=true;
        videoPlayerController.play();
      });
    }
    else {
      alive=false;
      Get.to(ReportPost(postId: entity!.id.toString()!,))!.then((value) {
        alive=true;
        videoPlayerController.play();
      });
    }
  }
  goToProfile(String uid,String loginId,){
    if(loginId.toString()==ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()){
      if(ref.read(userDataProvider.notifier).state.logindetails!.type=="User"){
        if(videoPlayerController!=null && videoPlayerController.value.isPlaying){
          videoPlayerController.pause();
          Get.to(UserProfileScreenCopy(),preventDuplicates: false)!.then((value) {
            alive=true;
            videoPlayerController.play();
          });
        }
        else {
          alive=false;
          Get.to(UserProfileScreenCopy(),preventDuplicates: false)!.then((value) {
            alive=true;
            videoPlayerController.play();
          });
        }
      }
      else if(ref.read(userDataProvider.notifier).state.logindetails!.type=="Restaurant"){
        if(videoPlayerController!=null && videoPlayerController.value.isPlaying){
          videoPlayerController.pause();
          Get.to(RestaurantProfileCopy(),preventDuplicates: false)!.then((value) {
            alive=true;
            videoPlayerController.play();
          });
        }
        else {
          alive=false;
          Get.to(RestaurantProfileCopy(),preventDuplicates: false)!.then((value) {
            alive=true;
            videoPlayerController.play();
          });
        }
      }
    }
    else{
      if(videoPlayerController!=null && videoPlayerController.value.isPlaying){
        videoPlayerController.pause();
        Get.to(OtherProfile(loginId: loginId,
            userId: uid),preventDuplicates: false)!.then((value) {
          alive=true;
          videoPlayerController.play();
        });
      }
      else {
        alive=false;
        Get.to(OtherProfile(loginId: loginId,
            userId: uid),preventDuplicates: false)!.then((value) {
          alive=true;
          videoPlayerController.play();
        });
      }
    }

  }


  likePopUp(BuildContext context){
    showDialog(
        context: context,
        barrierDismissible: false,
        useRootNavigator: false,
        builder: (_) {
          Future.delayed(Duration(seconds: 2), () {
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
                      height: 20.h,
                      child: Lottie.asset('Assets/heartflutter.json',
                          fit: BoxFit.fill)),
                ),
              ));
        });
  }

  commentBottomSheet(BuildContext context,WidgetRef ref,String postId,int index,
      String reId,String reLoginid,String rid,String rLoginId){
    TextEditingController textEditingController=TextEditingController();
    bool loading=true;
    var state=ShortVideoState.of(context);


    Future<GetCommentEntity?> getComment()async{
      try{
        GetCommentEntity? entity= await postInterRepository.getComment(ref, postId );
        return entity!;
      }
      catch(e){
        print(e);
      }
    }
    Future<bool?> addComment()async{
      bool val=false;
      try{
        ResMessEntity? entity=await postInterRepository.postComment(ref, postId, textEditingController.text.toString());
        if(entity!=null){
          if(entity!.response=="Success" && entity.message=="Commented successfully"){
            val=true;
            state!.addComment(index);
            addCommentNotification(ref, reId, reLoginid, rid, rLoginId, postId, textEditingController.text.toString());

          }
          else if(entity.response=="Warning" || entity.response=="Error"){
            val=false;
          }
          else{
            val=false;
          }
        }
        else{
          val=false;
        }
      }
      catch(e){

      }
      return val;
    }
    Future<bool?> deleteComment(String commentId)async{
      bool val=false;
      try{
        ResMessEntity? entity=await postInterRepository.deleteComment(ref, postId, commentId);
        if(entity!=null){
          if(entity!.response=="Success" && entity.message=="Comment deleted successfully"){
            val=true;
            state!.removeComment(index);
          }
          else if(entity.response=="Warning" || entity.response=="Error"){
            val=false;
          }
          else{
            val=false;
          }
        }
        else{
          val=false;
        }
      }
      catch(e){

      }
      return val;
    }

    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        enableDrag: true,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          bool loading=true;
          return StatefulBuilder(
            builder: (context, setState) {

              return                 Padding(
                padding: EdgeInsets.only(
                    bottom:
                    MediaQuery.of(context).viewInsets.bottom),
                child:
                Container(
                  height: 70.h,
                  decoration: BoxDecoration(
                    color: ColorConstants.primaryColorDark,
                    borderRadius: new BorderRadius.only(
                      topLeft: const Radius.circular(25.0),
                      topRight: const Radius.circular(25.0),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 2.h),
                        child: Text("Comments",style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight,fontSize: 13.sp
                        ),),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 2.h),
                        child: Column(
                          children: [

                          ],),
                      ),
                      FutureBuilder(
                        future:getComment() ,
                        builder: (context, snapshot) {
                          if(snapshot.connectionState==ConnectionState.done){
                            if(snapshot.hasError){
                              return Expanded(
                                child: Container(
                                  child: Center(
                                    child:  Text("Something went wrong",
                                        style: GoogleFonts.ptSansCaption(
                                            textStyle: TextStyle(
                                                fontSize: 15.sp,
                                                color: ColorConstants.secondaryColorLight)
                                        )),
                                  ),
                                ),
                              );
                            }
                            else if(snapshot.hasData){
                              if(snapshot.data!.response=="Success"){
                                return    Expanded(
                                  child: Container(
                                    margin: EdgeInsets.only(top: 2.h,bottom: 2.h),
                                    child: ListView.builder(
                                      itemCount: snapshot.data!.commentlist!.length,
                                      itemBuilder: (context, index) {
                                        String comment=snapshot.data!.commentlist![index].comment.toString();
                                        String username="";
                                        String profileUrl="";
                                        if(snapshot.data!.commentlist![index].name.toString()!="null" &&
                                            snapshot.data!.commentlist![index].username.toString()!="null"){
                                          username=snapshot.data!.commentlist![index].username.toString();
                                          profileUrl=snapshot.data!.commentlist![index].profileurl.toString();
                                        }
                                        else if(snapshot.data!.commentlist![index].profilename.toString()!="null" &&
                                            snapshot.data!.commentlist![index].restusername.toString()!="null"){
                                          username=snapshot.data!.commentlist![index].restusername.toString();
                                          profileUrl=snapshot.data!.commentlist![index].restprofileurl.toString();
                                        }
                                        return Container(
                                          margin: EdgeInsets.only(top: 0.5.h,bottom: 0.5.h),
                                          child: ListTile(
                                            leading: InkWell(
                                              onTap: (){
                                                state!.toggleAlive();
                                                goToProfile(snapshot.data!.commentlist![index].uid.toString(),
                                                    snapshot.data!.commentlist![index].uloginid.toString());
                                              },
                                              child: CircleAvatar(
                                                radius: 2.h,
                                                child: ClipOval(
                                                  child: CachedNetworkImage(
                                                    imageUrl:ApiConstant.BASE_URL+profileUrl.toString(),
                                                    fit: BoxFit.cover,
                                                    height: 100,
                                                    width: 100,
                                                    errorWidget: (context, url, error) => Icon(Icons.person),
                                                    placeholder: (context, url) => Icon(Icons.person),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            trailing: Container(
                                              child: (ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString()==snapshot.data!.commentlist![index].uid.toString())&&
                                                  (ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()==snapshot.data!.commentlist![index].uloginid.toString())
                                                  ?
                                              InkWell(
                                                  onTap: ()async{
                                                    bool? val=await deleteComment(snapshot.data!.commentlist![index].id.toString());
                                                    if(val==true){
                                                      setState((){
                                                        getComment();
                                                      });
                                                    }
                                                  },
                                                  child: Padding(
                                                    padding:  EdgeInsets.all(1.h),
                                                    child: Icon(Icons.delete,color: ColorConstants.secondaryColorLight,size: 2.h,),
                                                  )):SizedBox(),
                                            ),
                                            subtitle: Text(comment,style: TextStyle(color: ColorConstants.secondaryColorLight)),
                                            title: InkWell(
                                                onTap: (){
                                                  state!.toggleAlive();
                                                  goToProfile(snapshot.data!.commentlist![index].uid.toString(),
                                                      snapshot.data!.commentlist![index].uloginid.toString());
                                                },
                                                child: Text(username,style: TextStyle(color: ColorConstants.secondaryColorLight),)),),
                                        );
                                      },),
                                  ),
                                );
                              }
                              else if(snapshot.data!.response=="Warning"){
                                return Expanded(
                                  child: Container(
                                    child: Center(
                                      child:  Text("No comments",
                                          style: GoogleFonts.ptSansCaption(
                                              textStyle: TextStyle(
                                                  fontSize: 15.sp,
                                                  color: ColorConstants.secondaryColorLight)
                                          )),
                                    ),
                                  ),
                                );
                              }
                              else if(snapshot.data!.response=="Error"){
                                return Expanded(
                                  child: Container(
                                    child: Center(
                                      child:  Text(snapshot.data!.message.toString(),
                                          style: GoogleFonts.ptSansCaption(
                                              textStyle: TextStyle(
                                                  fontSize: 15.sp,
                                                  color: ColorConstants.secondaryColorLight)
                                          )),
                                    ),
                                  ),
                                );
                              }

                            }
                          }
                          return Expanded(
                            child: Container(
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: ColorConstants.secondaryColorLight,
                                ),
                              ),
                            ),
                          );
                        },),
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Container(
                                margin: EdgeInsets.only(left: 3.h,right: 2.h),
                                child: TextFormField(
                                  controller: textEditingController,
                                  onFieldSubmitted: (value)async{
                                    if(value.length!=0){
                                      bool? val=await addComment();
                                      if(val==true){
                                        setState((){
                                          textEditingController.clear();
                                          getComment();
                                        });

                                      }
                                      else{

                                      }
                                    }

                                  },
                                  cursorColor: ColorConstants.secondaryColorLight,
                                  textInputAction: TextInputAction.send,
                                  style:GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight)  ,
                                  decoration: InputDecoration(
                                    floatingLabelBehavior: FloatingLabelBehavior.never,
                                    enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(color: ColorConstants.secondaryColorLight), //<-- SEE HERE
                                    ),
                                    focusedBorder:UnderlineInputBorder(
                                      borderSide: BorderSide(color: ColorConstants.secondaryColorLight), //<-- SEE HERE
                                    ),
                                    labelText: "Comment",
                                    labelStyle:GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight) ,
                                  ),
                                )),
                          ),
                          Expanded(
                              flex:1,
                              child: InkWell(
                                onTap: ()async{

                                  if(textEditingController.text.isNotEmpty){
                                    bool? val=await addComment();
                                    if(val==true){
                                      setState((){
                                        textEditingController.clear();
                                        getComment();
                                      });

                                    }
                                    else{

                                    }
                                  }
                                },
                                child: Padding(
                                  padding: EdgeInsets.only(top: 2.h),
                                  child: Container(
                                      child: Icon(Icons.send,color: ColorConstants.secondaryColorLight,)),
                                ),
                              ))
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        });
  }



  optionBottomSheet(BuildContext context,WidgetRef ref,String postId)async{
    TextEditingController textEditingController=TextEditingController();


    Future<String?> savePost()async{
      String val="";
      try{
        ResMessEntity? entity=await postInterRepository.savePost(ref, postId, );
        if(entity!=null){
          if(entity!.response=="Success" && entity.message=="Video saved"){
            val="saved";
          }
          else if(entity!.response=="Success" && entity.message=="Removed successfully"){
            val="removed";
          }
          else if(entity.response=="Warning" || entity.response=="Error"){
            val="";
          }
          else{
            val="";
          }
        }
        else{
          val="";
        }
      }
      catch(e){

      }
      return val;
    }

    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        enableDrag: true,
        showDragHandle: true,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setState) {
              bool isSave=entity!.saved!;
              String save="";
              if(isSave==true){
                setState((){
                  save="Saved";
                });
              }
              else if(isSave==false){
                setState((){
                  save="Save";
                });
              }

              return                 Padding(
                padding: EdgeInsets.only(
                    bottom:
                    MediaQuery.of(context).viewInsets.bottom),
                child:
                Container(
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: ColorConstants.primaryColorDark,
                    borderRadius: new BorderRadius.only(
                      topLeft: const Radius.circular(25.0),
                      topRight: const Radius.circular(25.0),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 2.h),
                        child: Text("Options",style: GoogleFonts.ptSansCaption(
                            color: ColorConstants.secondaryColorLight,fontSize: 13.sp
                        ),),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 2.h),
                        child: Column(
                          children: [
                            ListTile(
                              title: InkWell(
                                  onTap: ()async{
                                    String? val=await savePost();
                                    print("savep"+val.toString());
                                    if(val=="saved"){

                                      setState((){
                                        print("savep"+val.toString());
                                        entity= entity!.copyWith(saved: true);
                                        isSave=true;
                                        save="Saved";
                                      });


                                    }
                                    else if(val=="removed"){

                                      setState((){
                                        print("savep"+val.toString());
                                        entity= entity!.copyWith(saved: false);
                                        isSave=false;
                                        save="Save";
                                      });

                                    }
                                  },
                                  child: Text(save,style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),)),
                              leading: InkWell(
                                onTap: ()async{
                                  String? val=await savePost();
                                  print("savep"+val.toString());
                                  if(val=="saved"){

                                    setState((){
                                      print("savep"+val.toString());
                                      entity= entity!.copyWith(saved: true);
                                      isSave=true;
                                      save="Saved";
                                    });


                                  }
                                  else if(val=="removed"){

                                    setState((){
                                      print("savep"+val.toString());
                                      entity= entity!.copyWith(saved: false);
                                      isSave=false;
                                      save="Save";
                                    });

                                  }
                                },
                                child: Padding(
                                  padding: EdgeInsets.only(left: 1.h,right: 1.h),
                                  child: Container(child: isSave?Icon(Icons.bookmark_added,color: ColorConstants.secondaryColorLight,):Icon(Icons.bookmark_add_sharp,color: ColorConstants.secondaryColorLight,)),
                                ),
                              ),
                            ),
                            entity!.uloginid.toString()!=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()?
                            InkWell(
                              onTap: () =>goToReportPost(),
                              child: ListTile(
                                leading: Padding(
                                  padding:  EdgeInsets.only(left: 1.h,right: 1.h),
                                  child: Icon(Icons.flag,color: ColorConstants.secondaryColorLight,),
                                ),
                                title: Text("Report",style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
                              ),
                            ):SizedBox(),
                           entity!.uloginid.toString()==ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()?
                           InkWell(
                             onTap: () => goToEditPost(),
                             child: ListTile(
                                leading: Padding(
                                  padding:  EdgeInsets.only(left: 1.h,right: 1.h),
                                  child: Icon(Icons.edit,color: ColorConstants.secondaryColorLight,),
                                ),
                                title: Text("Edit",style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
                              ),
                           ):SizedBox(),
                            Container(child:entity!.uloginid.toString()==ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()?
                            InkWell(
                              onTap: (){
                                Get.back();
                                deleteDialog(context,entity!.id.toString());
                              },
                              child: ListTile(
                                leading: Padding(
                                  padding:  EdgeInsets.only(left: 1.h,right: 1.h),
                                  child: Icon(Icons.delete,color: ColorConstants.secondaryColorLight,),
                                ),
                                title: Text("Delete",style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
                              ),
                            ):Container(),)
                          ],),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        });

  }








  addToCart(WidgetRef ref,BuildContext context) async {
    try {
      if (entity!.status == "Active") {
        ResMessEntity? resMessEntity=await repository.addCart(
            ref,
            entity!.rloginid.toString(),
            entity!.rid.toString(),
            entity!.foodid.toString(),
            entity!.id.toString(),
            entity!.price.toString(),
            "1",
            "0");
        if(resMessEntity!.response=="Success" && resMessEntity.message=="Added successfully"){
          CustomDialog().addedToCartDialog(context);
          // CustomSnackBar().messageSnackBar(context,resMessEntity.message.toString());
          ref.read(getcartProvider.notifier).getCart();
        }
        else if(resMessEntity.response=="Success" && resMessEntity.message=="Item already exist in cart"){
          CustomDialog().messageDialog(context, resMessEntity.message.toString());

          // CustomSnackBar().messageSnackBar(context,resMessEntity.message.toString());
        }
      } else if (entity!.status == "Inactive") {
        CustomDialog().messageDialog(context, "Currently Not Accepting Any Orders");

        // CustomSnackBar().messageSnackBar(context,"Currently Not Accepting Any Orders");
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<bool> likePost(WidgetRef ref,String postId)async{
    bool val =false;
    try{
      ResMessEntity? entity=await postInterRepository.postLike(ref, postId);
      if(entity!=null){
        if(entity.response=="Success" && entity.message=="Liked successfully"){
          val=true;
        }
        else if(entity.response=="Success" && entity.message=="Unliked successfully"){
          val=false;
        }
        else{
          val=false;
        }
      }
      return val;
    }
    catch(e){

    }
    return val;
  }

  deleteDialog(BuildContext context,String postId) {
    deletePost()async{
      // try{
        ResMessEntity? entity=await postInterRepository.postDelete(ref, postId,);
        if(entity!=null){
          if(entity!.response=="Success" && entity.message=="Post deleted successfully"){
            Fluttertoast.showToast(
                msg: "Post deleted successfully",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                textColor: Colors.white,
                fontSize: 16.0
            );
          }
          else{
            Fluttertoast.showToast(
                msg: entity.message.toString(),
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                textColor: Colors.white,
                fontSize: 16.0
            );
          }

        }
        else{

        }
      // }
      // catch(e){
      //   print("postLike"+e.toString());
      // }

    }

    showDialog(
      // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        useRootNavigator: false,
        context: context,
        builder: (_) {

          return Dialog(
            // The background color
              backgroundColor: ColorConstants.darkGery,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2.h)),
              child:StatefulBuilder(builder: (context, setState) {
                return               Container(
                  height: 22.h,
                  // width: 10.w,
                  decoration: BoxDecoration(
                      color: ColorConstants.darkGery,
                      borderRadius: BorderRadius.circular(2.h)),
                  // width: MediaQuery.of(context).size.width*0.45,

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Padding(
                          padding: EdgeInsets.only(top: 2.h),
                          child: Text('Delete',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.ptSansCaption(
                                  color: ColorConstants.secondaryColorLight,
                                  fontSize: 15.sp)),
                        ),
                      ),
                      Expanded(
                        flex: 7,
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.only(left: 2.h,right: 2.h),
                            child: Text(
                              "Are you sure you want delete this post",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.ptSansCaption(
                                  color: ColorConstants.secondaryColorLight,
                                  fontSize: 12.sp),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Row(
                          children: [
                            Expanded(flex:1,child: TextButton(onPressed: () {
                             Get.back();
                              setState((){
                                deletePost();
                              });
                            }, child: Text("Okay",style: GoogleFonts.ptSansCaption(
                                color: ColorConstants.secondaryColorLight
                            )))),
                            Expanded(flex:1,child: TextButton(onPressed: () {
                              Get.back();
                            }, child: Text("Cancel",style: GoogleFonts.ptSansCaption(
                                color: Colors.grey
                            ))))
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },)
          );
        });
  }

}