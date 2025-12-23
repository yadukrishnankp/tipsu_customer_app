
import 'package:dio/dio.dart';

import '../app constant/ApiConstant.dart';

class DioConfig {
  // Dio _dio=new Dio();

  static BaseOptions options = new BaseOptions(
    baseUrl:ApiConstant.BASE_URL,
    receiveDataWhenStatusError: true,
    connectTimeout: Duration(minutes: 60), // 60 seconds
    receiveTimeout: Duration(minutes: 60),
    // responseType: ResponseType.bytes// 60 seconds
  );

}



