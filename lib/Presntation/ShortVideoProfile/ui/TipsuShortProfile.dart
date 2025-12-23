// import 'package:card_swiper/card_swiper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
//
// import '../../../Domain/model/get_restaurant_profile_entity.dart';
// import 'ContentScreenProfile.dart';
// class TipsuShortProfile extends StatefulWidget {
//   final List<GetRestaurantProfileSelfpostdtl> selfpostdtl;
//   final int index;
//    TipsuShortProfile({required this.index, Key? key, required this.selfpostdtl}) : super(key: key);
//
//   @override
//   State<TipsuShortProfile> createState() => _TipsuShortProfileState();
// }
//
// class _TipsuShortProfileState extends State<TipsuShortProfile> {
//   SwiperController swiperController=SwiperController();
//   late List<Widget> _list=[];
//   PageController controller = PageController(
//       initialPage:0
//   );
//   @override
//   void initState() {
//     // TODO: implement initState
//     swiperController.move(widget.index);
//     widget.selfpostdtl.forEach((element) {
//       _list.add(ContentScreenProfile(entity: element,));
//     });
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if(controller.hasClients){
//         controller.jumpToPage(widget.index);
//       }
//
//     });
//
//
//
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Container(
//       child: Stack(
//         children: [
//           //We need swiper for every content
//           PageView(
//             controller: controller,
//             scrollDirection: Axis.vertical,
//             children: _list!
//           ),
//           // Swiper(
//           //   controller: swiperController,
//           //   itemBuilder: (BuildContext context, int index) {
//           //     print("indexnumber" + index.toString());
//           //     return ContentScreenProfile(
//           //       entity: widget.selfpostdtl[index],
//           //     );
//           //   },
//           //   itemCount: widget.selfpostdtl.length,
//           //   scrollDirection: Axis.vertical,
//           //   loop: false,
//           //
//           // ),
//           // Padding(
//           //   padding: const EdgeInsets.all(8.0),
//           //   child: Row(
//           //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //     children: [
//           //       Text(
//           //         'Tipsu Shorts',
//           //         style: TextStyle(
//           //           fontSize: 22,
//           //           fontWeight: FontWeight.w600,
//           //         ),
//           //       ),
//           //       Icon(Icons.camera_alt),
//           //     ],
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }
