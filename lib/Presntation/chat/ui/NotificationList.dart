

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

import '../../widgets/MessageText.dart';
import '../state/NotificationState.dart';
import 'NotificationTile.dart';

class NotificationList extends StatefulHookConsumerWidget {
  const NotificationList({Key? key}) : super(key: key);

  @override
  ConsumerState<NotificationList> createState() => _NotificationListState();
}

class _NotificationListState extends ConsumerState<NotificationList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primaryColorDark,
      body: Consumer(builder: (context, ref, child) {
        final state=ref.watch(getNotificationProvider);
        if(state is NotificationStateResults){
          if(state.entity.response=="Success" && state.entity.notificationlist!.length!=0){
            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: state.entity.notificationlist!.length,
              itemBuilder: (context, index) => NotificcationTile(entity: state.entity.notificationlist![index],),
            );
          }
          else if(state.entity.response=="Warning" || state.entity.response=="Error"){
            return Container(
              child: Center(
                child: MessageText(text:state.entity.message.toString()),
              ),
            );
          }

        }
        else if(state is NotificationStateLoading || state is NotificationStateInitial){
          return Container(
            child: Center(
              child: CircularProgressIndicator(
                color: ColorConstants.secondaryColorLight,
              ),
            ),
          );
        }
        else if(state is NotificationStateError){
          return Container(
            child: Center(
              child: MessageText(text:state.message.toString()),
            ),
          );
        }
        return Container(
          child: Center(
            child: CircularProgressIndicator(
              color: ColorConstants.secondaryColorLight,
            ),
          ),
        );
      },)
    );
  }
}
