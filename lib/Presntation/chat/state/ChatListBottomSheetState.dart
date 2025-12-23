

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Data/Remote/firebase/FirebaseAuthRepository.dart';
import 'package:tipsu_user_app/Domain/model/chat_user.dart';


final chatListProvider = StateNotifierProvider.autoDispose<ChatListNotifier, ChatListState>((ref) {
  return ChatListNotifier(ref: ref);
});

abstract class ChatListState{}


class ChatListInitial extends ChatListState {}

class ChatListLoading extends ChatListState {}

class ChatListError extends ChatListState {
  final String message;

  ChatListError({required this.message});
}

class ChatListResults extends ChatListState {
  final List<ChatUserModel> list;


  ChatListResults({required this.list});
}

class ChatListNotifier extends StateNotifier<ChatListState> {
   List<ChatUserModel> list=[];
   List<String> myUserList=[];
   final Ref ref;
  ChatListNotifier({required this.ref}) : super(ChatListInitial()){
    getMysUsers();
  }

  getMysUsers()async{
    print("myusers"+myUserList.length.toString());
    state =ChatListLoading();
   myUserList=await FirebaseAuthRepository.getMyUserList(ref);
   print("myusers"+myUserList.toString());
   if(myUserList.isNotEmpty){
     list=await FirebaseAuthRepository.getAllUsersList(ref, myUserList);
     if(list.isNotEmpty){
       print("userslist"+list.length.toString());
       state =ChatListResults(list: list);
     }
   }
   else{
     state=ChatListError(message: "No Connections");
   }
  }


}