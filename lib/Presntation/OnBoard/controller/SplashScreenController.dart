import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tipsu_user_app/Data/Local/SharedPreferenceUser.dart';
import 'package:tipsu_user_app/Domain/model/user_auth_entity.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/LoginOrSignup.dart';
import 'package:tipsu_user_app/Presntation/Home/ui/HomePage.dart';
import '../../../Data/Remote/Repository/CartRepository.dart';
import '../../../Data/Remote/firebase/FirebaseAuthRepository.dart';
import '../../../Domain/model/commision_entity.dart';
import '../../../Domain/model/get_address_list_entity.dart';
import '../../Auth/ui/LoginScreen.dart';
import '../../Cart/state/GetCartState.dart';
import '../../GoogleMap/controller/ViewAddressController.dart';
final userDataProvider = StateProvider<UserAuthEntity>((ref) {
  return UserAuthEntity();
});


final bearerProvider = StateProvider<String>((ref) {
  return '';
});

final commisionProvider = StateProvider<double>((ref) {
  return 0.0;
});
final gstProvider = StateProvider<double>((ref) {
  return 0.0;
});


class SplashScreenController{

  CartRepository cartRepository=CartRepository();
 Future<void> getCommision(WidgetRef ref)async{
    try{
      CommisionEntity? entity= await cartRepository.getCommision(ref);
      if(entity!=null || entity?.response=="Success"){
        ref.read(commisionProvider.notifier).state=double.parse(entity!.commisionper.toString());
        ref.read(gstProvider.notifier).state=double.parse(entity!.gst.toString());

      }
    }
    catch(e){

    }
  }

  checkUserInfo(WidgetRef ref)async{

      await Future.delayed(Duration(seconds: 1));
      SharedPreferenceUser sharedPreferenceUser=SharedPreferenceUser();
      UserAuthEntity? entity;
      GetAddressListAddresslist? addresslist;
      entity=await (sharedPreferenceUser.read()!);
      addresslist =await (sharedPreferenceUser.readAddress()!);
      if(entity==null){
        Get.to(LoginOrSignUp());
      }
      else if(entity!=null){
        if(entity.response=="Success"){
          ref.read(userDataProvider.notifier).state=entity;
          ref.read(bearerProvider.notifier).state=entity.logindetails!.token.toString();
          if(await FirebaseAuthRepository().userExist(ref)){
            Get.offAll(HomePage());
          }
          else{
            FirebaseAuthRepository.createUser(ref).then((value){
              Get.offAll(HomePage());
            });
          }
        }
      }

  }

}