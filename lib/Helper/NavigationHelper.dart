import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tipsu_user_app/Presntation/Auth/ui/Login.dart';

import '../Presntation/Home/ui/HomePage.dart';

class NavigationHelper{
  getOffAllLogin(){}
  getOffAllHome(){}
  getBack(){}
  pop(){}
}

class NavigatorHelperInterface implements NavigationHelper{
  @override
  getOffAllLogin() {
    Get.offAll(Login());
    // TODO: implement getOffAllLogin
    throw UnimplementedError();
  }

  @override
  getOffAllHome() {
    Get.offAll(HomePage());
    // TODO: implement getOffAllHome
    throw UnimplementedError();
  }

  @override
  getBack() {
    // TODO: implement getBack
    Get.back();
    Get.back();
    throw UnimplementedError();
  }

  @override
  pop() {
    // TODO: implement pop
    Get.back();
    throw UnimplementedError();
  }

}