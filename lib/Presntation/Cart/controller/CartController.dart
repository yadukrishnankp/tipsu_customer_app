import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tipsu_user_app/Data/Local/SharedPreferenceUser.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/CartRepository.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomSnackBar.dart';
import 'package:tipsu_user_app/Presntation/GoogleMap/controller/ViewAddressController.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/HomePage.dart';

import '../../AppHome/ui/AppHome.dart';
import '../state/GetCartState.dart';
import '../ui/OrderSuccessPage.dart';

final paymentTypeProvider = StateProvider<String>((ref) {
  return "Online Payment";
});


class CartController{
  CartRepository repository=CartRepository();
  List<Map<String,dynamic>> foodList=[];
  int repeatCount=0;

  addOrder(BuildContext context,WidgetRef ref,String rid,String rloginId,String total,String pickUpId,String dropId,String deliveryCharge,List<Map<String,dynamic>>paymentList)async{
    try{
      CustomDialog().loadingDialog(context);
      ResMessEntity? entity=await repository.addOrder(ref, rid, rloginId, total, foodList,pickUpId,dropId,deliveryCharge,paymentList);
      Navigator.of(context).pop();
      if(entity!.response=="Success"){
        ref.read(getcartProvider.notifier).cartRefresh();
          ref.read(fabVisibilityProvider.notifier).state=false;
          ref.read(containerVisibleProvider.notifier).state=false;
          LatLng latLng=new LatLng(double.parse(ref.read(defaultAddressProvider.notifier).state.lat.toString(),) ,
            double.parse(ref.read(defaultAddressProvider.notifier).state.long.toString()),);
          SharedPreferenceUser().saveLocation(latLng);
        CustomDialog().orderSuccessDialog(context);
      }
      else if(entity.response=="Error" || entity.response=="Warning"){
        if(repeatCount<4){
          addOrder(context, ref, rid, rloginId, total, pickUpId, dropId, deliveryCharge, paymentList);
          repeatCount=repeatCount+1;
        }
        else{
          CustomDialog().messageDialog(context, entity.message.toString());
        }
      }
    }
    catch(e){
      print(e);
    }
  }

  addToCart(WidgetRef ref,BuildContext context,String rloginId,String rid,String foodId,String id,String price,) async {
    try {
        ResMessEntity? resMessEntity=await repository.addCart(
            ref,
            rloginId,
            rid,
            foodId,
            id,
            price,
            "1",
            "0");
        if(resMessEntity!.response=="Success" && resMessEntity.message=="Added successfully"){
          CustomDialog().addedToCartDialog(context);
          ref.read(getcartProvider.notifier).cartRefresh();
        }
        else if(resMessEntity.response=="Success" && resMessEntity.message=="Item already exist in cart"){
          CustomDialog().messageDialog(context, resMessEntity.message.toString());
          // CustomSnackBar().messageSnackBar(context,resMessEntity.message.toString());
        }

    } catch (e) {
      print(e.toString());
    }
  }
}