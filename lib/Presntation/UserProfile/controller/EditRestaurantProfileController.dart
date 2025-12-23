import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Data/Remote/Repository/UserProfileRepository.dart';
import '../../../Domain/model/get_restaurant_profile_edit_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../Dialog/CustomDialog.dart';
import '../../Dialog/CustomSnackBar.dart';
import '../state/GetRestaurantProfileState.dart';
final profileUrlRestaurantProvider = StateProvider.autoDispose<String>((ref) {
  return "";
});
class EditRestaurantProfileController {
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  GetRestaurantProfileEditEntity? entity;

  UserProfileRepository repository = UserProfileRepository();

  void getProfile(WidgetRef ref, BuildContext context) async {
    try {
      CustomDialog().loadingDialog(context);
      entity = await repository.getRestaurantProfileEdit(ref);
      Navigator.of(context).pop();
      if (entity!.response == "Success") {
        nameController.text = entity!.profiledetails![0].profilename.toString();
        usernameController.text =
            entity!.profiledetails![0].username.toString();
        bioController.text = entity!.profiledetails![0].bio.toString();
        websiteController.text = entity!.profiledetails![0].website.toString();

        // if(entity!.profiledetails![0].dob.toString()=="null"||entity!.profiledetails![0].dob==null){
        //   dobController.text = '';
        // }
        // else{
        //   dobController.text = entity!.profiledetails![0].dob.toString();
        // }
        if (entity!.profiledetails![0].profileContactno.toString() == "null" ||
            entity!.profiledetails![0].profileContactno == null) {
          phoneController.text = '';
        } else {
          phoneController.text =
              entity!.profiledetails![0].profileContactno.toString();
        }

        // if (entity!.profiledetails![0].gender.toString() == "null" ||
        //     entity!.profiledetails![0].gender == null) {
        //   print("hey");
        // } else {
        //   ref.read(genderSelectedProvider.notifier).state =
        //       entity!.profiledetails![0].gender.toString();
        // }

        ref.read(profileUrlRestaurantProvider.notifier).state =
            entity!.profiledetails![0].profileurl.toString();
      }
    } catch (e) {
      print(e.toString());
    }
  }

  void editProfile(WidgetRef ref,BuildContext context) async {

      try {
        CustomDialog().loadingDialog(context);
        ResMessEntity? entity = await repository.editRestaurantProfile(
            ref,
          nameController.text.toString(),
          phoneController.text.toString(),
          bioController.text.toString(),
          usernameController.text.toString(),
          websiteController.text.toString(),
            );
        Navigator.of(context).pop();
        if(entity!.response=="Success"){
          ref.read(getRestaurantProfileProvider.notifier).getUserProfile();
          Navigator.of(context).pop();
            CustomSnackBar().messageSnackBar(context, 'Profile Edited Succefully');


        }
        else if(entity.response=="Error"|| entity.response=="Warning"){
          CustomSnackBar().messageSnackBar(context, entity!.message.toString());
        }
      }
      catch (e) {
        print(e);
        CustomSnackBar().messageSnackBar(context, "Bad Request");
      }


  }
}
