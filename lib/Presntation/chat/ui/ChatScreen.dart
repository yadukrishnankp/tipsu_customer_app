
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Data/Remote/firebase/FirebaseAuthRepository.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/message.dart';
import '../../../Helper/MyDateUtil.dart';
import '../../../app constant/ApiConstant.dart';
import '../../AppHome/ui/AppHome.dart';
import '../../UserProfile/ui/other_profile.dart';
import 'MessageCard.dart';

class ChatScreen extends StatefulHookConsumerWidget {
  final ChatUserModel entity;
  final String username;
  final String profile;
  const ChatScreen({required this.username, required this.profile, required this.entity, Key? key}) : super(key: key);

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {

  List <MessageModel>list=[];
  TextEditingController textEditingController=TextEditingController();
  ScrollController controller =  ScrollController();
  ChatUserModel? user;

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if(ref.read(cartVisibleProvider.notifier).state==true){
        ref.read(fabVisibilityProvider.notifier).state=false;
        if(ref.read(containerVisibleProvider)){
          ref.read(containerVisibleProvider.notifier).state=false;
        }
        else{
          ref.read(containerVisibleProvider.notifier).state=false;
        }
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop:() async{
        Get.back();
        if(ref.read(cartVisibleProvider.notifier).state==true){
          ref.read(fabVisibilityProvider.notifier).state=true;
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: ColorConstants.primaryColorDark,
        appBar: AppBar(
            leading: InkWell(
              onTap: () {
                Get.back();
                if(ref.read(cartVisibleProvider.notifier).state==true){
                  ref.read(fabVisibilityProvider.notifier).state=true;
                }
              },
                child: Icon(Icons.arrow_back_ios_new,color: ColorConstants.secondaryColorLight,)),
            backgroundColor: ColorConstants.primaryColorDark,
            centerTitle: false,
            titleSpacing: 0.1,
            title: StreamBuilder(
              stream: FirebaseAuthRepository.getUserInfo(widget.entity),
              builder: (context, snapshot) {
                final data=snapshot.data?.docs;
                final list=data?.map((e) => ChatUserModel.fromJson(e.data())).toList() ?? [];
                return InkWell(
                  onTap: () {
                    Get.to(OtherProfile(userId: list[0].uid.toString(),loginId: list[0].logId.toString()),preventDuplicates: false);
                  },
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl:ApiConstant.BASE_URL+widget.profile.toString(),
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                            errorWidget: (context, url, error) {
                              return Container(
                                color: Colors.grey,
                              );
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(list.isNotEmpty?list[0].name:widget.username,style: GoogleFonts.ptSansCaption(
                              color: ColorConstants.secondaryColorLight,
                              fontSize: 15
                            ),),
                            Text(list.isNotEmpty?
                            list[0].isOnline?"Online":
                            MyDateUtil.getLstMessageTime(context: context, time: list[0].lastActive):MyDateUtil.getLstMessageTime(context: context, time: widget.entity.lastActive),style: GoogleFonts.ptSansCaption(
                                color: Colors.grey,
                                fontSize: 13
                            ))
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },)),
        body: Container(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  child: StreamBuilder(
                      stream: FirebaseAuthRepository.getAllMessages(widget.entity,ref),
                      builder: (context, snapshot) {
                        switch (snapshot.connectionState) {
                          case ConnectionState.waiting:
                          case ConnectionState.none:
                            return Center(child: CircularProgressIndicator(),);
                          case ConnectionState.active:
                          case ConnectionState.done:
                            final data=snapshot.data?.docs;
                            //  list.add(MessageModel(msg: "da myra", toId: "122", read: "read", type: Type.text, fromId: Api.user.uid, sent: "12:00"));
                            // list.add(MessageModel(msg: "entha myra", toId: Api.user.uid, read: "read", type: Type.text, fromId:"122" , sent: "12:05"));

                            list=data?.map((e) => MessageModel.fromJson(e.data())).toList() ?? [];
                            list=list.reversed.toList();



                            return ListView.builder(
                              reverse: true,
                              controller: controller,
                              itemCount: list.length,
                              itemBuilder: (context, index) {
                                return InkWell(
                                  child: MessageCard(entity: list[index]),
                                );
                              },);

                        }



                      }
                  ),

                ),
              ),
              Container(
                // color: ColorConstants.darkGery,
                child: Row(children:  [
                  Expanded(child: Padding(
                    padding: EdgeInsets.only(left: 10,right: 10),
                    child: TextFormField(
                      controller: textEditingController,
                      style: TextStyle(
                          color: ColorConstants.secondaryColorLight),
                      textInputAction: TextInputAction.newline,
                      keyboardType: TextInputType.multiline,
                      maxLength: 100,
                      maxLines: null,
                      decoration: InputDecoration(
                        // label: Text('Description'),
                          hintText: 'Type here ...',
                          hintStyle: GoogleFonts.ptSansCaption(
                              textStyle: TextStyle(
                                color: Colors.grey,
                              )),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 1.5.h, horizontal: 1.8.h),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                                color: Colors.grey,
                                width: .2.h),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3.h),
                            borderSide: BorderSide(
                              color: Colors.grey,
                              width: 0.9,
                            ),
                          ),
                          // border: OutlineInputBorder(
                          //     borderRadius: BorderRadius.circular(10),
                          //     borderSide:
                          //      BorderSide(width: .5, style: BorderStyle.none,color: ColorConstants.appThemeColorRed)),
                          filled: true,
                          fillColor: ColorConstants.primaryColorDark),
                    ),
                  )),
                  Padding(
                    padding: EdgeInsets.only(right: 10,bottom: 20),
                    child: InkWell(
                        onTap: () {
                          if(list.isEmpty){
                            if(textEditingController.text.isNotEmpty){
                              FirebaseAuthRepository.sendFirstMessage(widget.entity, textEditingController.text,Type.text, ref);
                              textEditingController.text='';
                            }
                          }
                          else{
                            if(textEditingController.text.isNotEmpty){
                              FirebaseAuthRepository.sendMessage(widget.entity, textEditingController.text,Type.text,ref);
                              textEditingController.text='';
                            }
                          }

                        },
                        child: CircleAvatar(
                          backgroundColor: ColorConstants.darkGery,
                          child: Icon(Icons.send,color: Color(0xFFB9FF01),),
                        )),
                  )
                ],),
              )
            ],
          ),
        ),
      ),
    );
  }
}
