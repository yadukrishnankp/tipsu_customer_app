
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import '../../../Domain/model/message.dart';

import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/chat_user_search_entity.dart';
import '../../../app constant/ColorConstants.dart';

class ChatSearchUserCard extends StatefulHookConsumerWidget {
  final ChatUserSearchSearchlist entity;
  final String postId;
  const ChatSearchUserCard({required this.postId, required this.entity, Key? key}) : super(key: key);

  @override
  ConsumerState<ChatSearchUserCard> createState() => _ChatSearchUserCardState();
}

class _ChatSearchUserCardState extends ConsumerState<ChatSearchUserCard> {
  ChatUserModel? chatUserModel;
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  getUser()async{
    chatUserModel=await FirebaseAuthRepository.getUser(widget.entity.floginid.toString());
  }

  @override
  Widget build(BuildContext context) {
    final btnTxt=useState('Send');
   return ListTile(
      title: Text(widget.entity.name.toString(),style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
      subtitle: Text(widget.entity.bio.toString(),
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.ptSansCaption(color: Colors.grey)),
      trailing:SizedBox(
        height: 3.h,
        child: ElevatedButton(
          onPressed: ()async {
            if(btnTxt.value=="Send"){
              btnTxt.value="Sending";
              await getUser();
              if(chatUserModel!=null){
                FirebaseAuthRepository.userChatExist(ref, widget.entity.floginid.toString()).then((value) {
                  if(value==true){
                    FirebaseAuthRepository.sendMessage(chatUserModel!, widget.postId.toString(), Type.file, ref).then((value) =>btnTxt.value="Done");
                  }
                  else{
                    FirebaseAuthRepository.userAddChatUser(ref,chatUserModel!.id.toString()).then((value) {
                      FirebaseAuthRepository.sendFirstMessage(chatUserModel!, widget.postId, Type.file, ref).then((value) => btnTxt.value="Done");
                    });

                  }
                });
              }

            }
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: ColorConstants.secondaryColorLight,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)
              )
          ),
          child: Padding(
            padding: EdgeInsets.only(left: 1.h,right: 1.h,top: 0.1.h,bottom: 0.1.h),
            child: Text(btnTxt.value,style: GoogleFonts.ptSansCaption(color: ColorConstants.primaryColorDark),),
          ),
        ),
      ),
      leading: CircleAvatar(child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: widget.entity.profileurl.toString().toString(),
          height: 100,
          width: 100,
          fit: BoxFit.cover,
          errorWidget: (context, url, error) {
            return Container(color: Colors.grey,);
          },
        ),
      ), ),
    );
  }
}
