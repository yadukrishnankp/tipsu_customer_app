// import 'package:flutter/material.dart';
//
// import '../../../Domain/model/user_profile_entity.dart';
// import 'ContentScreenUserProfile.dart';
// class TipsuShortUserProfile extends StatefulWidget {
//   final List<UserProfileSelfpostdtl> selfpostdtl;
//   final int index;
//   const TipsuShortUserProfile({Key? key, required this.selfpostdtl, required this.index}) : super(key: key);
//
//   @override
//   State<TipsuShortUserProfile> createState() => _TipsuShortUserProfileState();
// }
//
// class _TipsuShortUserProfileState extends State<TipsuShortUserProfile> {
//
//
//   late List<Widget> _list=[];
//   PageController controller = PageController(
//       initialPage:0
//   );
//   @override
//   void initState() {
//     // TODO: implement initState
//
//     widget.selfpostdtl.forEach((element) {
//       _list.add(ContentScreenUserProfile(entity: element,));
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
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Stack(
//         children: [
//           //We need swiper for every content
//           PageView(
//               controller: controller,
//               scrollDirection: Axis.vertical,
//               children: _list!
//           ),
//
//         ],
//       ),
//     );
//   }
// }
