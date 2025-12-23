// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class DarkModeNotifier extends StateNotifier<bool>{
//   late SharedPreferences prefs;
//
//   Future _inIt()async{
//     prefs =await SharedPreferences.getInstance();
//     var darkMode=prefs.getBool("darkMode");
//     state=darkMode ?? false;
//
//   }
//   DarkModeNotifier():super(false){
//     _inIt();
//   }
//   void toggle(){
//     state=!state;
//     prefs.setBool("darkModel", state);
//   }
//
// }
//
// final darkModeProvider=StateNotifierProvider<DarkModeNotifier,bool>((ref) => DarkModeNotifier());