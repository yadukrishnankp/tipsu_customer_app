import 'dart:developer';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/AddPost/ui/MediaPicker.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/GetCartState.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Home/state/FetchLocationState.dart';
import 'package:tipsu_user_app/Presntation/Home/state/HomeFeedPostState.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/Home.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/Cart/ui/Cart.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/state/GetUserProfileState.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../AppHome/ui/AppHome.dart';
import '../../UserProfile/ui/UserProfileScreen.dart';
import '../../AddPost/ui/VideoTrimmer.dart';
import '../../search/ui/serach_screen.dart';
import 'CartContainer.dart';
import 'ProfileContainer.dart';

class HomePage extends StatefulHookConsumerWidget {
  HomePage({Key? key}) : super(key: key);


  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  List<Widget> pageList = [
    Home(),
    CartContainer(),
    SearchScreen(),
    ProfileContainer(),
  ];
  File? media;
  DateTime? currentBackPressTime;
  final ImagePicker _picker = ImagePicker();
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp)async {
      await FirebaseAuthRepository.getFirebaseMessagingToken(ref);

      // Api.getSelfUserInfo()
    });
    SystemChannels.lifecycle.setMessageHandler((message) {
      log("message ${message}");
      if(message.toString().contains("resume")) FirebaseAuthRepository.updateActiveStatus(true,ref);
      if(message.toString().contains("pause")) FirebaseAuthRepository.updateActiveStatus(false,ref);
      return Future.value(message);
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    useEffect(() => () {

    },[]);

    print("token" +
        ref
            .read(userDataProvider.notifier)
            .state
            .logindetails!
            .token
            .toString());
    final _currentPageIndex = useState(0);
    return WillPopScope(
      onWillPop: (){
        DateTime now = DateTime.now();
        if (currentBackPressTime == null ||
            now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
          currentBackPressTime = now;
          // CustomSnackbar().InfoSnackBar('Exit', 'Press Back Again To Exit');
          return Future.value(false);
        }
        SystemNavigator.pop();
        return Future.value(true);
      },
      child: Scaffold(
        body: Container(
          child: pageList[_currentPageIndex.value],
          // child: IndexedStack(
          //   index: _currentPageIndex.value,
          //   children: pageList,
          // ),
        ),
        bottomNavigationBar: Container(
          height: 7.h,
          width: double.infinity,
          color: ColorConstants.primaryColorDark,
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () {
                    _currentPageIndex.value = 0;
                    print(_currentPageIndex.value.toString());
                  },
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child:IconButton(
                      // Use the FaIcon Widget + FontAwesomeIcons class for the IconData
                        icon:_currentPageIndex.value==0? Icon(Icons.space_dashboard,color: ColorConstants.secondaryColorLight,size: 3.2.h):
                        Icon(Icons.space_dashboard,color: Colors.grey,size: 3.2.h),
                        onPressed: () {
                          _currentPageIndex.value = 0;
                          print(_currentPageIndex.value.toString());
                        }
                    )
                    // Icon(Icons.home,
                    //     color: _currentPageIndex != 0
                    //         ? ColorConstants.secondaryColorLight
                    //         : Colors.black),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () {
                    _currentPageIndex.value = 1;
                  },
                  child:Consumer(builder: (context, ref, child) {
                    final state=ref.watch(locationEnableProvider);
                    print("bollstatte"+state.toString());
                    if(state==true){
                      return Container(
                        width: double.infinity,
                        height: double.infinity,
                        child: Stack(
                          children: [
                            Center(
                              child: IconButton(
                                icon: _currentPageIndex.value==1?Icon(Icons.shopping_bag,color: ColorConstants.secondaryColorLight,size: 3.2.h):
                                Icon(Icons.shopping_bag,color: Colors.grey,size: 3.2.h),
                                onPressed: (){
                                  _currentPageIndex.value = 1;
                                },
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 3.5.h,top: 3.h),
                              child: Consumer(
                                builder: (context, ref, child) {
                                  final state=ref.watch(getcartProvider);
                                  if(state is GetCartResults){
                                    if(state.entity.response=="Success"&& state.entity.cartlist!.length!=0){
                                      return CircleAvatar(
                                        radius: 0.5.h,
                                        backgroundColor: Colors.red,
                                      );
                                    }
                                  }
                                  return SizedBox();

                                },
                              ),
                            )
                          ],
                        ),
                      );
                    }
                    else if(state == false){
                      return InkWell(
                        onTap: () {
                          _currentPageIndex.value = 1;
                        },
                        child: IconButton(
                          icon: _currentPageIndex.value==1?Icon(Icons.shopping_bag,color: ColorConstants.secondaryColorLight,size: 3.2.h):
                          Icon(Icons.shopping_bag,color: Colors.grey,size: 3.2.h),
                          onPressed: (){
                            _currentPageIndex.value = 1;
                          },
                        ),
                      );
                    }
                    return InkWell(
                      onTap: () {
                        _currentPageIndex.value = 1;
                      },
                      child: IconButton(
                        icon: _currentPageIndex.value==1?Icon(Icons.shopping_bag,color: ColorConstants.secondaryColorLight,size: 3.2.h):
                        Icon(Icons.shopping_bag,color: Colors.grey,size: 3.2.h),
                        onPressed: (){
                          _currentPageIndex.value = 1;
                        },
                      ),
                    );
                  },)
                ),
              ),
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () {
                    Get.to(MediaPicker(
                      maxCount: 1,
                      requestType: RequestType.video,
                    ));
                    // showModalBottomSheet(
                    //   backgroundColor: Colors.transparent,
                    //   context: context,
                    //   builder: (BuildContext context) {
                    //     return Container(
                    //         padding: const EdgeInsets.symmetric(vertical: 30),
                    //         height: 20.h,
                    //         decoration: BoxDecoration(
                    //           color: Colors.white,
                    //           borderRadius: BorderRadius.circular(35),
                    //         ),
                    //         child: Column(
                    //           mainAxisAlignment: MainAxisAlignment.start,
                    //           children: [
                    //             Text('Choose File',style: TextStyle(
                    //               fontSize: 14.sp,
                    //               color: Colors.black
                    //             ),),
                    //             Row(
                    //               children: [
                    //                 Expanded(
                    //                     flex: 1,
                    //                     child: InkWell(
                    //                       onTap: (){
                    //                         videoPickFromCamera(context);
                    //                       },
                    //                       child: Padding(
                    //                         padding: EdgeInsets.only(top: 1.h),
                    //                         child: Container(
                    //                           child: Center(
                    //                             child: Container(
                    //                               // padding: EdgeInsets.only(left: 2.h,top: 2.h),
                    //                               height:9.5.h,
                    //                               width: 9.5.h,
                    //                               child: Center(child: Icon(CupertinoIcons.camera,size: 5.h,color: ColorConstants.appThemeColorRed,)),
                    //                               decoration: BoxDecoration(
                    //                                   color: Colors.grey,
                    //                                 borderRadius: BorderRadius.all(Radius.circular(1.h))
                    //                               ),
                    //                             ),
                    //                           ),
                    //                         ),
                    //                       ),
                    //                     )),
                    //                 Expanded(
                    //                     flex: 1,
                    //                     child: InkWell(
                    //                       onTap: (){
                    //                         videoPickFromGallery(context);
                    //                       },
                    //                       child: Padding(
                    //                         padding: EdgeInsets.only(top: 1.h),
                    //                         child: Container(
                    //                           child: Center(
                    //                             child: Container(
                    //                               // padding: EdgeInsets.only(left: 2.h,top: 2.h),
                    //                               height:9.5.h,
                    //                               width: 9.5.h,
                    //                               child: Center(child: Icon(CupertinoIcons.photo,size: 5.h,color: ColorConstants.appThemeColorRed,)),
                    //                               decoration: BoxDecoration(
                    //                                   color: Colors.grey,
                    //                                   borderRadius: BorderRadius.all(Radius.circular(1.h))
                    //                               ),
                    //                             ),
                    //                           ),
                    //                         ),
                    //                       ),
                    //                     )),
                    //               ],
                    //             )
                    //           ],
                    //         ));
                    //   },
                    // );
                  },
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.only(left: 1.h,top: 1.h,bottom: 1.h,right: 1.h),
                      child: Icon(Icons.photo_camera,
                          color: Colors.grey,size: 3.2.h),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: (){
                    _currentPageIndex.value = 2;
                  },
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: IconButton(
                      icon:_currentPageIndex.value==2? Icon(Icons.search,color: ColorConstants.secondaryColorLight,size: 3.2.h):
                      Icon(Icons.search,color: Colors.grey,size: 3.2.h),
                      onPressed: (){
                        _currentPageIndex.value = 2;
                        print(_currentPageIndex.value.toString());
                      },
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () {
                    _currentPageIndex.value = 3;
                    print(_currentPageIndex.value.toString());
                  },
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: Consumer(
                      builder: (context, ref, child) {
                        final state=ref.watch(getUserProfileProvider);
                        if(state is GetUserProfileResult){
                          if(state.entity!=null && state.entity.response=="Success"){
                            if(state.entity.selfprofiledetails![0].profileurl!=null || state.entity.selfprofiledetails![0].profileurl.toString()!="null"){
                              return Padding(
                                padding:  EdgeInsets.all(1.8.h),
                                child: CircleAvatar(
                                  radius: 1.h,
                                  backgroundColor: Colors.grey,
                                  child:  CachedNetworkImage(
                                      imageBuilder: (context, imageProvider) => Container(
                                        width: 80.0,
                                        height: 80.0,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(color:_currentPageIndex.value ==3?ColorConstants.secondaryColorLight:ColorConstants.primaryColorDark ),
                                          image: DecorationImage(
                                              image: imageProvider, fit: BoxFit.cover),
                                        ),
                                      ),
                                    fit: BoxFit.fill,
                                    imageUrl: ApiConstant.BASE_URL+state.entity.selfprofiledetails![0].profileurl.toString(),
                                  ),
                              ));
                            }
                            else{
                              return IconButton(
                                onPressed: (){
                                  _currentPageIndex.value = 3;
                                },
                                icon:_currentPageIndex.value==3? Icon(FluentIcons.person_circle_12_filled,color: ColorConstants.secondaryColorLight,size: 3.2.h,):
                                Icon(FluentIcons.person_circle_12_regular,color: Colors.grey,size: 3.2.h,),
                              );
                            }
                          }
                        }
                        return IconButton(
                          onPressed: (){
                            _currentPageIndex.value = 3;
                          },
                          icon:_currentPageIndex.value==3? Icon(FluentIcons.person_circle_12_filled,color: ColorConstants.secondaryColorLight,size: 3.2.h,):
                          Icon(FluentIcons.person_circle_12_regular,color: Colors.grey,size: 3.2.h,),
                        );
                      },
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

  void videoPickFromGallery(BuildContext context) async {
    final XFile? photo = await _picker.pickVideo(source: ImageSource.gallery);
    if (photo == null) return;
    media = File(photo.path);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => VideoTrimmer(
                  media: media!,
                )));
  }

  void videoPickFromCamera(BuildContext context) async {
    final XFile? photo = await _picker.pickVideo(source: ImageSource.camera);
    if (photo == null) return;
    media = File(photo.path);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => VideoTrimmer(
                  media: media!,
                )));
  }
}
