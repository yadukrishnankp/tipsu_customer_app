// import 'package:flutter/material.dart';
// import 'package:sizer/sizer.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'package:tipsu_user_app/LogIn/LoginUsername.dart';
// import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';
//
// import 'LoginForm2.dart';
// import 'Loginform3.dart';
//
// class LoginSwipePage extends StatelessWidget {
//   LoginSwipePage({Key? key}) : super(key: key);
//
//   final _controller = PageController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           SizedBox(
//             height: 800,
//             child: PageView(
//               // physics: NeverScrollableScrollPhysics(),
//               controller: _controller,
//               children: [
//                 LoginUsername(),
//                 LoginForm2(),
//                 LoginForm3()],
//             ),
//           ),
//           SizedBox(
//             height: 2.h,
//           ),
//         ],
//       ),
//       // bottomNavigationBar: SmoothPageIndicator(
//       //   controller: _controller,
//       //   count: 4,
//       //   effect: ExpandingDotsEffect(
//       //     activeDotColor: ColorConstants.appThemeColorRed,
//       //     dotColor: Colors.grey,
//       //     dotHeight: 7,
//       //     dotWidth: 7,
//       //   ),
//       // ),
//     );
//   }
// }
