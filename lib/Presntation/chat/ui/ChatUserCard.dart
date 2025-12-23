import 'dart:math';


import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/UserProfileRepository.dart';
import 'package:tipsu_user_app/Data/Remote/firebase/FirebaseAuthRepository.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/message.dart';
import '../../../Domain/model/user_profile_details_entity.dart';
import '../../../Helper/MyDateUtil.dart';
import 'ChatScreen.dart';
class ChatUserCard extends StatefulHookConsumerWidget {
  final ChatUserModel entity;
  final String lastDate;
  const ChatUserCard({required this.lastDate, super.key, required this.entity});

  @override
  ConsumerState<ChatUserCard> createState() => _ChatUserCardState();
}

class _ChatUserCardState extends ConsumerState<ChatUserCard> {
  MessageModel? messageModel;
  List<MessageModel> list=[];
  String username="";
  String profileUrl="";
  bool isDetails=false;


  @override
  void initState(){
    setState(() {
      // username=widget.entity.userName.toString();
      // profileUrl=widget.entity.image.toString();
      getUserDetails(widget.entity.uid.toString(), widget.entity.logId);
    });
    super.initState();
  }





  getUserDetails(String uid,String loginId)async{
    try{
      UserProfileRepository repository=UserProfileRepository();
      UserProfileDetailsEntity? entity=await repository.getUserDetails(ref, uid, loginId);
      if(entity!=null && entity.response=="Success"){
        if(entity.userdetails!.length!=0){
          setState(() {
            username=entity.userdetails![0].name.toString();
            profileUrl=entity.userdetails![0].profileurl.toString();
          });
        }
        else if(entity.restaurantdetails!.length!=0){
          setState(() {
            username=entity.restaurantdetails![0].profilename.toString();
            profileUrl=entity.userdetails![0].profileurl.toString();
          });
        }
      }
    }
    catch(e){
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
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
          return InkWell(
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => ChatScreen(entity:widget.entity,username: username,profile: profileUrl,),)),
            child: ListTile(
              title: Text(username,style: GoogleFonts.ptSansCaption(color: ColorConstants.secondaryColorLight),),
              subtitle: Text(messageModel!=null? messageModel!.type==Type.text? messageModel!.msg:"send a post" :widget.entity.about,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.ptSansCaption(color: Colors.grey)),
              trailing: messageModel==null?null:
              messageModel!.read.isEmpty && messageModel!.fromId !=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()?
              Container(
                height: 15,
                width: 15,
                decoration: BoxDecoration(
                    color: Colors.deepPurpleAccent,
                    borderRadius: BorderRadius.circular(10)
                ),
              ):Text(MyDateUtil.getLstMessageTime(context: context, time: DateTime.parse(widget.lastDate.toString()).microsecondsSinceEpoch.toString()),style: TextStyle(color: Colors.grey),),
              leading: CircleAvatar(child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl:ApiConstant.BASE_URL+profileUrl.toString(),
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) {
                    return Container(color: Colors.grey,);
                  },
                ),
              ), ),
            ),
          );
        },),
    );
  }
}