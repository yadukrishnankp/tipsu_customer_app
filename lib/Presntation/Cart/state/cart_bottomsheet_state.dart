import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tipsu_user_app/Data/Remote/Repository/UserProfileRepository.dart';
import 'package:tipsu_user_app/Helper/MathHelper.dart';
import 'package:tipsu_user_app/Presntation/Cart/state/GetCartState.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';
import 'package:tipsu_user_app/Presntation/Dialog/custom_toast.dart';
import 'package:tipsu_user_app/Presntation/OnBoard/controller/SplashScreenController.dart';

import '../../../Data/Remote/Repository/CartRepository.dart';
import '../../../Domain/model/add_cart_entity.dart';
import '../../../Domain/model/get_cart_product_entity.dart';
import '../../../Domain/model/get_cart_single_entity.dart';
import '../../../Domain/model/user_profile_entity.dart';

final getCartSheetProvider = StateNotifierProvider.autoDispose<
    GetCartSheetNotifier,
    GetCartSheetState>((ref) {
  return GetCartSheetNotifier(ref: ref);
});


abstract class GetCartSheetState {}

class GetCartSheetInitial extends GetCartSheetState {}

class GetCartSheetLoading extends GetCartSheetState {}

class GetCartSheetResult extends GetCartSheetState {
  final GetCartSingleEntity entity;


  GetCartSheetResult({required this.entity});
}

class GetCartSheetError extends GetCartSheetState {}

class GetCartSheetNotifier extends StateNotifier<GetCartSheetState> {
  final Ref ref;
  GetCartSingleEntity getCartEntity = GetCartSingleEntity();
  CartRepository repository = CartRepository();
  double itemPrice = 0.0;
  int cartQty = 0;
  double cartTotal = 0.0;
  double qtyPrice = 0;
  double totalPrice = 0.0;
  double addOnsTotal = 0.0;
  String cartId = "";
  String type = "Add";
  String screen="";
  String postId="";
  bool carted=false;

  List<String> addOnList = [];

  GetCartSheetNotifier({required this.ref}) : super(GetCartSheetInitial()) {
    ref.watch(bearerProvider);
  }

  addCart(WidgetRef ref,BuildContext context,String screeen) async {
    try {
      List<Map<String,dynamic>> foodQtyList=await getQtyList();
      List<Map<String,dynamic>> addList=await getAddOnList();
      AddCartEntity? entity = await repository.addCartBottomSheet(
          rId: getCartEntity.foodlist![0].rid.toString(),
          rLoginId: getCartEntity.foodlist![0].rloginId.toString(),
          foodId: getCartEntity.foodlist![0].id.toString(),
          postId: postId,
          qty: cartQty.toString(),
          total: totalPrice.toString(),
          cartId: cartId.toString(),
          type: type,
          foodQtyList: foodQtyList,
          addOnList: addList,
          ref: ref);
     if(entity!=null){
       if(entity!.response=="Success" && (entity.message=="Added successfully" || entity.message=="Updated successfully")){
         ref.read(getcartProvider.notifier).getCart();
         carted=true;
         state =GetCartSheetResult(entity: getCartEntity);
         CustomToast().messageToast(entity.message.toString());
         if(screen=="cart"){
           Get.back();
         }
       }
       else {
         CustomToast().messageToast(entity.message.toString());
       }
     }
     else{
       CustomToast().messageToast("Something went wrong");
     }
    }
    catch (e) {
      print(e);
    }
  }

  List<Map<String, dynamic>> getQtyList() {
    List<Map<String, dynamic>> list = [];
    if (getCartEntity.quantitylist!.length != 0) {
      getCartEntity.quantitylist!.forEach((element) {
        if (element.xDefault == "True") {
          Map<String, dynamic> map = {
            "qtyid": element.id.toString(),
            "amount": element.additionalprice.toString()
          };
          list.add(map);
        }
      });
    }
    return list;
  }

  List<Map<String, dynamic>> getAddOnList() {
    List<Map<String, dynamic>> list = [];
    if (addOnList.length != 0) {
      addOnList.forEach((element) {
        getCartEntity.addonslist!.forEach((val) {
          if (element.toString() == val.addonsid.toString()) {
            Map<String, dynamic> map = {
            "addonsid":val.addonsid.toString(),
            "amount":val.price.toString(),
          };
          list.add(map);
        }});
      });
    }
    return list;
  }

  addToAddOn(String id) {
    if (addOnList.contains(id)) {
      addOnList.remove(id);
    }
    else {
      addOnList.add(id);
    }
    getTotal();
  }

