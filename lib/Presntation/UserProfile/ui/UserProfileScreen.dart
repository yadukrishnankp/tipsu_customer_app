import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Data/Local/SharedPreferenceUser.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/LoginOrSignup.dart';
import 'package:tipsu_user_app/Presntation/Cart/ui/OrderHistory.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/state/GetUserProfileState.dart';
import 'package:tipsu_user_app/Presntation/wallet/ui/wallet_screen.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Config/GoogleSignInApi.dart';
import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/get_post_home_entity.dart';
import '../../../app constant/ColorConstants.dart';
import '../../AppHome/ui/AppHome.dart';
import '../../Auth/ui/LoginScreen.dart';
import '../../Cart/state/GetCartState.dart';
import '../../Home/state/HomeFeedPostState.dart';
import '../../ShortVideoCommon/ui/shortVideo.dart';
import '../../ShortVideoProfile/ui/TipsuShortProfile.dart';
import '../../ShortVideoUserProfile/ui/TipsuShortUserProfile.dart';
import '../../widgets/MessageText.dart';
import '../../widgets/shimmer/ListTileShimmer.dart';
import '../state/get_post_user_state.dart';
import '../state/get_saved_post_state.dart';
import 'ChangeProfileImage.dart';
import 'EditProfile.dart';
import 'followers_and_following.dart';

class UserProfileScreen extends StatefulHookConsumerWidget {



  UserProfileScreen({ Key? key}) : super(key: key);

