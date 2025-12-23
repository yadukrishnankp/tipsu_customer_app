// import 'package:flutter/material.dart';
//
// import '../../../Domain/model/get_food_single_entity.dart';
// import 'ContentScreenProductSingle.dart';
// class TipsuShortProductSingle extends StatefulWidget {
//   final List<GetFoodSingleSelfpostdtl> selfpostdtl;
//   final int index;
//   const TipsuShortProductSingle({Key? key, required this.selfpostdtl, required this.index}) : super(key: key);
//
//   @override
//   State<TipsuShortProductSingle> createState() => _TipsuShortProductSingleState();
// }
//
// class _TipsuShortProductSingleState extends State<TipsuShortProductSingle> {
//   late List<Widget> _list=[];
//   PageController controller = PageController(
//       initialPage:0
//   );
//   @override
//   void initState() {
//     // TODO: implement initState
//
//     widget.selfpostdtl.forEach((element) {
//       _list.add(ContentScreenProductSingle(entity: element,));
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
