import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:tipsu_user_app/Presntation/AddPost/ui/EditPost.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/LoginScreen.dart';
import 'package:tipsu_user_app/phone_pe_payment.dart';
import 'package:tipsu_user_app/phonepetest.dart';
import 'Config/ConnectivityStatusNotifier.dart';
import 'Presntation/AddPost/ui/ReportPost.dart';
import 'Presntation/AppHome/ui/AppHome.dart';
import 'Presntation/Auth/ui/LoginOrSignup.dart';
import 'Presntation/Cart/ui/OrderDetails.dart';
import 'Presntation/Cart/ui/OrderHistory.dart';
import 'Presntation/Address/Address3.dart';
import 'Presntation/Cart/ui/OrderSuccessPage.dart';
import 'Presntation/OnBoard/ui/SplashScreen.dart';
import 'Presntation/Cart/ui/Cart.dart';
import 'Presntation/UserProfile/ui/other_profile.dart';
import 'Presntation/chat/controller/NotifiactionController.dart';
import 'Presntation/video_player_test.dart';
import 'Presntation/wallet/ui/wallet_screen.dart';
import 'Presntation/widgets/shimmer/HomeFeedShimmer.dart';
import 'app constant/ColorConstants.dart';
import 'app constant/profile.dart';
import 'global providers/DarkmodeProvider.dart';
import 'package:stack_trace/stack_trace.dart' as stack_trace;
import 'package:connection_notifier/connection_notifier.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:google_maps_flutter_android/google_maps_flutter_android.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';

final loadingProvider = StateProvider<bool>((ref) {
  return false;
});

@pragma("vm:entry-point")
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print("Handling a background message: ${message.messageId}");
}

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp,DeviceOrientation.portraitDown]).then((value)async {

    await ConnectionNotifierTools.initialize();


    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', // title//
      description: "",
      importance: Importance.max,
    );
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);


    // FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    // FlutterLocalNotificationsPlugin();
    // flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
    //     AndroidFlutterLocalNotificationsPlugin>()!.requestNotificationsPermission();
    // await showHighPriorityNotification();

    FlutterError.demangleStackTrace = (StackTrace stack) {
      if (stack is stack_trace.Trace) return stack.vmTrace;
      if (stack is stack_trace.Chain) return stack.toTrace().vmTrace;
      return stack;
    };


    // final GoogleMapsFlutterPlatform mapsImplementation =
    //     GoogleMapsFlutterPlatform.instance;
    // if (mapsImplementation is GoogleMapsFlutterAndroid) {
    //   WidgetsFlutterBinding.ensureInitialized();
    //   await mapsImplementation.initializeWithRenderer(AndroidMapRenderer.legacy);
    // }
    runApp(ProviderScope(child: MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
      ),
      builder: (context, child) {
        final mediaQueryData = MediaQuery.of(context);
        // final scale = mediaQueryData.textScaleFactor.clamp(0.8, 0.9);
        return MediaQuery(
          child: child!,
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        );
      },
      // themeMode: ThemeMode.dark,
      home: AppHome(),

    )));


  });




Future<void> showHighPriorityNotification() async {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
  AndroidNotificationDetails(
      'high_priority_channel', // channel ID
      'High Priority Channel', // channel name
      // 'High-priority notifications', // channel description
      importance: Importance.high,
      priority: Priority.high,
      channelDescription: "High-priority notifications"
  );

  const NotificationDetails platformChannelSpecifics =
  NotificationDetails(android: androidPlatformChannelSpecifics);

  await flutterLocalNotificationsPlugin.show(
    0, // notification ID
    'High-Priority Notification',
    'This is a high-priority notification',
    platformChannelSpecifics,
    payload: 'item x',
  );
}
}





