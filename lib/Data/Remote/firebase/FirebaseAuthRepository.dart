
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';

import '../../../Domain/model/NotificationCountModel.dart';
import '../../../Domain/model/chat_user.dart';
import '../../../Domain/model/user_auth_entity.dart';
import '../../../Domain/model/message.dart';
import 'package:http/http.dart' as http;


class FirebaseAuthRepository{

  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static FirebaseMessaging fMessaging = FirebaseMessaging.instance;
  static FirebaseAuth auth = FirebaseAuth.instance;


  static late ChatUserModel me;
    Future<bool> userExist(WidgetRef ref) async {
   String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    return (await firestore.collection("users").doc(loginId).get()).exists;
  }

 static Future<bool> userAddChatUser(WidgetRef ref,String id) async {

    String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    final data= await firestore.collection("users").where("id",isEqualTo: id).get();
    if(data.docs.isNotEmpty && data.docs.first.id != loginId){
      firestore.collection("users").doc(loginId).collection("my_users").doc(data.docs.first.id).set({
        "id":data.docs.first.id.toString(),
        "last_message": DateTime.now().microsecondsSinceEpoch.toString()
      });
      return true;
    }
    else{
      return false;
    }
  }

  static Future<void> addNotificationDoc(WidgetRef ref,)async{
    String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    firestore.collection("users").doc(loginId).collection("notification").doc(loginId).set({
      "id":loginId,
      "count":0
    });
  }
  static Future<void> updateNotificationDoc(WidgetRef ref,int count,String loginId)async{
    firestore.collection("users").doc(loginId).collection("notification").doc(loginId).update({
      "id":loginId,
      "count":count
    });
  }

  static Future<NotificationCountModel?> getNotification(WidgetRef ref,String loginId)async{
    String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    var doc=await firestore.collection("users").doc(loginId).collection("notification").doc(loginId).get();
    if(doc.data()!.isNotEmpty){
      return NotificationCountModel.fromJson(doc.data()!);
    }
  }

  static Future<bool> notificationExist(WidgetRef ref,String userlogId)async{
    return (await firestore.collection("users").doc(userlogId).collection("notification").doc(userlogId).get()).exists;
  }
 static Future<bool> userChatExist(WidgetRef ref,String userLogId) async {
    String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    return (await firestore.collection("users").doc(loginId).collection("my_users").doc(userLogId).get()).exists;
  }

