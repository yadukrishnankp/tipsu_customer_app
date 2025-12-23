import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:tipsu_user_app/app%20constant/ApiConstant.dart';
import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/generated/json/base/json_field.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/otp_sent_entity.dart';
import '../../../Domain/model/registration_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Domain/model/user_auth_entity.dart';
import '../../../Domain/model/verify_otp_entity.dart';

class AuthRepostory {
  Dio _dio = Dio(DioConfig.options);

  Future<UserAuthEntity?> userRegistration(
      { required String name,
      required String gender,
      required String email,
      required String username,
      required String password,}
      ) async {
    try {
      FormData formData = FormData.fromMap({
        "name": name,
        "gender": gender,
        "email": email,
        "bio": "Here iam using Tipsu",
        "username": username,
        "password": password,
      });
      final response = await _dio.post(
          ApiConstant.BASE_URL + "apiuser/register", data:formData);
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());

        return JsonConvert.fromJsonAsT<UserAuthEntity>(data);
      }
    }
    catch (e) {
      print(e);
    }
  }

  Future<OtpSentEntity?> sendOtp({required String email,required String name}) async {
    try {
      print("name"+name.toString());
      final response = await _dio.post("apiotp/sendotp", data: {
        "email":email,
        "name":name,
        "phone":""
      });
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<OtpSentEntity>(data);
      }
    }
    catch (e) {
      print(e);
    }
  }

  Future<OtpSentEntity?> sendForgotPasswordOtp(String email) async {
    try {
      final response = await _dio.post("apiforgetuser/passwordotp/", data: {
        "email": email
      });
      if (response.statusCode == 200) {
        var data = response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<OtpSentEntity>(data);
      }
    }
    catch (e) {
      print(e);
    }
  }

  Future<ResMessEntity?>changePassword(String email,String password)async{
    try{
      final response = await _dio.post("apiforgetuser/changepassword/",data: {
        "email":email,
        "password":password,
      });
      if(response.statusCode==200){
        var data=response.data;
        print("changepassword"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
   on DioException catch(e){
      print("changepassword"+e.response.toString());
    }
  }

  Future<VerifyOtpEntity?> verifyOtp(String otp, String key,
      String email) async {
    print("OTPon"+otp.toString());
    try {
      final response = await _dio.post("apiotp/verifyotp",data: {
        "otp":otp,
        "key":key,
        "email":email
      });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<VerifyOtpEntity>(data);
      }
    }
    catch (e) {
      print(e);
    }
  }

  Future<UserAuthEntity?> userAuthIn(String username,String password)async{
    print(password);
    try{
      final response=await _dio.post("userauthentication",
      data: {
        "username":username,
        "password":password
      });
      if(response.statusCode==200){
        var data=response.data;
        print("loginresponse"+data.toString());
        return JsonConvert.fromJsonAsT<UserAuthEntity>(data);
      }
    }
    catch(e){
      print("loginresponse"+e.toString());
    }
  }

  Future<UserAuthEntity?>signInWithGoogle(String name,String email,String
      key)async{
    try{
      final response=await _dio.post('apiuser/socialmedia_register',
      data: {
        "name":name,
        "email":email,
        "key":key
      });
      if(response.statusCode==200){
        var data=response.data;
        print(data.toString());
        return JsonConvert.fromJsonAsT<UserAuthEntity>(data);
      }
    }
    catch(e){
      print(e);
    }
  }

}