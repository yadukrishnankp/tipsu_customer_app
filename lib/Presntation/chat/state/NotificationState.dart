

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/NotificationRepository.dart';
import '../../../Domain/model/get_notification_entity.dart';

final getNotificationProvider = StateNotifierProvider.autoDispose<NotificationNotifier,NotificationState >((ref) {
  return NotificationNotifier(ref: ref);
});

abstract class NotificationState {}

class NotificationStateLoading extends NotificationState{}

class NotificationStateInitial extends NotificationState{}

class NotificationStateError extends NotificationState{
  final String message;

  NotificationStateError({required this.message});
}

class NotificationStateResults extends NotificationState{
  final GetNotificationEntity entity;

  NotificationStateResults({required this.entity});
}

class NotificationNotifier extends StateNotifier<NotificationState> {
  final Ref ref;
  GetNotificationEntity? entity;
  NotificationRepo notificationRepo =NotificationRepo();
  NotificationNotifier({required this.ref}) : super(NotificationStateInitial()){
    getNotification();
  }

  getNotification()async{
    try{
      state=NotificationStateLoading();
      entity=await notificationRepo.getNotifiaction(ref);
      if(entity!=null){
        state=NotificationStateResults(entity: entity!);
      }
      else{
        state=NotificationStateError(message: "Something went wrong");
      }
    }
    catch(e){
      print(e.toString());
    }
  }


}