import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/chat/ui/ChatScreen.dart';
import 'package:tipsu_user_app/Presntation/widgets/MessageText.dart';

import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../../RestaurentMenu/ui/RestaurentMenu.dart';
import '../../ShortVideoCommon/ui/shortVideo.dart';
import '../controller/other_profile_controller.dart';
import 'followers_and_following.dart';

class OtherProfile extends StatefulHookConsumerWidget {
  final String userId;
  final String loginId;
  const OtherProfile({required this.userId, required this.loginId,  Key? key}) : super(key: key);

  @override
  ConsumerState<OtherProfile> createState() => _OtherProfileState();
}


class _OtherProfileState extends ConsumerState<OtherProfile> with TickerProviderStateMixin {
  OtherProfileController? otherProfileController;
  ScrollController? _scrollViewController;
  bool isChat =false;
  late TabController tabBarController;
  ChatUserModel? chatUserModel;
  List <ChatUserModel>list=[];

  @override
  void initState() {
    // TODO: implement initState
    print("userId"+widget.loginId.toString());
    otherProfileController=OtherProfileController();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
      otherProfileController!.getProfile(ref, widget.userId, widget.loginId);
      if(await FirebaseAuthRepository.userChatExist(ref,widget.loginId)){
        print("userexist");
       chatUserModel=await FirebaseAuthRepository.getUser(widget.loginId);
       print("userexist"+chatUserModel!.userName.toString());
       isChat=true;
      }
      else{
        print("usenotrexist");

      }

    });
    _scrollViewController = new ScrollController();
    this.tabBarController = TabController(length: 2, vsync: this);
    _scrollViewController!.addListener(pagination);
    super.initState();
  }

  @override
  void dispose() {
    if(_scrollViewController!=null){
      _scrollViewController!.dispose();
      _scrollViewController!.removeListener(() {});

    }
    super.dispose();

  }

  void pagination() {
    if ((_scrollViewController!.position.pixels ==
        _scrollViewController!.position.maxScrollExtent) ) {
      if(otherProfileController!.selfPostPage.toString()!="null" && otherProfileController!.selfPostTotalPage.toString()!="null"){
        if(int.parse(otherProfileController!.selfPostTotalPage.toString())>=int.parse(otherProfileController!.selfPostPage.toString())){
          otherProfileController!.getMorePost(widget.userId.toString(), widget.loginId.toString(), ref);
        }
      }
      if(otherProfileController!.tagPostPage.toString()!="null" && otherProfileController!.tagPostTotalPage.toString()!="null"){
        if(int.parse(otherProfileController!.tagPostTotalPage.toString())>=int.parse(otherProfileController!.tagPostPage.toString())){
          otherProfileController!.getTagedMorePost(widget.userId.toString(), widget.loginId.toString(), ref);
        }
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        elevation: 0,
        leading: InkWell(
          onTap: (){
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios_new,
            color: ColorConstants.secondaryColorLight,
          ),
        ),
        title: Padding(
          padding: EdgeInsets.only(left: 0),
          child: ValueListenableBuilder(
            valueListenable: otherProfileController!.otherProfileData,
            builder: (context, value, child) {
            if(value!=null && value.response=="Success"){
              if(otherProfileController!.type=="user"){
                return Text(
                  value.userprofiledetails![0].username.toString(),
                  style: TextStyle(
                      color: ColorConstants.secondaryColorLight,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700),
                );
              }
              else if(otherProfileController!.type=="restaurant"){
                return Text(
                  value.restprofiledetails![0].username.toString(),
                  style: TextStyle(
                      color: ColorConstants.secondaryColorLight,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700),
                );
              }
            }
            return Container();
          },),
        ),
        actions: [],
      ),
      body: Container(
        child: NestedScrollView(
          controller: _scrollViewController,
            headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[
                SliverStickyHeader(
                    sticky: false,
                    header: Container(
                      decoration: BoxDecoration(
                        color: ColorConstants.primaryColorDark,
                      ),
                      child: RefreshIndicator(
                        color: ColorConstants.primaryColorDark,
                        onRefresh: () async {
                          print("refreshing");
                         await otherProfileController!.getProfile(ref, widget.userId, widget.loginId);
                         otherProfileController!.selfPostPage=await "1";
                         otherProfileController!.selfPostTotalPage=await "0";
                         otherProfileController!.tagPostPage=await "1";
                         otherProfileController!.tagPostTotalPage=await "0";
                         otherProfileController!.getPost(widget.userId, widget.loginId, ref);
                         otherProfileController!.getTagedPost(widget.userId, widget.loginId, ref);
                        },
                        child:ValueListenableBuilder(
                          valueListenable: otherProfileController!.otherProfileData,
                          builder: (context, value, child) {
                            String followText="";
                            if(otherProfileController!.profileLoading==true){
                              return Container(child: Center(child: MessageText(text: "Loading",),),);

                            }
                            else if(otherProfileController!.profileLoading==false){
                              if(value==null){
                                return Container(child: Center(child: MessageText(text: "Something went wrong",),),);

                              }
                              else if(value!=null){
                                if(value.response=="Success"){

                                  if(value.following==true){
                                    followText="Unfollow";
                                  }
                                  else if(value.following==false){
                                    followText="Follow";
                                  }
                                  if(otherProfileController!.type=="user"){
                                    return    ListView(
                                      shrinkWrap: true,
                                      physics: AlwaysScrollableScrollPhysics(),
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                bottomRight: Radius.circular(2.5.h),
                                                bottomLeft: Radius.circular(2.5.h),
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  offset: Offset(2, 2),
                                                  blurRadius: 12,
                                                  color: Color.fromRGBO(0, 0, 0, 0.13),
                                                )
                                              ],
                                              color: ColorConstants.primaryColorDark),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                  height: 13.5.h,
                                                  width: 13.5.h,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    // color: Colors.grey,
                                                  ),
                                                  child: CircleAvatar(
                                                    radius: 3.h,
                                                    backgroundColor: Colors.transparent,
                                                    child: ClipOval(
                                                      child: CachedNetworkImage(
                                                        imageUrl: ApiConstant.BASE_URL+value.userprofiledetails![0].profileurl.toString(),
                                                        width: 100,
                                                        height: 100,
                                                        fit: BoxFit.cover,
                                                        errorWidget: (context, url, error) {
                                                          return CircleAvatar(
                                                            radius: 5.h,
                                                            backgroundColor: Colors.grey,
                                                            child: Icon(
                                                              Icons.person,
                                                              size: 11.h,
                                                              color: Colors.black,
                                                            ),
                                                          );
                                                        },
                                                        placeholder: (context, url) {
                                                          return CircleAvatar(
                                                            radius: 6.2.h,
                                                            backgroundColor: Colors.grey,
                                                            child: Icon(
                                                              CupertinoIcons.profile_circled,
                                                              size: 12.h,
                                                              color: Colors.black,
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  )),
                                              SizedBox(
                                                height: 0.5.h,
                                              ),
                                              Column(
                                                children: [
                                                  // Text(
                                                  //   state.entity.selfprofiledetails![0]
                                                  //       .name
                                                  //       .toString(),
                                                  //   style: GoogleFonts.ptSansCaption(
                                                  //     textStyle: TextStyle(
                                                  //       fontSize: 17.sp,
                                                  //       fontWeight: FontWeight.w400,
                                                  //       color: ColorConstants
                                                  //           .secondaryColorLight,
                                                  //     )
                                                  //   ),
                                                  // ),
                                                  // SizedBox(height: 0.5.h,),
                                                  Text(
                                                    value.userprofiledetails![0].name.toString(),
                                                    style: GoogleFonts.ptSansCaption(
                                                        textStyle: TextStyle(
                                                          fontSize: 13.sp,
                                                          fontWeight: FontWeight.w400,
                                                          color: Colors.grey,
                                                        )),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 0.5.h,
                                              ),
                                              Padding(
                                                  padding:
                                                  EdgeInsets.only(left: 3.h, right: 3.h),
                                                  child: Text(
                                                    value.userprofiledetails![0].bio.toString(),
                                                    textAlign: TextAlign.center,
                                                    style: GoogleFonts.ptSansCaption(
                                                      textStyle: TextStyle(
                                                          color: ColorConstants
                                                              .secondaryColorLight,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 10.sp,
                                                          letterSpacing: 0.5,
                                                          height: .18.h),
                                                    ),
                                                  )),
                                              SizedBox(
                                                height: 2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Post",
                                                          style: GoogleFonts.ptSansCaption(
                                                              textStyle: TextStyle(
                                                                  color: ColorConstants
                                                                      .secondaryColorLight,
                                                                  fontWeight: FontWeight.w400,
                                                                  fontSize: 12.sp)),
                                                        ),
                                                        Text(
                                                          value.postcount![0].postcount!.toString(),
                                                          style: GoogleFonts.ptSansCaption(
                                                              textStyle: TextStyle(
                                                                  color: ColorConstants
                                                                      .secondaryColorLight,
                                                                  fontWeight: FontWeight.w400,
                                                                  fontSize: 12.sp)),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: InkWell(
                                                      onTap: () {
                                                        Get.to(FollowersAndFollowing(
                                                          id: value.userprofiledetails![0].id.toString(),
                                                          loginId: value.userprofiledetails![0].loginId.toString(),
                                                          username:value.userprofiledetails![0].username.toString() ,
                                                          isSelf: false,
                                                        ),preventDuplicates: false);
                                                      },
                                                      child: Column(
                                                        children: [
                                                          Text(
                                                            "Followers",
                                                            style: GoogleFonts.ptSansCaption(
                                                                textStyle: TextStyle(
                                                                    color: ColorConstants
                                                                        .secondaryColorLight,
                                                                    fontWeight: FontWeight.w400,
                                                                    fontSize: 12.sp)),
                                                          ),
                                                          Text(
                                                            value.userprofiledetails![0].followerscount.toString(),
                                                            style: TextStyle(
                                                                color: ColorConstants
                                                                    .secondaryColorLight,
                                                                fontWeight: FontWeight.bold,
                                                                fontSize: 12.sp),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: InkWell(
                                                      onTap: () {
                                                        Get.to(FollowersAndFollowing(
                                                          id: value.userprofiledetails![0].id.toString(),
                                                          loginId: value.userprofiledetails![0].loginId.toString(),
                                                          username:value.userprofiledetails![0].username.toString() ,
                                                          isSelf: false,
                                                        ),preventDuplicates: false);
                                                      },
                                                      child: Column(
                                                        children: [
                                                          Text(
                                                            "Following",
                                                            style: GoogleFonts.ptSansCaption(
                                                                textStyle: TextStyle(
                                                                    color: ColorConstants
                                                                        .secondaryColorLight,
                                                                    fontWeight: FontWeight.w400,
                                                                    fontSize: 12.sp)),
                                                          ),
                                                          Text(
                                                            value.userprofiledetails![0].followingcount.toString(),
                                                            style: GoogleFonts.ptSansCaption(
                                                                textStyle: TextStyle(
                                                                    color: ColorConstants
                                                                        .secondaryColorLight,
                                                                    fontWeight: FontWeight.w400,
                                                                    fontSize: 12.sp)),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              Container(
                                                margin: EdgeInsets.only(left: 2.h,right: 2.h,top: 2.h,bottom: 2.h),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 5,
                                                      child: ElevatedButton(
                                                          onPressed: () async{
                                                            if(otherProfileController!.otherProfileData.value.following==true){
                                                              otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: false);
                                                              bool val=await otherProfileController!.removeFollowing(ref, widget.userId, widget.loginId);
                                                              if(val==false){
                                                                otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: true);
                                                              }
                                                            }
                                                            else   if(otherProfileController!.otherProfileData.value.following==false){
                                                              otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: true);
                                                              bool val=await otherProfileController!.addFollowing(ref, widget.userId, widget.loginId);
                                                              if(val==true){
                                                                otherProfileController!.addNotification(ref,
                                                                    otherProfileController!.otherProfileData.value.userprofiledetails![0].id.toString(),
                                                                    otherProfileController!.otherProfileData.value.userprofiledetails![0].loginId.toString(),
                                                                    "", "", "");
                                                              }
                                                              if(val==false){
                                                                otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: false);
                                                              }
                                                            }

                                                          },
                                                          style: ElevatedButton.styleFrom(
                                                              backgroundColor:value.following!?ColorConstants.darkGery:ColorConstants.secondaryColorLight,
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                  BorderRadius.circular(2.h))),
                                                          child: Padding(
                                                            padding: EdgeInsets.only(left: 1.h, right: 1.h),
                                                            child: Text(followText.toString(),style: GoogleFonts.ptSansCaption(
                                                              color:value.following==true? ColorConstants.secondaryColorLight:ColorConstants.primaryColorDark
                                                            )),
                                                          )),),
                                                    Expanded(flex:1,child: Container()),
                                                    Expanded(
                                                      flex: 5,
                                                      child: ElevatedButton(
                                                          onPressed: () async{
                                                            if(isChat==false){
                                                              if( await FirebaseAuthRepository.userAddChatUser(ref,widget.loginId)){
                                                                chatUserModel=await FirebaseAuthRepository.getUser(widget.loginId);
                                                                Get.to(ChatScreen(entity: chatUserModel!,
                                                                  username:  otherProfileController!.otherProfileData.value.userprofiledetails![0].name.toString(),
                                                                  profile:  otherProfileController!.otherProfileData.value.userprofiledetails![0].profileurl.toString(),
                                                                ),preventDuplicates: false)!.then((value) => isChat=true);
                                                              }
                                                            }
                                                            else{
                                                              Get.to(ChatScreen(entity: chatUserModel!,
                                                                username:  otherProfileController!.otherProfileData.value.userprofiledetails![0].name.toString(),
                                                                profile:  otherProfileController!.otherProfileData.value.userprofiledetails![0].profileurl.toString(),
                                                              ),preventDuplicates: false)!.then((value) => isChat=true);
                                                            }


                                                          },
                                                          style: ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                              ColorConstants.darkGery,
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                  BorderRadius.circular(2.h))),
                                                          child: Padding(
                                                            padding: EdgeInsets.only(left: 1.h, right: 1.h),
                                                            child: Text("Message",style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight)),
                                                          )),),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: 2.h,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                  else if(otherProfileController!.type=="restaurant"){
                                  return  ListView(
                                      shrinkWrap: true,
                                      physics: AlwaysScrollableScrollPhysics(),
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(2.5.h),
                                              bottomLeft: Radius.circular(2.5.h),
                                            ),
                                            color: Color(0xFFF5F5F5),
                                          ),
                                          child: Column(
                                            children: [
                                              Container(
                                                // padding: EdgeInsets.only(left: 3.h),
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.only(
                                                      bottomRight: Radius.circular(2.5.h),
                                                      bottomLeft: Radius.circular(2.5.h),
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        offset: Offset(2, 2),
                                                        blurRadius: 12,
                                                        color: Color.fromRGBO(0, 0, 0, 0.13),
                                                      )
                                                    ],
                                                    color: ColorConstants.primaryColorDark),
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          flex:1,
                                                          child: Container(
                                                              height: 10.h,
                                                              width: 10.5.h,
                                                              margin: EdgeInsets.only(left: 1.h),
                                                              // decoration: BoxDecoration(
                                                              //   shape: BoxShape.circle,
                                                              //   // color: Colors.grey,
                                                              // ),
                                                              child: CircleAvatar(
                                                                radius: 5.h,
                                                                backgroundColor:
                                                                Colors.transparent,
                                                                child: ClipOval(
                                                                  child: CachedNetworkImage(
                                                                    // imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/46/Paragonrestlogo.jpg",
                                                                    imageUrl: ApiConstant
                                                                        .BASE_URL +
                                                                        value
                                                                            .restprofiledetails![0].profileurl.toString(),
                                                                    width: 100,
                                                                    height: 100,
                                                                    fit: BoxFit.cover,
                                                                    errorWidget:
                                                                        (context, url, error) {
                                                                      return CircleAvatar(
                                                                        radius: 5.h,
                                                                        backgroundColor:
                                                                        Colors.grey,
                                                                        child: Icon(
                                                                          Icons.person,
                                                                          size: 11.h,
                                                                          color: Colors.black,
                                                                        ),
                                                                      );
                                                                    },
                                                                    placeholder: (context, url) {
                                                                      return CircleAvatar(
                                                                        radius: 5.h,
                                                                        backgroundColor:
                                                                        Colors.grey,
                                                                        child: Icon(
                                                                          CupertinoIcons
                                                                              .profile_circled,
                                                                          size: 12.h,
                                                                          color: Colors.black,
                                                                        ),
                                                                      );
                                                                    },
                                                                  ),
                                                                ),
                                                              )),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Column(
                                                            children: [
                                                              Text(
                                                                "Post",
                                                                style: GoogleFonts.ptSansCaption(
                                                                    textStyle: TextStyle(
                                                                        color: ColorConstants
                                                                            .secondaryColorLight,
                                                                        fontWeight: FontWeight.w400,
                                                                        fontSize: 12.sp)),
                                                              ),
                                                              Text(
                                                                value.postcount![0].postcount.toString(),
                                                                style: GoogleFonts.ptSansCaption(
                                                                    textStyle: TextStyle(
                                                                        color: ColorConstants
                                                                            .secondaryColorLight,
                                                                        fontWeight: FontWeight.w400,
                                                                        fontSize: 12.sp)),
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: InkWell(
                                                            onTap: (){
                                                              Get.to(FollowersAndFollowing(
                                                                id: value.restprofiledetails![0].rid.toString(),
                                                                loginId: value.restprofiledetails![0].rloginId.toString(),
                                                                username:value.restprofiledetails![0].username.toString() ,
                                                                isSelf: false,
                                                              ),preventDuplicates: false);
                                                            },
                                                            child: Column(
                                                              children: [
                                                                Text(
                                                                  "Following",
                                                                  style: GoogleFonts.ptSansCaption(
                                                                      textStyle: TextStyle(
                                                                          color: ColorConstants
                                                                              .secondaryColorLight,
                                                                          fontWeight: FontWeight.w400,
                                                                          fontSize: 12.sp)),
                                                                ),
                                                                Text(
                                                                  value.restprofiledetails![0].followingcount.toString(),
                                                                  style: GoogleFonts.ptSansCaption(
                                                                      textStyle: TextStyle(
                                                                          color: ColorConstants
                                                                              .secondaryColorLight,
                                                                          fontWeight: FontWeight.w400,
                                                                          fontSize: 12.sp)),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: InkWell(
                                                            onTap: (){
                                                              Get.to(FollowersAndFollowing(
                                                                id: value.restprofiledetails![0].rid.toString(),
                                                                loginId: value.restprofiledetails![0].rloginId.toString(),
                                                                username:value.restprofiledetails![0].username.toString() ,
                                                                isSelf: false,
                                                              ),preventDuplicates: false);
                                                            },
                                                            child: Column(
                                                              children: [
                                                                Text(
                                                                  "Follower",
                                                                  style: GoogleFonts.ptSansCaption(
                                                                      textStyle: TextStyle(
                                                                          color: ColorConstants
                                                                              .secondaryColorLight,
                                                                          fontWeight: FontWeight.w400,
                                                                          fontSize: 12.sp)),
                                                                ),
                                                                Text(
                                                                  value.restprofiledetails![0].followerscount.toString(),
                                                                  style: GoogleFonts.ptSansCaption(
                                                                      textStyle: TextStyle(
                                                                          color: ColorConstants
                                                                              .secondaryColorLight,
                                                                          fontWeight: FontWeight.w400,
                                                                          fontSize: 12.sp)),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        )


                                                      ],
                                                    ),
                                                    Column(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: EdgeInsets.only(left: 1.h),
                                                          child: Text(value.restprofiledetails![0].profilename.toString(),
                                                            style: GoogleFonts.ptSansCaption(
                                                              textStyle: TextStyle(
                                                                  color: ColorConstants
                                                                      .secondaryColorLight,
                                                                  fontSize: 15.sp,
                                                                  letterSpacing: 0.4,
                                                                  height: .18.h),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 1.h,
                                                        ),
                                                        Padding(
                                                          padding: EdgeInsets.only(
                                                              left: 1.h, right: 1.h),
                                                          child: Text(value.restprofiledetails![0].bio.toString(),
                                                            style: GoogleFonts.ptSansCaption(
                                                              textStyle: TextStyle(
                                                                  color: ColorConstants
                                                                      .secondaryColorLight,
                                                                  fontSize: 10.sp,
                                                                  letterSpacing: 0.4,
                                                                  height: .18.h),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 1.h,
                                                        ),
                                                        Padding(
                                                          padding: EdgeInsets.only(left: 1.h),
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                Icons.link,
                                                                color: ColorConstants
                                                                    .secondaryColorLight,
                                                                size: 10.sp,
                                                              ),
                                                              SizedBox(
                                                                width: .2.h,
                                                              ),
                                                              Padding(
                                                                padding:
                                                                EdgeInsets.only(left: 1.h),
                                                                child: Text(value.restprofiledetails![0].website.toString(),
                                                                  style:
                                                                  GoogleFonts.ptSansCaption(
                                                                    textStyle: TextStyle(
                                                                        color: ColorConstants
                                                                            .secondaryColorLight,
                                                                        fontSize: 9.sp,
                                                                        letterSpacing: 0.4,
                                                                        height: .18.h),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 1.h,
                                                        ),
                                                        Row(
                                                          children: [
                                                            Expanded(
                                                              flex: 1,
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    left: 1.h, right: 0.5.h),
                                                                child: ElevatedButton(
                                                                  onPressed: () async{
                                                                    if(otherProfileController!.otherProfileData.value.following==true){
                                                                      otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: false);
                                                                      bool val=await otherProfileController!.removeFollowing(ref, widget.userId, widget.loginId);
                                                                      if(val==false){
                                                                        otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: true);
                                                                      }
                                                                    }
                                                                    else   if(otherProfileController!.otherProfileData.value.following==false){
                                                                      otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: true);
                                                                      bool val=await otherProfileController!.addFollowing(ref, widget.userId, widget.loginId);
                                                                      if(val=true){
                                                                        otherProfileController!.addNotification(ref,
                                                                            otherProfileController!.otherProfileData.value.restprofiledetails![0].rid.toString(),
                                                                            otherProfileController!.otherProfileData.value.restprofiledetails![0].rloginId.toString(),
                                                                            "", "", "");
                                                                      }
                                                                      if(val==false){
                                                                        otherProfileController!.otherProfileData.value=otherProfileController!.otherProfileData.value.copyWith(following: false);
                                                                      }
                                                                    }
                                                                  },
                                                                  style: ElevatedButton.styleFrom(
                                                                      backgroundColor:value.following==true?ColorConstants.darkGery:ColorConstants.secondaryColorLight,
                                                                      foregroundColor:
                                                                      ColorConstants
                                                                          .secondaryColorLight,
                                                                      shape:
                                                                      RoundedRectangleBorder(
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                            3.h),
                                                                      )),
                                                                  child: Text(
                                                                    followText.toString(),
                                                                    style: GoogleFonts.ptSansCaption(
                                                                        textStyle: TextStyle(
                                                                            fontSize: 11.sp,
                                                                            color: value.following==true?ColorConstants
                                                                                .secondaryColorLight:ColorConstants.primaryColorDark)),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              flex: 1,
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    left: 0.5.h, right: 0.5.h),
                                                                child: ElevatedButton(
                                                                  onPressed: () {
                                                                    Get.to(RestaurentMenu(
                                                                      name: value.restprofiledetails![0].profilename.toString(),
                                                                      rid: value.restprofiledetails![0].rid.toString(),
                                                                      rlogId: value.restprofiledetails![0].rloginId.toString(),
                                                                    ));
                                                                  },
                                                                  style: ElevatedButton.styleFrom(
                                                                      backgroundColor:
                                                                      ColorConstants.darkGery,
                                                                      foregroundColor:
                                                                      ColorConstants
                                                                          .secondaryColorLight,
                                                                      shape:
                                                                      RoundedRectangleBorder(
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                            3.h),
                                                                      )),
                                                                  child: Text(
                                                                    "Menu",
                                                                    style: GoogleFonts.ptSansCaption(
                                                                        textStyle: TextStyle(
                                                                            fontSize: 11.sp,
                                                                            color: ColorConstants
                                                                                .secondaryColorLight)),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              flex: 1,
                                                              child: Padding(
                                                                padding: EdgeInsets.only(
                                                                    left: 0.5.h, right: 1.h),
                                                                child: ElevatedButton(
                                                                  onPressed: ()async {
                                                                    if(isChat==false){
                                                                      if( await FirebaseAuthRepository.userAddChatUser(ref,widget.loginId)){
                                                                    chatUserModel=await FirebaseAuthRepository.getUser(widget.loginId);
                                                                    Get.to(ChatScreen(entity: chatUserModel!,
                                                                      username:  otherProfileController!.otherProfileData.value.restprofiledetails![0].profilename.toString(),
                                                                      profile:  otherProfileController!.otherProfileData.value.restprofiledetails![0].profileurl.toString(),
                                                                    ),preventDuplicates: false)!.then((value) => isChat=true);
                                                                    }
                                                                  }
                                                                    else{
                                                                      Get.to(ChatScreen(entity: chatUserModel!,
                                                                        username:  otherProfileController!.otherProfileData.value.restprofiledetails![0].profilename.toString(),
                                                                        profile:  otherProfileController!.otherProfileData.value.restprofiledetails![0].profileurl.toString(),
                                                                      ),preventDuplicates: false)!.then((value) => isChat=true);
                                                                    }
                                                                  },
                                                                  style: ElevatedButton.styleFrom(
                                                                      backgroundColor:
                                                                      ColorConstants.darkGery,
                                                                      foregroundColor:
                                                                      ColorConstants
                                                                          .secondaryColorLight,
                                                                      shape:
                                                                      RoundedRectangleBorder(
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                            3.h),
                                                                      )),
                                                                  child: Text(
                                                                    "Message",
                                                                    style: GoogleFonts.ptSansCaption(
                                                                        textStyle: TextStyle(
                                                                            fontSize: 11.sp,
                                                                            color: ColorConstants
                                                                                .secondaryColorLight)),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        )

                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),

                                              // PostGridView(),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                      ],
                                    );

                                  }
                                }
                                else if(value.response=="Warning" || value.response=="Error"){
                                  return Container(child: Center(child: MessageText(text: value.message.toString(),),),);
                                }

                              }
                            }
                            return Container(child: Center(child: MessageText(text: "Loading",),),);

                          },)
                      ),
                    ))
              ];
            },
            body: ValueListenableBuilder(valueListenable: otherProfileController!.typeNotifier,
            builder: (context, value, child) {
              if(value=="user"){
                return ValueListenableBuilder(valueListenable: otherProfileController!.selfPostData,
                  builder: (context, value, child) {
                    if(otherProfileController!.selfPostLoading==true){
                      return Container(child: Center(child: MessageText(text: "Loading",),),);

                    }
                    else if(otherProfileController!.selfPostLoading==false){
                      if(value==null){
                        return Container(child: Center(child: MessageText(text: "Something went wrong",),),);

                      }
                      else if(value!=null){
                        if(value.response=="Success"){
                          return Padding(
                            padding: EdgeInsets.only(top: 1.h, left: 1.h, right: 1.h),
                            child: GridView.builder(
                              itemCount: value.postlist!.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  childAspectRatio: 1,
                                  crossAxisSpacing: 4.0,
                                  mainAxisSpacing: 4.0),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    Get.to(ShortVideo(
                                      postlist: value.postlist!,
                                      index: index,),preventDuplicates: false);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(1.h),
                                    child: CachedNetworkImage(
                                      imageUrl: ApiConstant.BASE_URL+value.postlist![index].thumbnailurl.toString(),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );
                                return Container(
                                  height: 4.h,
                                  color: Colors.green,
                                );
                              },
                            ),
                          );

                        }
                        else if(value.response=="Warning" || value.response=="Error"){
                          return Container(child: Center(child: MessageText(text: value.message.toString(),),),);
                        }

                      }
                    }
                    return Container(child: Center(child: MessageText(text: "Loading",),),);
                  },);

              }
              else if(value=="restaurant"){
                return DefaultTabController(
                  length: 2,
                  child: Column(
                    children: [
                      Container(color: ColorConstants.primaryColorDark,
                        child: TabBar(
                          indicatorColor:
                          ColorConstants.secondaryColorLight,
                          dividerColor: Colors.black,
                          // indicatorWeight: 1,
                          // indicatorPadding:
                          // EdgeInsets.only(left: 2.h, right: 2.h),
                          labelStyle: GoogleFonts.ptSansCaption(
                              color:
                              ColorConstants.secondaryColorLight),
                          tabs: [
                            Tab(
                              text: "Post",
                            ),
                            Tab(
                              text: "Tag",
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            ValueListenableBuilder(valueListenable: otherProfileController!.selfPostData,
                              builder: (context, value, child) {
                                if(otherProfileController!.selfPostLoading==true){
                                  return Container(child: Center(child: MessageText(text: "Loading",),),);

                                }
                                else if(otherProfileController!.selfPostLoading==false){
                                  if(value==null){
                                    return Container(child: Center(child: MessageText(text: "Something went wrong",),),);

                                  }
                                  else if(value!=null){
                                    if(value.response=="Success"){
                                      return Padding(
                                        padding: EdgeInsets.only(top: 1.h, left: 1.h, right: 1.h),
                                        child: GridView.builder(
                                          itemCount: value.postlist!.length,
                                          shrinkWrap: true,
                                          physics: NeverScrollableScrollPhysics(),
                                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 3,
                                              childAspectRatio: 1,
                                              crossAxisSpacing: 4.0,
                                              mainAxisSpacing: 4.0),
                                          itemBuilder: (context, index) {
                                            return InkWell(
                                              onTap: () {
                                                Get.to(ShortVideo(
                                                  postlist: value.postlist!,
                                                  index: index,),preventDuplicates: false);
                                              },
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(1.h),
                                                child: CachedNetworkImage(
                                                  imageUrl: ApiConstant.BASE_URL+value.postlist![index].thumbnailurl.toString(),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            );
                                            return Container(
                                              height: 4.h,
                                              color: Colors.green,
                                            );
                                          },
                                        ),
                                      );

                                    }
                                    else if(value.response=="Warning" || value.response=="Error"){
                                      return Container(child: Center(child: MessageText(text: value.message.toString(),),),);
                                    }

                                  }
                                }
                                return Container(child: Center(child: MessageText(text: "Loading",),),);
                              },),
                            ValueListenableBuilder(valueListenable: otherProfileController!.tagedPostData,
                              builder: (context, value, child) {
                                if(otherProfileController!.tagPostLoading==true){
                                  return Container(child: Center(child: MessageText(text: "Loading",),),);

                                }
                                else if(otherProfileController!.tagPostLoading==false){
                                  if(value==null){
                                    return Container(child: Center(child: MessageText(text: "Something went wrong",),),);

                                  }
                                  else if(value!=null){
                                    if(value.response=="Success"){
                                      return Padding(
                                        padding: EdgeInsets.only(top: 1.h, left: 1.h, right: 1.h),
                                        child: GridView.builder(
                                          itemCount: value.postlist!.length,
                                          shrinkWrap: true,
                                          physics: NeverScrollableScrollPhysics(),
                                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 3,
                                              childAspectRatio: 1,
                                              crossAxisSpacing: 4.0,
                                              mainAxisSpacing: 4.0),
                                          itemBuilder: (context, index) {
                                            return InkWell(
                                              onTap: () {
                                                Get.to(ShortVideo(
                                                  postlist: value.postlist!,
                                                  index: index,),preventDuplicates: false);
                                              },
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(1.h),
                                                child: CachedNetworkImage(
                                                  imageUrl: ApiConstant.BASE_URL+value.postlist![index].thumbnailurl.toString(),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            );
                                            return Container(
                                              height: 4.h,
                                              color: Colors.green,
                                            );
                                          },
                                        ),
                                      );

                                    }
                                    else if(value.response=="Warning" || value.response=="Error"){
                                      return Container(child: Center(child: MessageText(text: value.message.toString(),),),);
                                    }

                                  }
                                }
                                return Container(child: Center(child: MessageText(text: "Loading",),),);
                              },)
                          ],
                        ),
                      ),

                    ],
                  ),
                );
              }
              return Container(child: Center(child: MessageText(text: "Loading",),),);


            },)
        ),
      ),
    );
  }

}
