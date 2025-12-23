import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/UserProfile/state/GetUserProfileState.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/profile_details_entity.dart';
import '../../../Domain/model/user_profile_entity.dart';
import '../../../app constant/ColorConstants.dart';

final genderSelectedProvider = StateProvider.autoDispose<String>((ref) {
  return "";
});
final profileUrlProvider = StateProvider.autoDispose<String>((ref) {
  return "";
});


class EditProfileController {
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  String genderSelected = '';


  ProfileDetailsEntity? entity;
  UserProfileRepository repository = UserProfileRepository();

  void getProfile(WidgetRef ref, BuildContext context) async {
    try {
      CustomDialog().loadingDialog(context);
      entity = await repository.getUserProfileEdit(ref);
      Navigator.of(context).pop();
      if (entity!.response == "Success") {
        nameController.text = entity!.profiledetails![0].name.toString();
        usernameController.text =
            entity!.profiledetails![0].username.toString();
        bioController.text = entity!.profiledetails![0].bio.toString();
        emailController.text = entity!.profiledetails![0].email.toString();
        phoneController.text = entity!.profiledetails![0].phone.toString();

        if(entity!.profiledetails![0].dob.toString()=="null"||entity!.profiledetails![0].dob==null){
          dobController.text = '';
        }
        else{
          dobController.text = entity!.profiledetails![0].dob.toString();
        }
        if(entity!.profiledetails![0].phone.toString()=="null"||entity!.profiledetails![0].phone==null){
          phoneController.text = '';
        }
        else{
          phoneController.text = entity!.profiledetails![0].phone.toString();
        }


        if(entity!.profiledetails![0].gender.toString()=="null"||entity!.profiledetails![0].gender==null){
          print("hey");

        }
        else{
          ref
              .read(genderSelectedProvider.notifier)
              .state = entity!.profiledetails![0].gender.toString();
        }

        ref
            .read(profileUrlProvider.notifier)
            .state = entity!.profiledetails![0].profileurl.toString();
      }
    }
    catch (e) {
      print(e.toString());
    }
  }

  void editProfile(WidgetRef ref,BuildContext context) async {

      try {
        CustomDialog().loadingDialog(context);
        ResMessEntity? entity = await repository.editUserProfile(
            ref,
            emailController.text.toString(),
            nameController.text.toString(),
            ref.read(genderSelectedProvider.notifier).state.toString(),
            dobController.text.toString(),
            phoneController.text.toString(),
            bioController.text.toString(),
            usernameController.text.toString());
        Navigator.of(context).pop();
        if(entity!.response=="Success"){
          ref.read(getUserProfileProvider.notifier).getUserProfile();
          CustomDialog().successDialog(context, 'Profile Edited Successfully', 'back');
          // Navigator.of(context).pop();
          // if(context!=null){
          //   CustomSnackBar().messageSnackBar(context, 'Profile Edited Succefully');
          // }
        }
        else if(entity.response=="Error"|| entity.response=="Warning"){
          CustomDialog().messageDialog(context, entity!.message.toString());
          // CustomSnackBar().messageSnackBar(context, entity!.message.toString());
        }
      }
      catch (e) {
        print(e);
        // CustomSnackBar().messageSnackBar(context, "Bad Request");
      }


  }

  DatePick(BuildContext context,WidgetRef ref)async{
    DateTime selectedDate = (await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: ColorConstants.primaryColorDark, // <-- SEE HERE
                onPrimary: Colors.white, // <-- SEE HERE
                onSurface: Colors.black, // <-- SEE HERE
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: ColorConstants.primaryColorDark, // button text color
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
    dobController.text=formattedDate;
  }
}