  @override
  ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> with TickerProviderStateMixin {

  final ImagePicker _picker = ImagePicker();
  File? media;
  ScrollController? _scrollViewController;
  late TabController tabBarController;


  profilePictureBottomSheet(){
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context)
                        .viewInsets
                        .bottom),
                child: Container(
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: ColorConstants
                        .darkGery,
                    borderRadius:
                    new BorderRadius.only(
                      topLeft:
                      const Radius.circular(
                          25.0),
                      topRight:
                      const Radius.circular(
                          25.0),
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
                          padding: EdgeInsets.only(
                              left: 2.h,
                              right: 2.h),
                          child: ListTile(
                            title: Text(
                              'Change Profile Picture',
                              style: TextStyle(
                                  fontWeight:
                                  FontWeight
                                      .w700,
                                  color: ColorConstants
                                      .secondaryColorLight,
                                  fontSize: 13.sp),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: 2.h,
                              right: 2.h),
                          child: ListTile(
                            title: Text(
                              'Remove Profile Picture',
                              style: TextStyle(
                                  fontWeight:
                                  FontWeight
                                      .w700,
                                  color: ColorConstants
                                      .secondaryColorLight,
                                  fontSize: 13.sp),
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


  @override
  void initState() {
    // TODO: implement initState
    _scrollViewController = new ScrollController();
    this.tabBarController = TabController(length: 2, vsync: this);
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
      if(ref.read(getSavedPostUserProfileProvider.notifier).page.toString()!="null"&&
          ref.read(getSavedPostUserProfileProvider.notifier).totalPage.toString()!="null"
      ){
        if(int.parse(ref.read(getSavedPostUserProfileProvider.notifier).totalPage)>=int.parse(ref.read(getSavedPostUserProfileProvider.notifier).page)){
          ref.read(getSavedPostUserProfileProvider.notifier).getMoreUserPost();
        }
      }
      if(ref.read(getPostUserProfileProvider.notifier).totalPage.toString()!=null &&
          ref.read(getPostUserProfileProvider.notifier).page.toString()!="null"){
        if(int.parse(ref.read(getPostUserProfileProvider.notifier).totalPage)>=int.parse(ref.read(getPostUserProfileProvider.notifier).page)){
          ref.read(getPostUserProfileProvider.notifier).getMoreUserPost();
        }
      }
    }
  }

  @override
  void dispose() {
    if(_scrollViewController!=null){
      _scrollViewController!.dispose();
      _scrollViewController!.removeListener(() {});

    }
    super.dispose();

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
  Widget build(BuildContext context,) {
    return Scaffold(
      backgroundColor:ColorConstants.primaryColorDark,
      appBar: AppBar(
        backgroundColor: ColorConstants.primaryColorDark,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: Consumer(
          builder: (context, ref, child) {
            GetUserProfileState state = ref.watch(getUserProfileProvider);
            if (state is GetUserProfileResult) {
              return Padding(
                padding: EdgeInsets.only(left: 2.h),
                child: Text(
                  state.entity.selfprofiledetails![0].name.toString(),
                  style: TextStyle(
                      color: ColorConstants.secondaryColorLight,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700),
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
                              height: 30.h,
                              decoration: BoxDecoration(
                                color: ColorConstants.darkGery,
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
                                      Get.to(WalletScreen());
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: 2.h, right: 2.h),
                                      child: ListTile(
                                        title: Text(
                                          'Wallet',
                                          style: GoogleFonts.ptSansCaption(
                                              textStyle: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: ColorConstants
                                                      .secondaryColorLight,
                                                  fontSize: 13.sp)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.of(context).pop();
                                      Get.to(EditProfile());
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: 2.h, right: 2.h),
                                      child: ListTile(
                                        title: Text(
                                          'Edit Profile',
                                          style: GoogleFonts.ptSansCaption(
                                              textStyle: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: ColorConstants
                                                      .secondaryColorLight,
                                                  fontSize: 13.sp)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.of(context).pop();
                                      Get.to(OrderHistory());
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: 2.h, right: 2.h),
                                      child: ListTile(
                                        title: Text(
                                          'My Orders',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              color: ColorConstants
                                                  .secondaryColorLight,
                                              fontSize: 13.sp),
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () async{
                                      Navigator.of(context).pop();
                                      if (!await launchUrl(Uri.parse("https://tipsu.in/"))) {
                                      throw Exception('Could not launchUri.parse("https://tipsu.in/")');
                                      }
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: 2.h, right: 2.h),
                                      child: ListTile(
                                        title: Text(
                                          'Delete User',
                                          style: GoogleFonts.ptSansCaption(
                                              textStyle: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: ColorConstants
                                                      .secondaryColorLight,
                                                  fontSize: 13.sp)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      SharedPreferenceUser userPref =
                                      SharedPreferenceUser();
                                      ref.invalidate(userDataProvider);
                                      ref.read(bearerProvider.notifier).state ="";
                                      await userPref.remove();
                                      if(await FirebaseAuthRepository.auth !=null){
                                         await FirebaseAuthRepository.auth.signOut();
                                         await GoogleSignIn().signOut();
                                      }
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
                Icons.more_horiz,
                color: ColorConstants.secondaryColorLight,
              ),
            ),
          )
        ],
      ),
      body:
      DefaultTabController(
        length: 2,
        child:
        NestedScrollView(
          controller: _scrollViewController,
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverStickyHeader(
                sticky: false,
                header: Consumer(
                  builder: (context, ref, child) {
                    GetUserProfileState state = ref.watch(getUserProfileProvider);
                    if (state is GetUserProfileResult) {
                      if (state.entity.response == "Success") {
                        print("postlength" +
                            state.entity.selfprofiledetails!.length.toString());
                        return DefaultTabController(
                          length: 2,
                          child: Container(
                            decoration: BoxDecoration(
                              color: ColorConstants.primaryColorDark,
                            ),
                            child: RefreshIndicator(
                              color: ColorConstants.primaryColorDark,
                              onRefresh: ()async{
                                await ref.read(getUserProfileProvider.notifier).getUserProfile();
                                ref.read(getPostUserProfileProvider.notifier).page=await "1";
                                ref.read(getPostUserProfileProvider.notifier).totalPage= await "0";
                                ref.read(getSavedPostUserProfileProvider.notifier).page= await "1";
                                ref.read(getSavedPostUserProfileProvider.notifier).totalPage= await"0";
                                ref.read(getSavedPostUserProfileProvider.notifier).getUserPost();
                                ref.read(getPostUserProfileProvider.notifier).getUserPost();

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
                                        InkWell(
                                          onTap: () {
                                            profilePictureBottomSheet();
                                          },
                                          child: Stack(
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
                                                        imageUrl: ApiConstant.BASE_URL +
                                                            state.entity.selfprofiledetails![0]
                                                                .profileurl
                                                                .toString(),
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
                                              Positioned(
                                                right: 1.5.h,
                                                bottom: 1.5.h,
                                                child: InkWell(
                                                  onTap: (){
                                                    profilePictureBottomSheet();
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
                                              state.entity.selfprofiledetails![0].username
                                                  .toString(),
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
                                            padding: EdgeInsets.only(left: 3.h, right: 3.h),
                                            child: Text(
                                              state.entity.selfprofiledetails![0].bio
                                                  .toString(),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.ptSansCaption(
                                                textStyle: TextStyle(
                                                    color:
                                                    ColorConstants.secondaryColorLight,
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
                                                    state.entity.selfprofiledetails![0]
                                                        .postcount
                                                        .toString(),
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
                                                      "Followers",
                                                      style: GoogleFonts.ptSansCaption(
                                                          textStyle: TextStyle(
                                                              color: ColorConstants
                                                                  .secondaryColorLight,
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 12.sp)),
                                                    ),
                                                    Text(
                                                      state.entity.selfprofiledetails![0]
                                                          .followerscount
                                                          .toString(),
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
                                                      state.entity.selfprofiledetails![0]
                                                          .followingcount
                                                          .toString(),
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
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                      ],
                                    ),
                                  ),



                                ],
                              ),
                            ),
                          ),
                        );
                      }
                    } else if (state is GetUserProfileLoading ||
                        state is GetUserProfileError ||
                        state is GetUserProfileInitial) {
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
            // EdgeInsets.only(left: 1.h, right: 1.h),
            labelStyle: GoogleFonts.ptSansCaption(
                color:
                ColorConstants.secondaryColorLight),
            tabs: [
              Tab(
                text: "Post",
              ),
              Tab(
                text: "saved",
              )
            ],
          ),
        ),
              Expanded(
                child: TabBarView(
                  children: [
                    Consumer(builder: (context, ref, child) {
                      GetPostUserProfileState state=ref.watch(getPostUserProfileProvider);
                      if(state is GetPostUserProfileResult){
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
                      else if(state is GetPostUserProfileInitial || state is GetPostUserProfileLoading){
                        return Container(child: Center(child: MessageText(text: "Loading",),),);

                      }
                      else if(state is GetPostUserProfileError){
                        return Container(child: Center(child: MessageText(text: "Something went wrong",),),);
                      }
                      return Container(child: Center(child: MessageText(text: "Loading",),),);

                    },),
          Consumer(builder: (context, ref, child) {
            GetSavedPostUserProfileState state=ref.watch(getSavedPostUserProfileProvider);
            if(state is GetSavedPostUserProfileResult){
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
            else if(state is GetSavedPostUserProfileInitial || state is GetSavedPostUserProfileLoading){
              return Container(child: Center(child: MessageText(text: "Loading",),),);

            }
            else if(state is GetSavedPostUserProfileError){
              return Container(child: Center(child: MessageText(text: "Something went wrong",),),);
            }
            return Container(child: Center(child: MessageText(text: "Loading",),),);

          },)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