  getTotal() {
    double total = 0.0;
    double cart = 0.0;
    double item = 0.0;
    double addOn = 0.0;
    if (getCartEntity.quantitylist!.length != 0) {
      item = itemPrice + qtyPrice;
    }
    else {
      item = itemPrice;
    }

    if (addOnList.length != 0) {
      for (int i = 0; i < addOnList.length; i++) {
        for (int j = 0; j < getCartEntity.addonslist!.length; j++) {
          if (addOnList[i] == getCartEntity.addonslist![j].addonsid.toString()) {
            addOn = addOn +
                double.parse(getCartEntity.addonslist![j].price.toString());
          }
        }
      }
    }
    if (cartQty != 0) {
      cart = cartQty * item;
      cartTotal = cart;
      print("totalPrice" + itemPrice.toString());
    }
    else if (cartQty == 0) {
      cartTotal = 0.0;
    }
    print("totalPrice" + addOnsTotal.toString());
    total = cart + addOn;
    totalPrice = total;
    state = GetCartSheetResult(entity: getCartEntity);
  }

  selectQty(int index) {
    int currentIndex = 0;
    List<GetCartSingleQuantitylist>? list = getCartEntity.quantitylist;
    if (list!.length != 0) {
      for (int i = 0; i < list.length; i++) {
        if (list[i].xDefault == "True") {
          currentIndex = i;
        }
      }
    }
    GetCartSingleQuantitylist currentEntity = list[currentIndex].copyWith(
        xDefault: "False");
    GetCartSingleQuantitylist newEntity = list[index].copyWith(
        xDefault: "True");
    list[currentIndex] = currentEntity;
    list[index] = newEntity;
    getCartEntity = getCartEntity.copyWith(quantitylist: list);
    if (getCartEntity.quantitylist!.length != 0) {
      getCartEntity.quantitylist!.forEach((element) {
        if (element.xDefault == "True") {
          qtyPrice = double.parse(element.additionalprice.toString());
        }
      });
    }
    getTotal();
    state = GetCartSheetResult(entity: getCartEntity);
  }

  addToCart() {
    getCartEntity = getCartEntity.copyWith(cartexist: true);
    state = GetCartSheetResult(entity: getCartEntity);
  }

  removeToCart() {
    getCartEntity = getCartEntity.copyWith(cartexist: false);
    state = GetCartSheetResult(entity: getCartEntity);
  }


  getCart(WidgetRef ref, String foodId, String loginId, String rId,String scrn,String post,String cart) async {
    try {
      screen=scrn;
      postId=post;
      cartId=cart;
      state = GetCartSheetInitial();
      GetCartSingleEntity? entity = await repository.getCartSingle(
          ref, foodId, loginId, rId);
      if (entity != null) {
        getCartEntity = entity;
        if (getCartEntity.response == "Success") {
          if(getCartEntity.foodlist![0].offertype==null){
            itemPrice = double.parse(MathHelper().getPercentageAmount(double.parse(getCartEntity.foodlist![0].price.toString()), ref));
          }
          else if(getCartEntity.foodlist![0].offertype=="Dis"){
            itemPrice=double.parse(MathHelper().getDiscountAmount(double.parse(getCartEntity.foodlist![0].price.toString()), double.parse(getCartEntity.foodlist![0].discountpercentage.toString()), ref));
          }
          else if(getCartEntity.foodlist![0].offertype=="Buy"){
            itemPrice = double.parse(MathHelper().getPercentageAmount(double.parse(getCartEntity.foodlist![0].price.toString()), ref));
          }
          else if(getCartEntity.foodlist![0].offertype=="Flat"){
            itemPrice = double.parse(MathHelper().getPercentageAmount(double.parse(getCartEntity.foodlist![0].flatamount.toString()), ref));
          }
          print("itemprice" + itemPrice.toString());
          if (entity.quantitylist!.length != 0) {
            entity.quantitylist!.forEach((element) {
              if (element.xDefault == "True") {
                qtyPrice = double.parse(element.additionalprice.toString());
              }
            });
          }
          if (entity.cartexist == true && entity.cartlist!.length != 0) {
            if(screen=="cart"){
              type = "Edit";
              cartQty = int.parse(entity.cartlist![0].qty.toString());
              getCartProduct(ref, cartId);
            }
            else if(screen=="" || screen=="other"){
              type = "Add";
              cartQty = 1;
            }
            getTotal();
          }
        }
        state = GetCartSheetResult(entity: getCartEntity);
      }
    }
    catch (e) {

    }
  }

  getCartProduct(WidgetRef ref,String cartId)async{
    try{
      GetCartProductEntity? entity=await repository.getCartProduct(ref, cartId);
      if(entity!=null && entity.response=="Success"){
        cartQty = int.parse(entity.cartfoodlist![0].qty.toString());
        if(entity.cartquantitylist!.length!=0){
          for(int i=0;i<getCartEntity.quantitylist!.length;i++){
            if(entity.cartquantitylist![0].qtyid.toString()==getCartEntity.quantitylist![i].id.toString()){
              int index=i;
              selectQty(index);
            }
          }
        }
        if(entity.cartaddonslist!.length!=0){
          entity.cartaddonslist!.forEach((element) {
            addToAddOn(element.addonsid.toString());
          });
        }

      }
    }
    catch(e){

    }
  }

}
