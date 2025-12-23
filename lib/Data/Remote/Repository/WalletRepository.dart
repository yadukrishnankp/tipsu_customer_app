
 import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/get_bank_account_by_id_entity.dart';
import '../../../Domain/model/get_bank_status_entity.dart';
import '../../../Domain/model/get_pay_out_list_entity.dart';
import '../../../Domain/model/get_wallet_entity.dart';
import '../../../Domain/model/recent_transaction_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../../generated/json/base/json_convert_content.dart';

class WalletRepository{

   Dio _dio = Dio(DioConfig.options);

   Future<GetWalletEntity?> getWallet(Ref ref) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('wallet/getwallet',
           data: {"uloginid": loginId, "uid": uId});
       if (response.statusCode == 200) {
         var data = response.data;
         print("walletdata" + data.toString());
         return JsonConvert.fromJsonAsT<GetWalletEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }

   Future<GetBankStatusEntity?> getBankStatus(Ref ref) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('userbank/get',
           data: {"uloginid": loginId, "uid": uId});
       if (response.statusCode == 200) {
         var data = response.data;
         return JsonConvert.fromJsonAsT<GetBankStatusEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }


   Future<RecentTransactionEntity?> getRecentTransaction(Ref ref) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('wallet/gettransactions',
           data: {"uloginid": loginId, "uid": uId});
       if (response.statusCode == 200) {
         var data = response.data;
         print("walletdata" + data.toString());
         return JsonConvert.fromJsonAsT<RecentTransactionEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }

   Future<ResMessEntity?> requestPay(WidgetRef ref,String amount) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('userpayrequest/add',
           data: {"uloginid": loginId, "uid": uId,
           "amount":amount});
       if (response.statusCode == 200) {
         var data = response.data;
         print("walletdata" + data.toString());
         return JsonConvert.fromJsonAsT<ResMessEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }


   Future<ResMessEntity?> addBank(WidgetRef ref,
       String bankname,
       String acountnumber,
       String ifsccode,
       String branch,
       String accountholdername,
       bool primaryaccount,
       ) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('userbank/add',
           data: {
         "uloginid": loginId,
             "uid": uId,
             "bankname":bankname,
             "acountnumber":acountnumber,
             "ifsccode":ifsccode,
             "branch":branch,
             "accountholdername":accountholdername,
             "primaryaccount":primaryaccount==true?"True":"False"

       });
       if (response.statusCode == 200) {
         var data = response.data;
         print("walletdata" + data.toString());
         return JsonConvert.fromJsonAsT<ResMessEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }

   Future<GetWalletEntity?> getWalletAmount(WidgetRef ref) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('wallet/getwallet',
           data: {"uloginid": loginId, "uid": uId});
       if (response.statusCode == 200) {
         var data = response.data;
         print("walletdata" + data.toString());
         return JsonConvert.fromJsonAsT<GetWalletEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }

   Future<GetBankAccountByIdEntity?> getBankById(Ref ref,String id) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('userbankaccount/get_byid',
           data: {"uloginid": loginId, "uid": uId,
           "id":id});
       if (response.statusCode == 200) {
         var data = response.data;
         print("walletdata" + data.toString());
         return JsonConvert.fromJsonAsT<GetBankAccountByIdEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }

   Future<GetPayOutListEntity?> getPayOutList(Ref ref) async {
     try {
       final token = ref.read(bearerProvider.notifier).state;
       _dio.options.headers["Authorization"] = "Bearer $token";
       final uId =
           ref.read(userDataProvider.notifier).state.logindetails!.profileid;
       final loginId =
           ref.read(userDataProvider.notifier).state.logindetails!.loginId;
       final response = await _dio.post('userpayrequest/get',
           data: {"uloginid": loginId, "uid": uId,});
       if (response.statusCode == 200) {
         var data = response.data;
         print("walletdata" + data.toString());
         return JsonConvert.fromJsonAsT<GetPayOutListEntity>(data);
       }
     } catch (e) {
       print(e);
     }
   }




}
