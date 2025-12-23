import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/AddPost/state/GetRestaurantState.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/state/GetRestaurantProfileState.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../Data/Local/SharedPreferenceUser.dart';
import '../../../app constant/ApiConstant.dart';
import '../../AppHome/ui/AppHome.dart';
import '../../Auth/ui/LoginOrSignup.dart';
import '../../Cart/state/GetCartState.dart';
import '../../OnBoard/controller/SplashScreenController.dart';
import '../../RestaurentMenu/ui/RestaurentMenu.dart';
import '../../ShortVideoCommon/ui/shortVideo.dart';
import '../../ShortVideoProfile/ui/TipsuShortProfile.dart';
import '../../widgets/MessageText.dart';
import '../../widgets/shimmer/ListTileShimmer.dart';
import '../state/get_post_restaurant_state.dart';
import '../state/get_saved_post_restaurant.dart';
import '../state/get_taged_post_restaurant_state.dart';
import 'ChangeProfileImage.dart';
import 'EditProfile.dart';
import 'EditRestaurantProfile.dart';
import 'followers_and_following.dart';

class RestaurantProfile extends StatefulHookConsumerWidget {

  RestaurantProfile({ Key? key}) : super(key: key);

  @override
  ConsumerState<RestaurantProfile> createState() => _RestaurantProfileState();
}

class _RestaurantProfileState extends ConsumerState<RestaurantProfile> with TickerProviderStateMixin {




  final ImagePicker _picker = ImagePicker();
  File? media;
  ScrollController? _scrollViewController;
  late TabController tabBarController;

