import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipsu_user_app/Domain/model/res_mess_entity.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/get_notification_entity.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../../generated/json/base/json_convert_content.dart';

class NotificationRepo{
  Dio _dio = Dio(DioConfig.options);
 Future<ResMessEntity?> sendNotification(
     WidgetRef ref,
     String reid,
     String reLoginId,
     String header,
     String message,
     String type,
     String towho,
     String rid,
     String rLoginId,
     String postId,
     String orderId,
     String referenceId
     )async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final uid=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      final time = DateTime.now().microsecondsSinceEpoch.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('notification/add',data: {
        "sid":uid,
        "sloginid":uLoginId,
        "reid":reid,
        "reloginid":reLoginId,
        "header":header,
        "message":message,
        "read":"false",
        "type":type,
        "towho":towho,
        "date":time,
        "time":time,
        "uid":uid,
        "uloginid":uLoginId,
        "rid":rid,
        "rloginid":rLoginId,
        "postid":"",
        "orderid":"",
        "referenceid":""
      });
      if(response.statusCode==200){
        var data=response.data;
        print("addNotifiaction"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
     on  DioException catch(e){
      print("addNotifiaction"+e.response.toString());
    }
  }

   Future<GetNotificationEntity?> getNotifiaction(Ref ref)async{
   try{
     final token = ref.read(bearerProvider.notifier).state;
     final uid=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
     final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
     _dio.options.headers["Authorization"] = "Bearer $token";
     final response = await _dio
         .post('notification/getlist', data: {"receiverid": uid, "receiverloginid": uLoginId});
     if (response.statusCode == 200) {
       var data = response.data;
       print("getNotifiaction"+data.toString());
       return JsonConvert.fromJsonAsT<GetNotificationEntity>(data);
     }
   }
   on DioException  catch(e){
     print("getNotifiaction"+e.response.toString());
   }
  }

}