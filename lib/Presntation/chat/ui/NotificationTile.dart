import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/ui/UserProfileScreen.dart';

import '../../../Domain/model/get_notification_entity.dart';
import '../../../Helper/date_time_helper.dart';
import '../../../app constant/ApiConstant.dart';
import '../../../app constant/ColorConstants.dart';
import '../../ShortVideo/ui/TipsuShortVideo.dart';
import '../../UserProfile/ui/other_profile.dart';
import '../../UserProfile/ui/user_profile_screen_copy.dart';

class NotificcationTile extends StatefulHookConsumerWidget {
  final GetNotificationNotificationlist entity;
  const NotificcationTile({Key? key, required this.entity}) : super(key: key);

  @override
  ConsumerState<NotificcationTile> createState() => _NotificcationTileState();
}

class _NotificcationTileState extends ConsumerState<NotificcationTile> {

  gotoSenderProfile(){
    if(ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()==widget.entity.sloginid.toString()){
      Get.to(UserProfileScreenCopy());
    }
    else{
      Get.to(OtherProfile(userId: widget.entity.sid.toString(),loginId: widget.entity.sloginid.toString(),));
    }
  }
  gotoPost() {
    Get.to(TipsuShortVideo(
      thumbnail: "",
      postId: widget.entity.postid.toString(),
      rid: widget.entity.rid.toString(),
      rloginId: widget.entity.rloginid.toString(),
    ));
  }

  @override
  Widget build(BuildContext context) {
   return InkWell(
     onTap: () {
       if(widget.entity.type=="user"){
         gotoSenderProfile();
       }
       else if(widget.entity.type=="post"){
         gotoPost();
       }

     },
     child: ListTile(
       leading: InkWell(
         onTap: () {
           gotoSenderProfile();
         },
         child: CircleAvatar(
           radius: 1.5.h,
           backgroundColor: Colors.grey,
           child: ClipOval(
             child: CachedNetworkImage(
               height: 100,
               width: 100,
               fit: BoxFit.cover,
               imageUrl: ApiConstant.BASE_URL+widget.entity.senderimageurl.toString(),
               errorWidget: (context, url, error) {
               return  CircleAvatar(
                   radius: 1.5.h,
                   backgroundColor: Colors.grey,
                 );
               },
             ),
           ),
         ),
       ),
        title: InkWell(
          onTap: () => gotoSenderProfile(),
          child: Text(
            widget.entity.sendername.toString(),
            style: GoogleFonts.ptSansCaption(
                color: ColorConstants.geryMenu,
                fontWeight: FontWeight.w700,
                fontSize: 12.sp),
          ),
        ),
        trailing: Text(DateTiMeHelper().timeAgo(widget.entity.createddate.toString()).toString(),style: GoogleFonts.ptSansCaption(color: Colors.grey),),
        subtitle: Text(widget.entity.message.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.geryMenu),),
      ),
   );
  }
}
