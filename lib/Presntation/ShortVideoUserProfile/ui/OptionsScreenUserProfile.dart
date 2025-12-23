// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:sizer/sizer.dart';
//
// import '../../../Domain/model/user_profile_entity.dart';
// import '../../../app constant/ApiConstant.dart';
// import '../../../app constant/ColorConstants.dart';
// import '../../Dialog/CustomDialog.dart';
// import '../../Dialog/CustomSnackBar.dart';
// import '../../OnBoard/controller/SplashScreenController.dart';
// import '../../ShortVideo/controller/OptionScreenController.dart';
// import '../controller/OptionScreenUserProfileController.dart';
// class OptionsScreenUserProfile extends HookConsumerWidget {
//   final UserProfileSelfpostdtl entity;
//   late final _controller=OptionScreenUserProfileController(entity: entity);
//    OptionsScreenUserProfile({Key? key, required this.entity}) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context,WidgetRef ref) {
//     final titleExpand=useState(false);
//     final descriptionExpand=useState(false);
//     return Container(
//       color: titleExpand.value||descriptionExpand.value ?Colors.black38:Colors.transparent,
//       child: Row(
//         children: [
//           Expanded(
//             flex: 13,
//             child: Container(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Container(
//                     // height: double.infinity,
//                     // color: Colors.red,
//                     child: Row(
//                       children: [
//                         Expanded(
//                           flex:3,
//                           child: Padding(
//                             padding: EdgeInsets.only(top: 1.5.h),
//                             child: Align(
//                               alignment: Alignment.bottomCenter,
//                               child:profileImage(),
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                             flex: 10,
//                             child: Container(
//                               margin: EdgeInsets.only(top: 1.2.h),
//                               child: Align(
//                                 alignment: Alignment.bottomCenter,
//                                 child: Container(
//
//                                   // height: 10.h,
//                                   child: Column(
//                                     children: [
//                                       Container(
//                                         child: Column(
//                                           children: [
//                                             Padding(
//                                               padding: EdgeInsets.only(top: 0.h),
//                                               child: Row(
//                                                 children: [
//                                                   Flexible(
//                                                       child: Padding(
//                                                         padding: EdgeInsets.only(
//                                                             left: 0, right: 0.2.h),
//                                                         child: Text(
//                                                           entity.rloginid.toString()==entity.uloginid.toString()?
//                                                           entity.restaurantname.toString():entity.name.toString(),
//                                                           style: GoogleFonts.ptSansCaption(
//                                                               textStyle: TextStyle(
//                                                                   color: ColorConstants.secondaryColorLight,
//                                                                   fontSize: 12.sp,
//                                                                   fontWeight:
//                                                                   FontWeight.w700)
//                                                           ),
//                                                           overflow:
//                                                           TextOverflow.ellipsis,
//                                                         ),
//                                                       )),
//                                                   Padding(
//                                                     padding: EdgeInsets.only(
//                                                         right: 0.2.h, left: 0.2.h),
//                                                     child: Text(entity.rloginid.toString()==entity.uloginid.toString()?'':"",
//                                                         style: GoogleFonts.ptSansCaption(
//                                                             textStyle: TextStyle(
//                                                               color: ColorConstants.secondaryColorLight,
//                                                               fontSize: 12.sp,
//                                                             )
//                                                         )),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                             Container(
//                                               child: entity.rloginid==entity.uloginid?Container():
//                                               Row(
//                                                 children: [
//                                                   Align(
//                                                     alignment: Alignment.centerLeft,
//                                                     child: Padding(
//                                                       padding: EdgeInsets.only(
//                                                           left: 0, right: 0.2.h),
//                                                       child: Icon(Icons.restaurant_menu_sharp,color: ColorConstants.secondaryColorLight,size: 2.h,),
//                                                     ),
//                                                   ),
//                                                   Align(
//                                                     alignment: Alignment.centerLeft,
//                                                     child: Padding(
//                                                       padding: EdgeInsets.only(
//                                                           left: 0, right: 0.2.h),
//                                                       child: Text(
//                                                         entity.restaurantname.toString(),
//                                                         style: GoogleFonts.ptSansCaption(
//                                                             textStyle: TextStyle(
//                                                                 color: Colors.white,
//                                                                 fontSize: 11.sp,
//                                                                 fontWeight: FontWeight.bold)
//                                                         ),
//                                                         overflow: TextOverflow.ellipsis,
//                                                       ),
//                                                     ),
//                                                   ),
//
//                                                 ],
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                       ),
//                                       // Container(
//                                       //   child: Align(
//                                       //     alignment: Alignment.centerLeft,
//                                       //     child: Padding(
//                                       //       padding: EdgeInsets.only(
//                                       //           left: 1.h, right: 0.2.h),
//                                       //       child: Text(
//                                       //         entity.uplodeddate.toString(),
//                                       //         style: GoogleFonts.ptSansCaption(
//                                       //           textStyle: TextStyle(
//                                       //             color: Colors.grey,
//                                       //             fontSize: 10.sp,
//                                       //           )
//                                       //         ),
//                                       //         overflow: TextOverflow.ellipsis,
//                                       //       ),
//                                       //     ),
//                                       //   ),
//                                       // )
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ))
//                       ],
//                     ),
//                   ),
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Padding(
//                       padding: EdgeInsets.only(
//                           left: 3.h, top: 1.h, right: 1.h, bottom: 0.3.h),
//                       child: Container(
//                         // height: 5.h,
//                         child: InkWell(
//                           onTap: (){
//                             if(titleExpand.value){
//                               titleExpand.value=false;
//                             }
//                             else{
//                               titleExpand.value=true;
//                             }
//                           },
//                           child: Text(
//                             entity.title.toString(),
//                             maxLines:titleExpand.value? null:1,
//                             style: GoogleFonts.ptSansCaption(
//                                 textStyle: TextStyle(
//                                   color: ColorConstants.secondaryColorLight,
//                                   fontSize: 13.sp,
//                                 )
//                             ),
//                             overflow:titleExpand.value? TextOverflow.visible:TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Padding(
//                       padding: EdgeInsets.only(
//                           left: 3.h,  right: 1.h, bottom: 1.h),
//                       child: Container(
//                         // height: 5.h,
//                         child: InkWell(
//                           onTap: (){
//                             if(descriptionExpand.value){
//                               descriptionExpand.value=false;
//                             }
//                             else{
//                               descriptionExpand.value=true;
//                             }
//                           },
//                           child: Text(
//                             entity.description.toString(),
//                             maxLines:descriptionExpand.value? null:1,
//                             style: GoogleFonts.ptSansCaption(
//                                 textStyle: TextStyle(
//                                   color: ColorConstants.secondaryColorLight,
//                                   fontSize: 11.sp,
//                                 )
//                             ),
//                             overflow:descriptionExpand.value? null:TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 3.h,)
//                 ],
//               ),
//             ),
//           ),
//           // Expanded(
//           //   flex: 6,
//           //   child: Container(
//           //     height: double.infinity,
//           //     color: Colors.pink,
//           //   ),
//           // ),
//           // Expanded(
//           //   flex: 3,
//           //   child: Container(
//           //     height: double.infinity,
//           //     child: Stack(
//           //       children: [
//           //         Positioned(
//           //             bottom: 4.h,
//           //             right: 0.2.h,
//           //             child: Center(
//           //                 child: Container(
//           //               decoration: BoxDecoration(
//           //                   border: Border.all(color: Colors.white),
//           //                   borderRadius: BorderRadius.circular(2.h)),
//           //               child: Padding(
//           //                 padding: EdgeInsets.only(left: 1.5.h,right: 1.5.h,top: 0.5.h,bottom: 0.5.h),
//           //                 child: Text(
//           //                   'Follow',
//           //                   style: TextStyle(
//           //                       fontSize: 12.sp,
//           //                       color: Colors.white,
//           //                       fontWeight: FontWeight.w600),
//           //                 ),
//           //               ),
//           //             )))
//           //       ],
//           //     ),
//           //   ),
//           // ),
//           Expanded(
//             flex: 2,
//             child: Stack(
//               children: [
//                 Positioned(
//                   bottom: 4.h,
//                   child: Container(
//                     child: Column(
//                       children: [
//                         FloatingActionButton(
//                             child: Icon(Icons.shopping_bag),
//                             backgroundColor: ColorConstants.primaryColorDark,
//                             mini: true,
//                             onPressed: () {
//                               if(ref.read(userDataProvider.notifier).state.logindetails!.type=="Restaurant"){
//                                 CustomDialog().messageDialog(context, 'Restaurant have no access to cart');
//                                 // CustomSnackBar().messageSnackBar(context, 'Restaurant have no access to cart');
//                               }
//                               else{
//                                 _controller.addToCart(ref, context);
//                               }
//
//                             }),
//                         SizedBox(
//                           height: 2.h,
//                         ),
//                         iconDetail(CupertinoIcons.heart, entity.likescount.toString()),
//                         SizedBox(
//                           height: 2.h,
//                         ),
//                         iconDetail(CupertinoIcons.chat_bubble,entity.commentcount.toString()),
//                         SizedBox(
//                           height: 2.h,
//                         ),
//                         iconDetail(CupertinoIcons.arrow_turn_up_right, ''),
//                         SizedBox(
//                           height: 2.h,
//                         ),
//                         Icon(CupertinoIcons.ellipsis_vertical,
//                             size: 22, color: Colors.white),
//                       ],
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   profileImage(){
//     if(entity.rloginid.toString()==entity.uloginid.toString()){
//       return Container(
//         // color: Colors.blue,
//         child: Padding(
//           padding: EdgeInsets.only(
//               left: 0.5.h, right: 0.5.h),
//           child: CircleAvatar(
//             backgroundColor: Colors.grey,
//             child: ClipOval(
//               child: CachedNetworkImage(
//                 imageUrl: ApiConstant.BASE_URL +
//                     entity.restaurantprofileurl.toString(),
//                 height: 100,
//                 width: 100,
//                 fit: BoxFit.cover,
//                   errorWidget: (context, url, error) {
//                     return Icon(Icons.person,color: ColorConstants.primaryColorDark,
//                       size: 4.h,);
//                   }
//               ),
//             ),
//             radius: 2.h,
//           ),
//         ),
//       );
//     }
//     else if(entity.rloginid.toString()!=entity.uloginid.toString()){
//       return Container(
//         // color: Colors.blue,
//         child: Padding(
//           padding: EdgeInsets.only(
//               left: 0.5.h, right: 0.5.h),
//           child: CircleAvatar(
//             backgroundColor: Colors.grey,
//             child: ClipOval(
//               child: CachedNetworkImage(
//                 imageUrl: ApiConstant.BASE_URL +
//                     entity.profileurl.toString(),
//                 height: 100,
//                 width: 100,
//                 fit: BoxFit.cover,
//                   errorWidget: (context, url, error) {
//                     return Icon(Icons.person,color: ColorConstants.primaryColorDark,
//                       size: 4.h,);
//                   }
//               ),
//             ),
//             radius: 2.h,
//           ),
//         ),
//       );
//     }
//   }
//
//   Column iconDetail(IconData icon, String number) {
//     return Column(
//       children: [
//         Icon(
//           icon,
//           size: 33,
//           color: Colors.white,
//         ),
//         Text(
//           '$number',
//           style: TextStyle(
//               fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white),
//         )
//       ],
//     );
//   }
// }
