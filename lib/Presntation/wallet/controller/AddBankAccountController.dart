
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/WalletRepository.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/custom_toast.dart';
import 'package:tipsu_user_app/Presntation/wallet/state/GetBankStautsState.dart';

import '../../../Domain/model/res_mess_entity.dart';

class AddBankAccountController{
WalletRepository walletRepository=WalletRepository();

  addBankAccount(BuildContext context,
      WidgetRef ref,
      String bank,
      String account,
      String ifcs,
      String branch,
      name,
      bool primary)async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await walletRepository.addBank(ref, bank, account, ifcs, branch, name, primary);
      Navigator.of(context).pop();
      if(entity!=null && entity.response=="Success"){
        CustomToast().messageToast("Account Added Successfully");
        ref.read(getBankStatusProvider.notifier).getBank();
        Get.back();
      }
      else if(entity!.response=="Error"|| entity.response=="Warning"){
        CustomToast().messageToast(entity.message.toString());
      }
      else{
        CustomToast().messageToast("Something went wrong");
      }
    }
    catch(e){
      CustomToast().messageToast("Something went wrong");
    }
  }

}