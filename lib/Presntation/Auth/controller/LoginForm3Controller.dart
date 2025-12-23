import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final phoneProvider = StateProvider<TextEditingController>((ref) {
  return TextEditingController();
});
final emailProvider = StateProvider<TextEditingController>((ref) {
  return TextEditingController();
});
class LoginForm3Controller{
  final formGlobalKey = GlobalKey < FormState > ();



}