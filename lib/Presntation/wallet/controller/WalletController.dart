
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/custom_toast.dart';

import '../../../Data/Remote/Repository/WalletRepository.dart';
import '../../../Domain/model/get_wallet_entity.dart';

class WalletController{

  GetWalletEntity? walletEntity;
  WalletRepository repository = WalletRepository();
  ResMessEntity? resMessEntity;

  requestPay(BuildContext context,WidgetRef ref,String amount)async{
    try{
      CustomDialog().loadingDialog(context);
      resMessEntity= await repository.requestPay(ref, amount);
      Navigator.of(context).pop();
      if(resMessEntity!=null){
        if(resMessEntity!.response=="Success"){
          CustomToast().messageToast("Pay out request send successfully");
        }
        else if(resMessEntity!.response=="Error"|| resMessEntity!.response=="Warning"){
          CustomToast().messageToast(resMessEntity!.message.toString());
        }
      }
    }
    catch(e){

    }
  }
  getWallet(BuildContext context,WidgetRef ref) async {
    try{
      CustomDialog().loadingDialog(context);
      walletEntity = await repository.getWalletAmount(ref);
      Navigator.of(context).pop();
      if (walletEntity != null) {
        if(walletEntity!.response=="Success" && walletEntity!.wallet!.length!=0){
          requestPay(context, ref, walletEntity!.wallet![0].amount.toString());
        }
      }
      else{
        CustomToast().messageToast("Not enough balance");

      }
    }
    catch(e){

    }
  }


}