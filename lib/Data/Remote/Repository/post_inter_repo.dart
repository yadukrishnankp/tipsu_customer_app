import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Config/DioConfig.dart';
import '../../../Domain/model/chat_post_entity.dart';
import '../../../Domain/model/get_comment_entity.dart';
import '../../../Domain/model/report_reason_entity.dart';
import '../../../Domain/model/res_mess_entity.dart';
import '../../../Presntation/OnBoard/controller/SplashScreenController.dart';
import '../../../generated/json/base/json_convert_content.dart';

class PostInterRepository{
  Dio _dio = Dio(DioConfig.options);

  Future<ResMessEntity?>postLike(WidgetRef ref,String postId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apipost/likepost',
          data: {
            "uid":userId.toString(),
            "uloginid":uLoginId.toString(),
            "postid":postId
          });
      if(response.statusCode==200){
        var data=response.data;
        print("postLike"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    on DioException catch(e){
      print("postLike"+e.message.toString());
    }
  }

  Future<ChatPostEntity?>getChatPost(WidgetRef ref,String postId)async{
    try{
      print("postId"+postId.toString());
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('chat/getpostdetails',
          data: {
            "postid":postId
          });
      if(response.statusCode==200){
        var data=response.data;
        print("postData"+data.toString());
        return JsonConvert.fromJsonAsT<ChatPostEntity>(data);
      }
    }
    on DioException catch(e){
      print("postData"+e.message.toString());
    }
  }

  Future<ReportReasonEntity?>getReportReason(WidgetRef ref)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('reportpost/getreasons');
      if(response.statusCode==200){
        var data=response.data;
        print("reportData"+data.toString());
        return JsonConvert.fromJsonAsT<ReportReasonEntity>(data);
      }
    }
    on DioException catch(e){
      print("reportData"+e.message.toString());
    }
  }
  Future<ResMessEntity?>reportPost(WidgetRef ref,String postId,String complaintId,String description)async{
    try{
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('reportpost/add',
      data: {
        "uid":userId,
        "uloginid":uLoginId,
        "complaintid":complaintId,
        "postid":postId,
        "others":"",
        "description":description
      });
      if(response.statusCode==200){
        var data=response.data;
        print("reportData"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    on DioException catch(e){
      print("reportData"+e.message.toString());
    }
  }



  Future<ResMessEntity?>postDelete(WidgetRef ref,String postId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apipost/delete',
          data: {
            "uid":userId.toString(),
            "uloginid":uLoginId.toString(),
            "postid":postId
          });
      if(response.statusCode==200){
        var data=response.data;
        print("postLike"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    on DioException catch(e){
      print("postLike"+e.message.toString());
    }
  }

  Future<ResMessEntity?>savePost(WidgetRef ref,String postId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('savedvideos/save',
          data: {
            "userid":userId.toString(),
            "loginid":uLoginId.toString(),
            "postid":postId,
          });
      if(response.statusCode==200){
        var data=response.data;
        print("postSave"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    on DioException catch(e){
      print("postSave"+e.message.toString());
    }
  }

  Future<ResMessEntity?>postComment(WidgetRef ref,String postId,String comment)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      final userId=ref.read(userDataProvider.notifier).state.logindetails!.profileid.toString();
      final uLoginId=ref.read(userDataProvider.notifier).state.logindetails!.loginId.toString();
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apipost/commentpost',
          data: {
            "uid":userId.toString(),
            "uloginid":uLoginId.toString(),
            "postid":postId,
            "comment":comment
          });
      if(response.statusCode==200){
        var data=response.data;
        print("postComment"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    on DioException catch(e){
      print("postComment"+e.message.toString());
    }
  }
  Future<ResMessEntity?>deleteComment(WidgetRef ref,String postId,String commentId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apipost/apidelete_PostComment',
          data: {
            "commentid":commentId,
            "postid":postId,
          });
      if(response.statusCode==200){
        var data=response.data;
        print("postCommentDelete"+data.toString());
        return JsonConvert.fromJsonAsT<ResMessEntity>(data);
      }
    }
    on DioException catch(e){
      print("postCommentDelete"+e.message.toString());
    }
  }


  Future<GetCommentEntity?>getComment(WidgetRef ref,String postId)async{
    try{
      final token=ref.read(bearerProvider.notifier).state;
      _dio.options.headers["Authorization"]="Bearer $token";
      final response=await _dio.post('apipost/get_postcomment',
          data: {
            "postid":postId,
          });
      if(response.statusCode==200){
        var data=response.data;
        print("postcommetList"+data.toString());
        return JsonConvert.fromJsonAsT<GetCommentEntity>(data);
      }
    }
    on DioException catch(e){
      print("postcommetList"+e.message.toString());
    }
  }

}