import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/add_cart_entity.dart';
import '../../../Domain/model/commision_entity.dart';
import '../../../Domain/model/get_address_list_entity.dart';
import '../../../Domain/model/get_cart_entity.dart';
import '../../../Domain/model/get_cart_product_entity.dart';
import '../../../Domain/model/get_cart_single_entity.dart';
import '../../../Domain/model/get_order_list_entity.dart';
import '../../../Domain/model/order_details_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Presntation/GoogleMap/controller/ViewAddressController.dart';
import '../../../Presntation/Home/state/FetchLocationState.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../Local/SharedPreferenceUser.dart';

class CartRepository{
  Dio _dio = Dio(DioConfig.options);


  Future<CommisionEntity?>getCommision(WidgetRef ref )async {
    try {
      final response = await _dio.post("get_commissionper");
      if (response.statusCode == 200) {
        var data = response.data;
        print("getcommmision"+data.toString());
        return JsonConvert.fromJsonAsT<CommisionEntity>(data);
      }
    }
    catch (e) {
      print(e);
    }
  }

    Future<AddCartEntity?>addCartBottomSheet(
  {
    required String rId,
    required String rLoginId,
    required String foodId,
    required String postId,
    required String qty,
    required String total,
    required String cartId,
    required String type,
    required List<Map<String,dynamic>> foodQtyList,
    required List<Map<String,dynamic>> addOnList,
    required WidgetRef ref,
  }
      )async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      print("addonlist"+addOnList.toString());
      FormData formData=FormData.fromMap({
        "uid":uId,
        "uloginid":uLoginId,
        "rid":rId,
        "rloginid":rLoginId,
        "foodid":foodId,
        "postid":postId,
        "qty":qty,
        "total":total,
        "cartid":cartId,
        "submittype":type,
        "foodqtylist":jsonEncode(foodQtyList),
        "foodaddonslist":jsonEncode(addOnList)
      });
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post("apicart/add",data: formData);
      if(response.statusCode==200){
        var data=response.data;
        print("cartAdd"+data.toString());
        return JsonConvert.fromJsonAsT<AddCartEntity>(data);
      }
    }
   on DioException catch(e){
      print("cartAdd"+e.response.toString());
    }
  }



  Future<ResMessEntity?>addCart(WidgetRef ref,
      String rloginid,
      String rid,
      String foodid,
      String postid,
      String total,
      String qty,
      String deliverycharge
      )async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post("apicart/add",
      data: {
        "uloginid":uLoginId,
        "uid":uId,
        "rloginid":rloginid,
        "rid":rid,
        "foodid":foodid,
        "postid":postid,
        "qty":qty,
        "total":total,
        "deliverycharge":deliverycharge
      });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }
  
  Future<GetCartEntity?>getCart(Ref ref)async{
    try{
      print("incartApicall");
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      String lat="";
      String lng="";
      GetAddressListAddresslist? defaultAddress;
      defaultAddress =await (SharedPreferenceUser().readAddress()!);
      if(defaultAddress!=null){
         lat= defaultAddress.lat.toString();
         lng= defaultAddress.long.toString();
      }
      else{
         lat= ref.read(locationProvider.notifier).latLngCommon!.latitude.toString();
         lng= ref.read(locationProvider.notifier).latLngCommon!.longitude.toString();
      }
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apicart/get_cartlist',
      data: {
        "uloginid":uLoginId,
        "uid":uId,
        "ulat":lat,
        "ulong":lng,
        "paymenttype":"COD"
      });
      if(response.statusCode==200){
        var data=response.data;
        print("cartdata"+data.toString());
        return JsonConvert.fromJsonAsT<GetCartEntity>(data);
      }
    }
   on DioException catch(e){
      print("cartdata"+e.response.toString());
    }
  }

  Future<ResMessEntity?>AddReview(WidgetRef ref,
      String orderId,
      String rid,
      String rloginId,
      String referenceId,
      String count,
      String reommend,
      String review
      )async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('review/add',
          data: {
            "uloginid":uLoginId,
            "uid":uId,
            "rid":rid,
            "rloginid":rloginId,
            "starcount":count,
            "recommend":reommend,
            "impressed":"",
            "review":review,
            "referenceid":referenceId,
            "orderid":orderId,
          });
      if(response.statusCode==200){
        var data=response.data;
        print("addReview"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    on DioException catch(e){
      print("addReview"+e.toString());
    }
  }


  Future<ResMessEntity?>updateCart(Ref ref,String id,String qty)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post("apicart/updateqty",
          data: {
            "id":id,
            "uloginid":uLoginId,
            "uid":uId,
            "qty":qty,
          });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
  on DioException  catch(e){
      print(e.response.toString());
    }
  }

  Future<ResMessEntity?>addOrder(WidgetRef ref,String rid,
      String rloginid,String total,
      List<Map<String, dynamic>> foodList,
      String pickUpId,
      String dropId,
      String deliveryCharge,
      List<Map<String, dynamic>> paymnetList,
      )async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      final addressId=ref.read(defaultAddressProvider.notifier).state.id.toString();
      var now = DateTime.now();
      _dio.options.headers["Authorization"]="Bearer $token";
      print(foodList.toString());
      FormData formData=FormData.fromMap({
        "uid":uId.toString(),
        "uloginid":uLoginId.toString(),
        "rid":rid..toString(),
        "rloginid":rloginid..toString(),
        "addressid":addressId.toString(),
        "orderdate": DateFormat('dd-MM-yyyy').format(now).toString(),
        "ordertime":DateFormat('hh:mm').format(now).toString(),
        "paymenttype":"Online",
        "itemscount":foodList.length.toString(),
        "transactionid":"",
        "paidamount":total.toString(),
        "grandtotal":total.toString(),
        "foodlist":jsonEncode(foodList),
        "paymentlist":jsonEncode(paymnetList),
        "pickupreferenceid":pickUpId,
        "dropreferenceid":dropId,
        "restaurantinstruction":"",
        "deliverycharge":deliveryCharge.toString(),
        "userinstructions":""
      });
      final response=await _dio.post('apiorder/add_order',data: formData);
      if(response.statusCode==200){
        var data=response.data;
        print("addorder"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
   on DioException catch(e){
      print("addorder"+e.response.toString());
    }
  }

  Future<GetOrderListEntity?>getOrderList(Ref ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apiorder/get_orderlist',data: {
        "uid":uId,
        "uloginid":uLoginId
      });
      if(response.statusCode==200){
        var data=response.data;
        print("orderdata"+data.toString());
        return JsonConvert.fromJsonAsT<GetOrderListEntity>(data);
      }
    }
   on DioException catch(e){
     print("orderdata"+e.response.toString());
    }
  }

 Future<OrderDetailsEntity?> getOrderDetails(Ref ref,String id,String rid,String rloginId,String refreceId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apiorder/getorderbyid',
      data: {
        "orderid":id,
        "uid":uId,
        "uloginid":uLoginId,
        "referenceid":refreceId,
        "rid":rid,
        "rloginid":rloginId
      });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<OrderDetailsEntity>(data);
      }

    }
    catch(e){
      print(e);
    }
  }

  Future<GetCartSingleEntity?> getCartSingle(WidgetRef ref,String foodId,String rLoginId,String rId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apicart/get_cartfood',
          data: {
            "foodid":foodId,
            "uid":uId,
            "uloginid":uLoginId,
            "rloginid":rLoginId,
            "rid":rId
          });
      if(response.statusCode==200){
        var data=response.data;
        print("cartData"+data.toString());
        return JsonConvert.fromJsonAsT<GetCartSingleEntity>(data);
      }

    }
   on DioException catch(e){
      print("cartData"+e.response.toString());
    }
  }

  Future<GetCartProductEntity?> getCartProduct(WidgetRef ref,String cartId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId;
      final uId=ref.read(userDataProvider.notifier).state.logindetails!.profileid;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apicart/getcart_byid',
          data: {
            "cartid":cartId,
            "uid":uId,
            "uloginid":uLoginId,
          });
      if(response.statusCode==200){
        var data=response.data;
        print("cartDataSingle"+data.toString());
        return JsonConvert.fromJsonAsT<GetCartProductEntity>(data);
      }

    }
    on DioException catch(e){
      print("cartDataSingle"+e.response.toString());
    }
  }



}