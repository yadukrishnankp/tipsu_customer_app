import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/chat/state/ChatListBottomSheetState.dart';
import 'package:tipsu_user_app/Presntation/chat/state/ChatUserSearchState.dart';

import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/MyUsers.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../Helper/DateSort.dart';
import '../../../app constant/ColorConstants.dart';
import '../../../app constant/CustomText.dart';
import '../../widgets/MessageText.dart';
import 'ChatScreen.dart';
import 'ChatSearchUserCard.dart';
import 'ChatUserCard.dart';
import 'ChatUserSendCard.dart';

class ChatLisBottomSheet extends StatefulHookConsumerWidget {
  final String postId;
  const ChatLisBottomSheet({required this.postId, Key? key}) : super(key: key);

  @override
  ConsumerState<ChatLisBottomSheet> createState() => _ChatLisBottomSheetState();
}

class _ChatLisBottomSheetState extends ConsumerState<ChatLisBottomSheet> {
  TextEditingController textEditingController=TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(chatListProvider.notifier).getMysUsers();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final searching=useState(false);
    return Container(
      height: searching.value?90.h:60.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(3.h),
              topRight: Radius.circular(3.h)),
          color: ColorConstants.darkGery
      ),
      child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: Container(
            margin: EdgeInsets.only(left: 2.h,right: 2.h,bottom: 1.h,top: 1.h),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorConstants.secondaryColorLight,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)
                )
              ),
              child: Text('Close',style: GoogleFonts.ptSansCaption(
                color: ColorConstants.primaryColorDark
              ),),
              onPressed: () {
                Get.back();
              } ,
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 2.h,bottom: 2.h),
                child: Text("Send To",style: GoogleFonts.ptSansCaption(
                    color: ColorConstants.secondaryColorLight,fontSize: 15.sp
                ),),
              ),
              Container(
                color: ColorConstants.darkGery,
                child: Padding(
                  padding: EdgeInsets.only(left: 2.h, right: 2.h, bottom: 2.h),
                  child: TextFormField(
                      controller: textEditingController,
                      style: TextStyle(fontSize: 15.sp, color: Colors.white),
                      onChanged: (value){
                        if(value.length==0){
                          searching.value=false;
                        }
                        else if(value.length!=0){
                          searching.value=true;
                         WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                           ref.read(chatUserSearchProvider.notifier).searchUsers(value.toString(), ref);
                         });
                        }
                      },
                      decoration: InputDecoration(
                          contentPadding:
                          EdgeInsets.only(top: 0.1.h, bottom: 0.1.h),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.white,
                          ),
                          suffixIcon: searching.value==true ?InkWell(
                            onTap: (){
                              textEditingController.clear();
                              searching.value=false;
                            },
                            child: Icon(
                              Icons.close,
                              color: Colors.white,
                            ),
                          ):SizedBox(),
                          filled: true,
                          // fillColor: Color(0xFF3F3D3D),
                          fillColor: Colors.grey,
                          hintText: "Search Followers/Following...",
                          hintStyle: GoogleFonts.ptSansCaption(
                              color: ColorConstants.lightGrey,
                              fontSize: 12.sp
                          ),

                          // Set border for enabled state (default)
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                             BorderSide(width: 0, color:  ColorConstants.darkGery),
                            borderRadius: BorderRadius.circular(3.h),
                          ),
                          // Set border for focused state
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                             BorderSide(width: 3, color: ColorConstants.darkGery),
                            borderRadius: BorderRadius.circular(3.h),
                          ))),
                ),
              ),
              searching.value?
                  Consumer(builder: (context, ref, child) {
                    final state=ref.watch(chatUserSearchProvider);
                    if(state is ChatUserSearchResults){
                      if(state.entity.response=="Success" && state.entity.searchlist!.length!=0){
                        return Expanded(child: Container(
                          child: ListView.builder(
                            itemCount: state.entity.searchlist!.length,
                            itemBuilder: (context, index) {
                              return ChatSearchUserCard(entity: state.entity.searchlist![index],postId: widget.postId.toString(),);
                            },),
                        ));
                      }
                      else {
                        return Expanded(child: Container(child: Center(
                          child: MessageText(text: state.entity.message.toString(),),
                        ),));
                      }

                    }
                    else if(state is ChatUserSearchInitial || state is ChatUserSearchLoading){
                      return Expanded(child: Container(child: Center(
                        child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
                      ),));
                    }
                    else if(state is ChatUserSearchError){
                      return Expanded(child: Container(child: Center(
                        child: MessageText(text: state.message.toString(),),
                      ),));
                    }
                    return Expanded(child: Container(child: Center(
                      child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
                    ),));
                  },)
             : Expanded(
                child: Container(
                  child:
                  StreamBuilder(
                    stream: FirebaseAuthRepository.getMyUsers(ref),
                    builder: (context, snapshot) {
                      if(snapshot.hasData){
                        if(snapshot.data!.docs.length!=0){
                          List<MyUser> mList=snapshot.data!.docs.map((e) => MyUser.fromJson(e.data())).toList() ??[];
                          final list=DateSort().sort(mList) ?? [];
                          return ListView.builder(
                            itemCount: list.length,
                            itemBuilder: (context, index) {
                              return Container(
                                child: StreamBuilder(
                                  stream: FirebaseAuthRepository.getUserDetails(list[index].id.toString()),
                                  builder: (context, snapshot) {
                                    if(snapshot.hasData && snapshot.data!.docs.length!=0){
                                      final data=snapshot.data?.docs;
                                      final li=data?.map((e) => ChatUserModel.fromJson(e.data())).toList() ?? [];
                                      return    InkWell(
                                        child: ChatUserSendCard(
                                          entity: li[0],
                                          postId: widget.postId.toString(),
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
                    },)
                  // Consumer(
                  //     builder: (context, ref, child) {
                  //       ChatListState state=ref.watch(chatListProvider);
                  //       if(state is  ChatListResults){
                  //         print("hellobottomsheet");
                  //         return ListView.builder(
                  //           itemCount: 1,
                  //           itemBuilder: (context, index) {
                  //           return ChatUserCard(
                  //             entity: state.list[index],
                  //           );
                  //         },);
                  //       }
                  //       else if(state is ChatListLoading || state is ChatListInitial){
                  //         print("hellobottomsheet");
                  //         return Center(
                  //           child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
                  //         );
                  //       }
                  //       else if(state is ChatListError){
                  //         return Center(
                  //           child: MessageText(text:state.message),
                  //         );
                  //       }
                  //       return Center(
                  //         child: CircularProgressIndicator(color: ColorConstants.secondaryColorLight,),
                  //       );
                  //     },),
                ),
              ),
            ],
          )

      ),
    );
  }
}
