

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/SearchRepository.dart';
import '../../../Domain/model/chat_user_search_entity.dart';

final chatUserSearchProvider = StateNotifierProvider.autoDispose<ChatListNotifier, ChatUserSearchState>((ref) {
  return ChatListNotifier();
});

abstract class  ChatUserSearchState{}


class ChatUserSearchInitial extends ChatUserSearchState {}

class ChatUserSearchLoading extends ChatUserSearchState {}

class ChatUserSearchError extends ChatUserSearchState {
  final String message;

  ChatUserSearchError({required this.message});
}

class ChatUserSearchResults extends ChatUserSearchState {
  final ChatUserSearchEntity entity;


  ChatUserSearchResults({required this.entity});
}

class ChatListNotifier extends StateNotifier<ChatUserSearchState> {
  ChatUserSearchEntity? entity;
  SearchRepository searchRepository=SearchRepository();
  ChatListNotifier() : super(ChatUserSearchInitial()){

  }

  searchUsers(String key,WidgetRef ref)async{
    state =ChatUserSearchLoading();
    entity=await searchRepository.chatUserSearch(ref, key);
    if(entity!=null){
      state=ChatUserSearchResults(entity: entity!);
    }
    else{
      state=ChatUserSearchError(message: "Something went wrong");
    }
  }


}