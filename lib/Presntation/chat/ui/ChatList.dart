import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/firebase/FirebaseAuthRepository.dart';
import 'package:tipsu_user_app/Helper/DateSort.dart';
import 'package:tipsu_user_app/Presntation/chat/ui/ChatScreen.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../../Domain/model/MyUsers.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../app constant/CustomText.dart';
import '../../widgets/MessageText.dart';
import 'ChatUserCard.dart';

class ChatList extends StatefulHookConsumerWidget {
  const ChatList({Key? key}) : super(key: key);

  @override
  ConsumerState<ChatList> createState() => _ChatListState();
}

class _ChatListState extends ConsumerState<ChatList> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      // appBar: AppBar(
      //   elevation: 0,
      //   backgroundColor: ColorConstants.primaryColorDark,
      //   title: BoldText('Messages'),
      //   centerTitle: true,
      //   automaticallyImplyLeading: false,
      //   leading: InkWell(
      //       onTap: (){
      //         Get.back();
      //       },
      //       child: Icon(Icons.arrow_back_ios_new_rounded, color: ColorConstants.secondaryColorLight)),
      // ),
      body: Container(
        child: StreamBuilder(
          stream: FirebaseAuthRepository.getMyUsers(ref),
          builder: (context, snapshot) {
            if(snapshot.hasData){
              if(snapshot.data!.docs.length!=0){
                List<MyUser> mList=snapshot.data!.docs.map((e) => MyUser.fromJson(e.data())).toList() ??[];
                final list=DateSort().sort(mList) ?? [];
                return ListView.builder(
                  itemCount: list.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                  return Container(
                    child: StreamBuilder(
                      stream: FirebaseAuthRepository.getUserDetails(list[index].id.toString()),
                      builder: (context, snapshot) {
                        if(snapshot.hasData && snapshot.data!.docs.length!=0){
                          final data=snapshot.data?.docs;
                          final li=data?.map((e) => ChatUserModel.fromJson(e.data())).toList() ?? [];
                          return    InkWell(
                            child: ChatUserCard(
                              entity: li[0],
                              lastDate: list[index].lastTime.toString(),
                            ),
                          );
                        }
                        return Container();
                    },),
                  );
                },);
              }
            }
            // switch (snapshot.connectionState) {
            //   case ConnectionState.waiting:
            //   case ConnectionState.none:
            //     return Center(child: CircularProgressIndicator(),);
            //   case ConnectionState.active:
            //   case ConnectionState.done:
            //     if(snapshot.hasData){
            //       if(snapshot.data!.docs.length!=0){
            //         return            StreamBuilder(
            //             stream: FirebaseAuthRepository.getAllUsers(ref,snapshot.data?.docs.map((e) => e.id).toList()??[]),
            //             builder: (context, snapshot) {
            //               switch (snapshot.connectionState) {
            //                 case ConnectionState.waiting:
            //                 case ConnectionState.none:
            //                   return Center(child: CircularProgressIndicator(),);
            //                 case ConnectionState.active:
            //                 case ConnectionState.done:
            //                   final data=snapshot.data?.docs;
            //                   list=data?.map((e) => ChatUserModel.fromJson(e.data())).toList() ?? [];
            //                   return ListView.builder(
            //                     itemCount: list.length,
            //                     itemBuilder: (context, index) {
            //                       return InkWell(
            //                         onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => ChatScreen(entity:list[index]),)),
            //                         child: ChatUserCard(
            //                           entity: list[index],
            //                         ),
            //                       );
            //                     },);
            //
            //               }
            //             }
            //         );
            //       }
            //       else{
            //         return Container(
            //           child: Center(
            //             child: MessageText(text: "No Messages",),
            //           ),
            //         );
            //       }
            //     }
            // }
          return Center(child: CircularProgressIndicator(
            color: ColorConstants.secondaryColorLight,
          ),);
        },),
      ),

    );
  }
}
