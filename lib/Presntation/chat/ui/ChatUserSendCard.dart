import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/message.dart';
import '../../../Helper/MyDateUtil.dart';
import '../../../app constant/ColorConstants.dart';
import '../../OnBoard/controller/SplashScreenController.dart';

class ChatUserSendCard extends StatefulHookConsumerWidget{
  final ChatUserModel entity;
  final String postId;
  const ChatUserSendCard({required this.postId, required this.entity, Key? key}) : super(key: key);

  @override
  ConsumerState<ChatUserSendCard> createState() => _ChatUserSendCardState();
}

class _ChatUserSendCardState extends ConsumerState<ChatUserSendCard> {
  MessageModel? messageModel;
  List<MessageModel> list=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final btnTxt=useState('Send');
    return Container(
      child: StreamBuilder(
        stream: FirebaseAuthRepository.getAllMessages(widget.entity,ref),
        builder: (context, snapshot) {
          final data=snapshot.data?.docs;
          list=data?.map((e) => MessageModel.fromJson(e.data())).toList() ?? [];

          if(list.isNotEmpty){
            print(list.map((e) => e.msg.toString()));
            messageModel=list[list.length-1];
          }
          return ListTile(
            title: Text(widget.entity.name,style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
            subtitle: Text(widget.entity.about,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.ptSansCaption(color: Colors.grey)),
            trailing:SizedBox(
              height: 3.h,
              child: ElevatedButton(
                onPressed: () {
                  if(btnTxt.value=="Send"){
                    btnTxt.value="Sending";
                    FirebaseAuthRepository.sendMessage(widget.entity, widget.postId.toString(), Type.file, ref).then((value) =>btnTxt.value="Done");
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
                imageUrl: widget.entity.image.toString(),
                height: 100,
                width: 100,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) {
                  return Container(color: Colors.grey,);
                },
              ),
            ), ),
          );
        },),
    );
  }
}