  profileBottomSheet(){
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        backgroundColor:
        Colors.transparent,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(
                        context)
                        .viewInsets
                        .bottom),
                child: Container(
                  height: 20.h,
                  decoration:
                  BoxDecoration(
                    color: ColorConstants
                        .primaryColorDark,
                    borderRadius:
                    new BorderRadius
                        .only(
                      topLeft: const Radius
                          .circular(25.0),
                      topRight: const Radius
                          .circular(25.0),
                    ),
                  ),
                  child: ListView(
                    children: [
                      InkWell(
                        onTap: () {
                          imagePickFromGallery(
                              context);
                        },
                        child: Padding(
                          padding: EdgeInsets
                              .only(
                              left:
                              2.h,
                              right: 2
                                  .h),
                          child: ListTile(
                            title: Text(
                              'Change Profile Picture',
                              style: TextStyle(
                                  fontWeight:
                                  FontWeight
                                      .w700,
                                  color: ColorConstants
                                      .secondaryColorLight,
                                  fontSize:
                                  13.sp),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: EdgeInsets
                              .only(
                              left:
                              2.h,
                              right: 2
                                  .h),
                          child: ListTile(
                            title: Text(
                              'Remove Profile Picture',
                              style: TextStyle(
                                  fontWeight:
                                  FontWeight
                                      .w700,
                                  color: ColorConstants
                                      .secondaryColorLight,
                                  fontSize:
                                  13.sp),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        });
  }

  void imagePickFromGallery(BuildContext context) async {
    Get.back();
    final XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
    if (photo == null) return;
    media = File(photo.path);
    Get.to(ChangeProfileImage(
      file: media!,
    ));
  }

  @override
  void initState() {
    // TODO: implement initState
    _scrollViewController = new ScrollController();
    _scrollViewController!.addListener(pagination);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if(ref.read(cartVisibleProvider.notifier).state==true){
        ref.read(fabVisibilityProvider.notifier).state=true;
        if(ref.read(containerVisibleProvider)){
          ref.read(containerVisibleProvider.notifier).state=true;
        }
        else{
          ref.read(containerVisibleProvider.notifier).state=false;
        }
      }
    });

    super.initState();
  }

  void pagination() {
    if ((_scrollViewController!.position.pixels ==
        _scrollViewController!.position.maxScrollExtent) ) {
     if(ref.read(getPostRestaurantProfileProvider.notifier).totalPage.toString()!="null" &&
         ref.read(getPostRestaurantProfileProvider.notifier).page.toString()!="null"){
       if(int.parse(ref.read(getPostRestaurantProfileProvider.notifier).totalPage.toString())>=
           int.parse(ref.read(getPostRestaurantProfileProvider.notifier).page.toString())){
         ref.read(getPostRestaurantProfileProvider.notifier).getMoreUserPost();
       }
     }
     if(ref.read(getSavedPostRestaurantProfileProvider.notifier).totalPage.toString()!="null" &&
         ref.read(getSavedPostRestaurantProfileProvider.notifier).page.toString()!="null"){
       if(int.parse(ref.read(getSavedPostRestaurantProfileProvider.notifier).totalPage.toString())>=
           int.parse(ref.read(getSavedPostRestaurantProfileProvider.notifier).page.toString())){
         ref.read(getSavedPostRestaurantProfileProvider.notifier).getMoreUserPost();
       }
     }
     if(ref.read(getTagedPostRestaurantProfileProvider.notifier).totalPage.toString()!="null" &&
         ref.read(getTagedPostRestaurantProfileProvider.notifier).page.toString()!="null"){
       if(int.parse(ref.read(getTagedPostRestaurantProfileProvider.notifier).totalPage.toString())>=
           int.parse(ref.read(getTagedPostRestaurantProfileProvider.notifier).page.toString())){
         ref.read(getTagedPostRestaurantProfileProvider.notifier).getMoreUserPost();
       }
     }
    }
  }


  @override
  Widget build(BuildContext context,) {
    return Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        appBar: AppBar(
          backgroundColor: ColorConstants.primaryColorDark,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Consumer(
            builder: (context, ref, child) {
              GetRestaurantProfileState state=ref.watch(getRestaurantProfileProvider);
              if(state is GetRestaurantProfileResults){
                return Text(
                  state.entity.selfprofiledetails![0].username.toString(),
                  style: GoogleFonts.ptSansCaption(
                    textStyle: TextStyle(
                        color: ColorConstants.secondaryColorLight,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400)
                  ),
                );
              }
              return Text(
                "User name",
                style: TextStyle(
                    color: ColorConstants.secondaryColorLight,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500),
              );
            },
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: InkWell(
                onTap: () async {
                  showModalBottomSheet(
                      isScrollControlled: true,
                      context: context,
                      backgroundColor: Colors.transparent,
                      builder: (BuildContext context) {
                        return StatefulBuilder(
                          builder: (context, setState) {
                            return Padding(
                              padding: EdgeInsets.only(
                                  bottom:
                                      MediaQuery.of(context).viewInsets.bottom),
                              child: Container(
                                height: 40.h,
                                decoration: BoxDecoration(
                                  color: ColorConstants.primaryColorDark,
                                  borderRadius: new BorderRadius.only(
                                    topLeft: const Radius.circular(25.0),
                                    topRight: const Radius.circular(25.0),
                                  ),
                                ),
                                child: ListView(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.of(context).pop();
                                        Get.to(EditRestaurantProfile());
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            left: 2.h, right: 2.h),
                                        child: ListTile(
                                          title: Text(
                                            'Edit Profile',
                                            style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                color: ColorConstants
                                                    .secondaryColorLight,
                                                fontSize: 13.sp),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // InkWell(
                                    //   onTap: () {
                                    //     Get.to(OrderHistory());
                                    //   },
                                    //   child: Padding(
                                    //     padding: EdgeInsets.only(
                                    //         left: 2.h, right: 2.h),
                                    //     child: ListTile(
                                    //       title: Text(
                                    //         'My Orders',
                                    //         style: TextStyle(
                                    //             fontWeight: FontWeight.w700,
                                    //             color: ColorConstants.secondaryColorLight,
                                    //             fontSize: 13.sp),
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ),
                                    InkWell(
                                      onTap: () async {
                                        SharedPreferenceUser userPref =
                                            SharedPreferenceUser();
                                        ref.invalidate(userDataProvider);
                                        // ref.invalidate(bearerProvider);
                                        ref
                                            .read(bearerProvider.notifier)
                                            .state = '';
                                        // ref.refresh(getcartProvider);
                                        // ref.refresh(getUserProfileProvider);

                                        // await GoogleSignInApi.logout();

                                        await userPref.remove();
                                        Get.offAll(LoginOrSignUp());
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            left: 2.h, right: 2.h),
                                        child: ListTile(
                                          title: Text(
                                            'Logout',
                                            style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                color: ColorConstants
                                                    .secondaryColorLight,
                                                fontSize: 13.sp),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      });
                },
                child: Icon(
                  Icons.more_vert,
                  color: ColorConstants.secondaryColorLight,
                ),
              ),
            )
          ],
        ),
        body:
        DefaultTabController(
          length: 3,
          child: NestedScrollView(
            controller: _scrollViewController,
            headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[
                SliverStickyHeader(
                    sticky: false,
                    header:       Consumer(
                      builder: (context, ref, child) {
                        GetRestaurantProfileState state = ref.watch(getRestaurantProfileProvider);
                        if (state is GetRestaurantProfileResults) {
                          if (state.entity.response == "Success") {
                            return DefaultTabController(
                              length: 3,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: ColorConstants.primaryColorDark,
                                ),
                                child: RefreshIndicator(
                                  color: ColorConstants.primaryColorDark,
                                  onRefresh: ()async{
                                    ref.read(getRestaurantProfileProvider.notifier).getUserProfile();
                                    ref.read(getPostRestaurantProfileProvider.notifier).page=await "1";
                                    ref.read(getPostRestaurantProfileProvider.notifier).totalPage=await "0";
                                    ref.read(getSavedPostRestaurantProfileProvider.notifier).page=await "1";
                                    ref.read(getSavedPostRestaurantProfileProvider.notifier).totalPage=await "0";
                                    ref.read(getTagedPostRestaurantProfileProvider.notifier).page=await "1";
                                    ref.read(getTagedPostRestaurantProfileProvider.notifier).totalPage=await "0";
                                    ref.read(getPostRestaurantProfileProvider.notifier).getUserPost();
                                    ref.read(getSavedPostRestaurantProfileProvider.notifier).getUserPost();
                                    ref.read(getTagedPostRestaurantProfileProvider.notifier).getUserPost();
                                  },
                                  child: ListView(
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
                                                        child: InkWell(
                                                          onTap: () {
                                                           profileBottomSheet();
                                                          },
                                                          child: Stack(
                                                            children: [
                                                              Container(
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
                                                                            state
                                                                                .entity
                                                                                .selfprofiledetails![
                                                                            0]
                                                                                .profileurl
                                                                                .toString(),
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
                                                              Positioned(
                                                                right: 0.5.h,
                                                                bottom: 0.5.h,
                                                                child: InkWell(
                                                                  onTap: (){
                                                                    profileBottomSheet();
                                                                  },
                                                                  child: Container(
                                                                    child: CircleAvatar(
                                                                        backgroundColor: ColorConstants.darkGery,
                                                                        radius: 1.3.h,
                                                                        child: Icon(Icons.edit,color: ColorConstants.secondaryColorLight,size: 2.h,)),
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                        ),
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
                                                              state.entity.postcount![0].postcount.toString(),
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
                                                              id: ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString(),
                                                              loginId: ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString(),
                                                              username:ref.read(userDataProvider.notifier).state.logindetails!.username.toString() ,
                                                              isSelf: true,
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
                                                                state.entity.selfprofiledetails![0].followingcount.toString(),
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
                                                              id: ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString(),
                                                              loginId: ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString(),
                                                              username:ref.read(userDataProvider.notifier).state.logindetails!.username.toString() ,
                                                              isSelf: true,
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
                                                                state.entity.selfprofiledetails![0].followerscount.toString(),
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
                                                        child: Text(
                                                          state.entity.selfprofiledetails![0]
                                                              .profilename
                                                              .toString(),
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
                                                        child: Text(
                                                          state
                                                              .entity.selfprofiledetails![0].bio
                                                              .toString(),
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
                                                              child: Text(
                                                                state
                                                                    .entity
                                                                    .selfprofiledetails![0]
                                                                    .website
                                                                    .toString(),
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
                                                                  left: 1.h, right: 1.h),
                                                              child: ElevatedButton(
                                                                onPressed: () {
                                                                  Get.to(RestaurentMenu(
                                                                    name: ref.read(userDataProvider.notifier).state.logindetails!.username.toString(),
                                                                    rid: ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString(),
                                                                    rlogId: ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString(),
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
                                                                  left: 1.h, right: 1.h),
                                                              child: ElevatedButton(
                                                                onPressed: () {},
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
                                                                  "Dashboard",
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
                                  )
                                ),
                              ),
                            );
                          }
                        } else if (state is GetRestaurantProfileInitial ||
                            state is GetRestaurantProfileLoading ) {
                          return Container(
                              child: Center(child: MessageText(text: 'Loading',),)
                          );
                        }
                        return  Container(
                            child: Center(child: MessageText(text: 'Loading',),)
                        );
                      },
                    )
                )
              ];
            },
            body: Column(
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
                      ),
                      Tab(
                        text: "Saved",
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      Consumer(builder: (context, ref, child) {
                        GetPostRestaurantProfileState state=ref.watch(getPostRestaurantProfileProvider);
                        if(state is GetPostRestaurantProfileResult){
                          if(state.entity.response=="Success"){
                            return    Padding(
                              padding: EdgeInsets.only(top: 1.h, left: 1.h,right: 1.h),
                              child: GridView.builder(
                                itemCount: state.entity.postlist!.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio:1,
                                    crossAxisSpacing: 4.0,
                                    mainAxisSpacing: 4.0),
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: (){
                                      Get.to(ShortVideo(
                                        postlist: state.entity.postlist!,
                                        index: index,),preventDuplicates: false);
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(1.h),
                                      child: CachedNetworkImage(
                                        imageUrl:ApiConstant.BASE_URL+state.entity.postlist![index].thumbnailurl.toString(),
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
                          else if(state.entity.response=="Warning" && state.entity.message=="no data found"){
                            return Container(child: Center(child: MessageText(text: "No Post",),),);
                          }
                          else if(state.entity.response=="Warning" || state.entity.response=="Error"){
                            return Container(child: Center(child: MessageText(text: state.entity.message.toString(),),),);
                          };
                        }
                        else if(state is GetPostRestaurantProfileInitial || state is GetPostRestaurantProfileLoading){
                          return Container(child: Center(child: MessageText(text: "Loading",),),);

                        }
                        else if(state is GetPostRestaurantProfileError){
                          return Container(child: Center(child: MessageText(text: "Something went wrong",),),);
                        }
                        return Container(child: Center(child: MessageText(text: "Loading",),),);

                      },),
                      Consumer(builder: (context, ref, child) {
                        GetTagedPostRestaurantProfileState state=ref.watch(getTagedPostRestaurantProfileProvider);
                        if(state is GetTagedPostRestaurantProfileResult){
                          if(state.entity.response=="Success"){
                            return    Padding(
                              padding: EdgeInsets.only(top: 1.h, left: 1.h,right: 1.h),
                              child: GridView.builder(
                                itemCount: state.entity.postlist!.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio:1,
                                    crossAxisSpacing: 4.0,
                                    mainAxisSpacing: 4.0),
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: (){
                                      Get.to(ShortVideo(
                                        postlist: state.entity.postlist!,
                                        index: index,),preventDuplicates: false);
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(1.h),
                                      child: CachedNetworkImage(
                                        imageUrl:ApiConstant.BASE_URL+state.entity.postlist![index].thumbnailurl.toString(),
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
                          else if(state.entity.response=="Warning" && state.entity.message=="no data found"){
                            return Container(child: Center(child: MessageText(text: "No Post",),),);
                          }
                          else if(state.entity.response=="Warning" || state.entity.response=="Error"){
                            return Container(child: Center(child: MessageText(text: state.entity.message.toString(),),),);
                          };
                        }
                        else if(state is GetTagedPostRestaurantProfileInitial || state is GetTagedPostRestaurantProfileLoading){
                          return Container(child: Center(child: MessageText(text: "Loading",),),);

                        }
                        else if(state is GetTagedPostRestaurantProfileError){
                          return Container(child: Center(child: MessageText(text: "Something went wrong",),),);
                        }
                        return Container(child: Center(child: MessageText(text: "Loading",),),);

                      },),
                      Consumer(builder: (context, ref, child) {
                        GetSavedPostRestaurantProfileState state=ref.watch(getSavedPostRestaurantProfileProvider);
                        if(state is GetSavedPostRestaurantProfileResult){
                          if(state.entity.response=="Success"){
                            return    Padding(
                              padding: EdgeInsets.only(top: 1.h, left: 1.h,right: 1.h),
                              child: GridView.builder(
                                itemCount: state.entity.postlist!.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio:1,
                                    crossAxisSpacing: 4.0,
                                    mainAxisSpacing: 4.0),
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: (){
                                      Get.to(ShortVideo(
                                        postlist: state.entity.postlist!,
                                        index: index,),preventDuplicates: false);
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(1.h),
                                      child: CachedNetworkImage(
                                        imageUrl:ApiConstant.BASE_URL+state.entity.postlist![index].thumbnailurl.toString(),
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
                          else if(state.entity.response=="Warning" && state.entity.message=="no data found"){
                            return Container(child: Center(child: MessageText(text: "No Post",),),);
                          }
                          else if(state.entity.response=="Warning" || state.entity.response=="Error"){
                            return Container(child: Center(child: MessageText(text: state.entity.message.toString(),),),);
                          };
                        }
                        else if(state is GetSavedPostRestaurantProfileInitial || state is GetSavedPostRestaurantProfileLoading){
                          return Container(child: Center(child: MessageText(text: "Loading",),),);

                        }
                        else if(state is GetSavedPostRestaurantProfileError){
                          return Container(child: Center(child: MessageText(text: "Something went wrong",),),);
                        }
                        return Container(child: Center(child: MessageText(text: "Loading",),),);

                      },),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