  static Future<ChatUserModel?> getUser(String id)async{
      print("getuser");
    var doc=await firestore.collection("users").doc(id).get();
    if(doc.data()!.isNotEmpty){
      print("firebaseuserdata"+doc.data().toString());
     return ChatUserModel.fromJson(doc.data()!);
    }

  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getNotificationCount(WidgetRef ref) {
    String ? loginId=   ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    return firestore
        .collection("users")
        .doc(loginId)
        .collection("notification")
        .snapshots();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getMyUsers(WidgetRef ref) {
    String ? loginId=   ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    return firestore
        .collection("users")
        .doc(loginId)
        .collection("my_users")
        .snapshots();
  }

  static Future< List<String>>getMyUserList(Ref ref)async{
      List<String> list=[];
    String ? loginId=   ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    var data=await firestore.collection("users").doc(loginId).collection("my_users").get();
    if(data.docs.isNotEmpty){
      list=data.docs.map((e) => e.id).toList();
      return list;
    }
    else{
      return [];
    }
  }

  static Future<List<ChatUserModel>> getAllUsersList(Ref ref,List<String> listuser)async{
      List<ChatUserModel> list=[];
      var data=await firestore.collection("users")
          .where("id",whereIn: listuser)
          .get();
      if(data.docs.isNotEmpty){
        list=await data.docs.map((e) => ChatUserModel.fromJson(e.data())).toList();
        return list;
      }
      else{
        return [];
      }

  }
  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllUsers(WidgetRef ref,List<String > list) {
    String ? loginId=   ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    list=list.reversed.toList();
    print("listchat"+list.toString());
    return firestore
        .collection("users")
        .where("id", whereIn:list)
        .snapshots();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllMessages(
      ChatUserModel chatUser,WidgetRef ref) {
    return firestore
        .collection("chats/${getConversationId(chatUser.id,ref)}/messages")
        .snapshots();
  }

  static String getConversationId(String id,WidgetRef ref) => ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString().hashCode <= id.hashCode
      ? '${ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()}_$id'
      : '${id}_${ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString()}';


    static Future<void>sendFirstMessage(ChatUserModel chatUserModel,String message,Type type,WidgetRef ref)async{
      String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      await firestore.collection("users")
          .doc(chatUserModel.id)
          .collection("my_users")
          .doc(loginId).set({
        "id":loginId.toString(),
        "last_message": DateTime.now().microsecondsSinceEpoch.toString()
      }).then((value) => sendMessage(chatUserModel, message,type, ref));
    }

  static Future<void> sendMessage(
      ChatUserModel chatUserModel, String message,Type type,WidgetRef widgetRef) async {
    print("oknotchatuser");
    final time = DateTime.now().microsecondsSinceEpoch.toString();
  String ? loginId= await  widgetRef.read(userDataProvider.notifier).state.logindetails!.loginId;
  final MessageModel messageModel = MessageModel(
        msg: message,
        toId: chatUserModel.id,
        read: "",
        type: type,
        fromId: loginId.toString(),
        sent: time.toString());
    final ref = firestore
        .collection("chats/${getConversationId(chatUserModel.id,widgetRef)}/messages");
   await firestore.collection("users").doc(loginId).collection("my_users").doc(chatUserModel.id)
        .update({
      "last_message":DateTime.now().microsecondsSinceEpoch.toString()
    });
    await firestore.collection("users").doc(chatUserModel.id).collection("my_users").doc(loginId)
        .update({
      "last_message":DateTime.now().microsecondsSinceEpoch.toString()
    });
    String from=widgetRef.read(userDataProvider.notifier).state.logindetails!.username.toString();
    String title="Message from ${from.toString()}";
    await ref.doc(time).set(messageModel.toJson()).then((value) => sendPushNotification(chatUserModel, message,widgetRef,title));
  }

  //chats (collection) --> conversation_is (doc) --> message(collectioon) --> doc("message")

  static Future<void> updateMessageReadStatus(MessageModel messageModel,WidgetRef ref) async {
    firestore
        .collection("chats/${getConversationId(messageModel.fromId,ref)}/messages")
        .doc(messageModel.sent)
        .update({"read": DateTime.fromMicrosecondsSinceEpoch.toString()});
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getLastMeaasge(
      ChatUserModel chatUser,WidgetRef ref) {
    return firestore
        .collection("chats/${getConversationId(chatUser.id,ref)}/messages")
        .orderBy("sent", descending: true)
        .limit(1)
        .snapshots();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getUserInfo(
      ChatUserModel chatUserModel) {
    return firestore
        .collection("users")
        .where("id", isEqualTo: chatUserModel.id)
        .snapshots();
  }
  static Stream<QuerySnapshot<Map<String, dynamic>>> getUserDetails(
      String id) {
    return firestore
        .collection("users")
        .where("id", isEqualTo: id)
        .snapshots();
  }

  static Future<void> createUser(WidgetRef ref) async {
     UserAuthEntity entity=ref.read(userDataProvider.notifier).state;
    final time = DateTime.now().microsecondsSinceEpoch.toString();
    final chatUser = ChatUserModel(
        image: ApiConstant.BASE_URL+entity.logindetails!.username.toString(),
        about: "Here iam using Tipsu",
        name: entity.logindetails!.username.toString(),
        createdAt: time,
        isOnline: false,
        id: entity.logindetails!.loginId.toString(),
        lastActive: time,
        pushToken: "pushToken",
        email: entity.logindetails!.loginId.toString(),
        logId: entity.logindetails!.loginId.toString(),
        uid: entity.logindetails!.profileid.toString(),
        userName: entity.logindetails!.username.toString());
    return await firestore
        .collection("users")
        .doc(entity.logindetails!.loginId.toString())
        .set(chatUser.toJson());
  }


  static Future<void> getSelfUserInfo(WidgetRef ref) async {
    String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    firestore.collection("users").doc(loginId).get().then((user) async {
      if (user.exists) {
        me = ChatUserModel.fromJson(user.data()!);
      } else {
        await createUser(ref).then((value) => getSelfUserInfo(ref));
      }
    });
  }

  static Future<void> getFirebaseMessagingToken(WidgetRef ref) async {
    await fMessaging.requestPermission();

    fMessaging.getToken().then((t) async {
      log("message $t");
      if (t != null) {
        log("push token $t");
        await updateActiveStatusFirst(true, t,ref);
        getSelfUserInfo(ref);
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('Got a message whilst in the foreground!');
      log('Message data: ${message.data}');

      if (message.notification != null) {
        log('Message also contained a notification: ${message.notification}');
      }
    });


  }


  static Future<void> updateActiveStatus(bool isOnline,WidgetRef ref) async {
    String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    firestore.collection("users").doc(loginId).update({
      "is_online": isOnline,
      "last_active": DateTime.now().microsecondsSinceEpoch.toString(),
      "push_token": me.pushToken
    });
  }

  static Future<void> updateActiveStatusFirst(
      bool isOnline, String token,WidgetRef ref) async {
    String ? loginId= await  ref.read(userDataProvider.notifier).state.logindetails!.loginId;
    firestore.collection("users").doc(loginId).update({
      "is_online": isOnline,
      "last_active": DateTime.now().microsecondsSinceEpoch.toString(),
      "push_token": token
    });
  }

  static Future<void> sendPushNotification(
      ChatUserModel chatUserModel, String message,WidgetRef ref,String title) async {
    try {

      String from=ref.read(userDataProvider.notifier).state.logindetails!.username.toString();
      final body = {
        "to": chatUserModel.pushToken,
        "notification": {
          "title":title,
          "body": message,
          "android_channel_id":"Chat"
        },
        "data": {
          "data" : "",
        }
      };
      var response =
      await http.post(Uri.parse("https://fcm.googleapis.com/fcm/send"),
          headers: {
            HttpHeaders.contentTypeHeader: 'application/json',
            HttpHeaders.authorizationHeader:
            "key=AAAAmTXMpRc:APA91bGEagYpyZSxxr3oFDM8fu1PtgEB9iQRujnEbdqvGbkeFc7uqtWdj0FeFPsnX5fzu639neOqhUNxzI1qzvspt9aFenZOnTn3ogGMAEd_uaLobA8BCXj7wz9CAvT2P0RMbTTjXDPN"
          },
          body: jsonEncode(body));
      NotificationCountModel? model=await getNotification(ref, chatUserModel.logId.toString());
      if(model!=null){
        int c=model.count;
        c=c+1;
        updateNotificationDoc(ref, c,chatUserModel.logId.toString());
      }
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');
      print(body.toString());
    } catch (e) {
      log(e.toString());
    }
  }
}