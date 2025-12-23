import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Presntation/Auth/state/AuthRegState.dart';
import 'package:intl/intl.dart';
import 'package:tipsu_user_app/app%20constant/ColorConstants.dart';

final genderProvider = StateProvider<String>((ref) {
  return '';
});
final DOBProvider = StateProvider<TextEditingController>((ref) {
  return TextEditingController();
});


class LoginForm2Controller{
  final List genderList=["Male",'Female'];

  String genderSelected='';
  TextEditingController dobController=TextEditingController();
  final formGlobalKey = GlobalKey < FormState > ();
  SetGender(String value,WidgetRef ref){
    ref.read(genderProvider.notifier).state=value;
  }

  DatePick(BuildContext context,WidgetRef ref)async{
    DateTime selectedDate = (await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2021),
      lastDate: DateTime(2055),
      builder: (context, child) {
        return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: ColorConstants.appThemeColorRed, // <-- SEE HERE
                onPrimary: Colors.white, // <-- SEE HERE
                onSurface: Colors.black, // <-- SEE HERE
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red, // button text color
                ),
              ),
            ),
            child: child!);
      },

    ))!;
    String? date =
    selectedDate.toString();
    final DateFormat formatter =
    DateFormat('dd-MM-yyyy');
    String formattedDate=formatter.format(selectedDate);
    ref.read(DOBProvider.notifier).state.text=formattedDate;
  }

}