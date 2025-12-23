 import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/controller/other_profile_controller.dart';

import '../Domain/model/get_followers_entity.dart';
import '../Presntation/UserProfile/controller/followers_and_following_controller.dart';
import '../Presntation/UserProfile/ui/other_profile.dart';
import '../app constant/ApiConstant.dart';
import '../app constant/ColorConstants.dart';
class FollowerTile extends StatefulHookConsumerWidget {
  final GetFollowersFollowerslist entity;
  final String uid;
  final String uloginId;
   const FollowerTile({required this.uid, required this.uloginId, Key? key, required this.entity}) : super(key: key);

   @override
   ConsumerState<FollowerTile> createState() => _FollowerTileState();
 }

 class _FollowerTileState extends ConsumerState<FollowerTile> {
  String imgUrl="";
  bool following=false;
  FollowersAndFollowingController controller=FollowersAndFollowingController();

  @override
  void initState() {
    // TODO: implement initState
    if(widget.entity.rprofileurl.toString()!="null" || widget.entity.rprofileurl!=null){
      imgUrl=widget.entity.rprofileurl.toString();
    }
    else{
      imgUrl=widget.entity.uprofileurl.toString();
    }
    following=widget.entity.following!;
    super.initState();
  }
   @override
   Widget build(BuildContext context) {
     return Container(
       color: ColorConstants.primaryColorDark,
       child: InkWell(
         onTap: () {
           Get.to(OtherProfile(userId: widget.entity.uid.toString(),
               loginId: widget.entity.uloginid.toString()),preventDuplicates: false);
         },
         child: ListTile(
           title: Text((widget.entity.uname!=null || widget.entity.uname.toString()!="null")?
           widget.entity.uname.toString():widget.entity.rname.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
           subtitle: Text((widget.entity.uusername!=null || widget.entity.uusername.toString()!="null")?
           widget.entity.uusername.toString():widget.entity.rusername.toString(),style: GoogleFonts.ptSansCaption(color: Colors.grey)),
           leading: CircleAvatar(
             backgroundColor: Colors.grey,
             child: ClipOval(
               child: CachedNetworkImage(
                 imageUrl: ApiConstant.BASE_URL+imgUrl,
                 height: 100,
                 width: 100,
                 fit: BoxFit.cover,
                 errorWidget: (context, url, error) {
                   return Icon(Icons.person,color: ColorConstants.primaryColorDark,
                     size: 4.h,);
                 },
               ),
             ),
             radius: 3.h,
           ),
           trailing: SizedBox(
             height: 3.h,
             child: ElevatedButton(
               style: ElevatedButton.styleFrom(
                 backgroundColor:following==true? ColorConstants.darkGery :ColorConstants.secondaryColorLight,
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(3.h)
                 )
               ),
               child: Text(following==true?"Following":"   Follow   ",style: GoogleFonts.ptSansCaption(
                 color:following==true? ColorConstants.secondaryColorLight:ColorConstants.primaryColorDark,
                 fontSize: 9.sp
               ),),
               onPressed: () async{
                 if(following==true){
                   setState(() {
                     following=false;
                   });
                   bool val=await controller!.removeFollowing(ref, widget.entity.uid.toString(), widget.entity.uloginid.toString(),"Following");
                   if(val==false){
                     setState(() {
                       following=true;
                     });
                   }
                 }
                 else   if(following==false){
                   setState(() {
                     following=true;
                   });
                   bool val=await controller!.addFollowing(ref, widget.entity.uid.toString(), widget.entity.uloginid.toString());
                   if(val==true){
                     OtherProfileController().addNotification(ref, widget.entity.uid.toString(),widget.entity.uid.toString() , "", "", "");
                   }
                   if(val==false){
                     setState(() {
                       following=false;
                     });
                   }
                 }
             },),
           ),
         ),
       ),
     );
   }
 }
