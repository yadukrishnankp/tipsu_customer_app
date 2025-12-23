import 'dart:developer';
import 'package:connection_notifier/connection_notifier.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tipsu_user_app/Helper/notofication_service.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/GetCartState.dart';
import 'package:tipsu_user_app/Presntation/Cart/ui/cart_copy.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../../Helper/MathHelper.dart';
import '../../../app constant/ColorConstants.dart';
import '../../OnBoard/ui/SplashScreen.dart';
import '../../chat/controller/NotifiactionController.dart';
import '../../chat/ui/Notification.dart';

final fabVisibilityProvider = StateProvider<bool>((ref) {
  return false;
});
final containerVisibleProvider = StateProvider<bool>((ref) {
  return false;
});
final cartVisibleProvider = StateProvider<bool>((ref) {
  return false;
});
final fabPositionProvider = StateProvider<Offset>((ref) {
  return Offset(284, 679);
});

final notificationCountProvider = StateProvider<int>((ref) {
  return 0;
});


class AppHome extends StatefulHookConsumerWidget {
  const AppHome({Key? key}) : super(key: key);

  @override
  ConsumerState<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends ConsumerState<AppHome> with SingleTickerProviderStateMixin{
  Offset position = Offset(284, 679);
  double prevScale = 1;
  double scale = 1;
  bool isContainerVisible=false;
  bool isShow=false;
  late AnimationController _controller;
  NotificationService notificationService=NotificationService();
  void updateScale(double zoom) => setState(() => scale = prevScale * zoom);
  void commitScale() => setState(() => prevScale = scale);
  void updatePosition(Offset newPosition) =>
       ref.read(fabPositionProvider.notifier).state = newPosition;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    notificationService.requestPermission();
    notificationService.firebaseInit(context);
    notificationService.getDeviceToken().then((value) => print("token"+value.toString()));
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
      final permitted = await Permission.mediaLibrary.request().isGranted;
    });
    super.initState();



    // WidgetsBinding.instance.addPostFrameCallback((timeStamp)async {
    //   FirebaseMessaging messaging = FirebaseMessaging.instance;
    //
    //   NotificationSettings settings = await messaging.requestPermission(
    //     alert: true,
    //     announcement: false,
    //     badge: true,
    //     carPlay: false,
    //     criticalAlert: false,
    //     provisional: false,
    //     sound: true,
    //   );
    //   print('User granted permission: ${settings.authorizationStatus}');
    //
    // });
    // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    //  print( NotificationController.instance.count.toString());
    //   print('Got a message whilst in the foreground!');
    //   print('Message data: ${message.data}');
    //  NotificationController.instance.countIncrement(1);
    //  print(  NotificationController.instance.count.toString());
    //
    //  // ref.read(notificationCountProvider.notifier).state=ref.read(notificationCountProvider.notifier).state+1;
    //   if (message.notification != null) {
    //     print('Message also contained a notification: ${message.notification}');
    //   }
    // });
    //
    // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    //   Get.to(Notifications());
    //    print("open message");
    //  });

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggleVisibility() {
    setState(() {
      // print("itemPos"+position.dx.toString()+","+position.dy.toString());
      ref.read(containerVisibleProvider.notifier).state =  !ref.watch(containerVisibleProvider);
      isContainerVisible = !isContainerVisible;

      if (ref.watch(containerVisibleProvider)) {

        _controller.forward();



      } else {
        setState(() {
          isShow=false;
        });

        _controller.reverse();


      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return Container(
        child: Scaffold(
          resizeToAvoidBottomInset:false,
          body: Container(
            child: Stack(
              children: [
                Container(
                    height: 100.h,
                    child: MyApp()),
                Visibility(
                  visible: ref.watch(fabVisibilityProvider),
                    child: _dragWidget()),
                Positioned(
                  // left:(isContainerVisible==true && position.dx<150.0)?0: position.dx,
                    top: ref.watch(fabPositionProvider).dy,
                    child: _ExpandeWidget()),

              ],
            ),
          ),
        ),
      );
    }
    );
  }

  _dragWidget(){
    return Positioned(
      left:ref.watch(containerVisibleProvider)==true?0: ref.watch(fabPositionProvider).dx,
      top: ref.watch(fabPositionProvider).dy,
      child:ref.watch(containerVisibleProvider)==true?SizedBox():Draggable(
        maxSimultaneousDrags: 1,
        feedback:  _customFab(),
        childWhenDragging: Opacity(
          opacity: .3,
          child: _customFab(),
        ),
        onDragEnd: (details) => updatePosition(details.offset),
        child: Transform.scale(
          scale: scale,
          child: _customFab(),
        ),
      ),
    );
  }

  _customFab(){
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          toggleVisibility();
        },
        child: Container(
          height: 8.h,width: 8.h,
          child: Icon(Icons.shopping_bag_sharp,color: ColorConstants.secondaryColorLight,),
          decoration: BoxDecoration(
              color:  ColorConstants.darkGery,
              borderRadius: BorderRadius.circular(3.h)
          ),
        ),
      ),
    );
  }



  _ExpandeWidget(){
    return AnimatedContainer(
      curve: Curves.ease,
      alignment: ref.watch(containerVisibleProvider) ? Alignment.center : Alignment.topLeft,
      duration: Duration(milliseconds: 500),
      width: ref.watch(containerVisibleProvider) ? 100.w : 0,
      height: 9.h,
      onEnd: () {

        setState(() {
          if(ref.watch(containerVisibleProvider)){
            isShow=true;
          }
          else{

          }
        });

      },



      child: Padding(
        padding: EdgeInsets.only(left: 2.h,right: 2.h),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3.h),
            color:  ColorConstants.darkGery,
          ),
          child: Center(
            child: Container(
              child: Row(
                children: [
                  Expanded(flex:1,child: InkWell(
                    onTap: () => toggleVisibility(),
                      child: Container(child:ref.watch(containerVisibleProvider)==true? Icon(Icons.close,color: Colors.grey,):SizedBox(),))),
                  Expanded(flex:4,child: Container(child:isShow==true? Consumer(builder: (context, ref, child) {
                    GetCartState state=ref.watch(getcartProvider);
                        if(state is GetCartResults){
                          print("inCartContainer");
                          if(((state.entity.response=="Success")||(state.entity.response=="Error"))&& state.entity.cartlist!.length!=0){
                            String product="";
                            double subTotal=0;
                            int count=0;
                            state.entity.cartlist!.forEach((element) {
                              product=element.foodname.toString()+",";
                              double total = double.parse(MathHelper().getPercentageAmount(double.parse(element.price.toString()), ref)) *
                                  double.parse(element.qty.toString());
                              double adTotal=0.0;
                              count=count+int.parse(element.qty.toString());
                              if(element.addonstotal!=null || element.addonstotal.toString()!='null'){
                                adTotal=double.parse(element.addonstotal.toString());
                              }
                              subTotal = subTotal + total+adTotal;
                            });
                            return ListTile(
                              title: Row(
                                children: [
                                  Icon(Icons.restaurant_menu,color: ColorConstants.secondaryColorLight,),
                                  SizedBox(width: 5,),
                                  Text(state.entity.restaurantdetails![0].profilename.toString(),
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.ptSansCaption(
                                        color: ColorConstants.secondaryColorLight
                                    ),),
                                ],
                              ),

                              subtitle: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("No items : ${count.toString()}",style: GoogleFonts.ptSansCaption(
                                      color: ColorConstants.secondaryColorLight
                                  ),),
                                  Text("Total : ${subTotal.toString()}",style: GoogleFonts.ptSansCaption(
                                      color: ColorConstants.secondaryColorLight
                                  ),),
                                ],
                              ),
                            );
                          }
                          else{
                            return SizedBox();
                          }
                        }
                        else if(state is  GetCartError || state is GetCartInitial || state is GetCartLoading){
                          return SizedBox();
                        }
                        return SizedBox();
                  },)
                      :SizedBox(),)),
                  Expanded(flex:1,child: InkWell(
                    onTap: () {
                      Get.to(CartCopy());
                    },
                      child: Container(child: ref.watch(containerVisibleProvider)==true?Icon(Icons.shopping_bag,color: ColorConstants.secondaryColorLight,):SizedBox()))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class MyApp extends ConsumerWidget {
  MyApp({super.key});


  static GlobalKey<NavigatorState> navKey = GlobalKey();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {


    return Sizer(builder: (context, orientation, deviceType) {
      return ConnectionNotifier(
          alignment: AlignmentDirectional.topCenter,
          disconnectedText: "No Internet Connection",
          child: GetMaterialApp(
            // navigatorKey: navKey,
              title: 'TIPSU',
              // theme: ThemeData(
              //   // primarySwatch: MaterialColor(MaterialColors),
              // ),
              // darkTheme: ThemeData.dark(),
              // themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
              home: SplashScreen()

          ));
    });
  }
}
