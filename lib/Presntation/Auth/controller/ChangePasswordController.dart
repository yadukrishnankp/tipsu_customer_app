import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AuthRepository.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/Login.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';

class ChangePasswordController {
  AuthRepostory repostory=AuthRepostory();

  void changePassowrd(String password,String email,BuildContext context)async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await repostory.changePassword(email, password);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        CustomDialog().successDialog(context, entity.message.toString(), 'login');
      }
      else if(entity!.response=="Error"||entity.response=="Warning"){
        CustomDialog().messageDialog(context, entity.message.toString());
      }
    }
    catch(e){
      print(e);
    }
  }
  navigateToLogin(){
    Get.offAll(Login());
  }
}