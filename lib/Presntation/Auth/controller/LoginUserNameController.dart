import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final nameProvider = StateProvider<TextEditingController>((ref) {

  return TextEditingController();
});
final userNameProvider = StateProvider<TextEditingController>((ref) {
  return TextEditingController();
});

final GlobalkeyProvider = StateProvider<GlobalKey>((ref) {
  return GlobalKey < FormState > ();
});


class LoginUserNameController{

  final formGlobalKey = GlobalKey < FormState > ();




}