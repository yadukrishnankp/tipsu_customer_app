import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/AddPostRepository.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';
import 'package:tipsu_user_app/Presntation/Dialog/custom_toast.dart';

import '../../Dialog/CustomDialog.dart';

class EditPostController{
  AddPostRepository addPostRepository=AddPostRepository();
 Future<bool?> editPost(String postId,String title,String description,WidgetRef ref,BuildContext context)async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity?  entity=await addPostRepository.editPost(postId, title, description, ref);
      Get.back();
      if(entity!=null && entity.response=="Success"){
        CustomToast().messageToast("Post Edited Successfully");
        return true;
      }
      else if((entity!=null && entity.response=="Error")||(entity!=null && entity.response=="Warning")){
        CustomToast().messageToast(entity.message.toString());
        return false;
      }
      else{
        return false;
      }
    }
    catch(e){
      print(e);
    }
  }
}