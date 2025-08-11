import 'package:dio/dio.dart';
import 'package:dio/dio.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: 'https://7a3c890bf239.ngrok-free.app/api/v1',
    validateStatus: (status) => true,
  ),
)..interceptors.add(
  LogInterceptor(
    request: true,
    requestHeader: true,
    requestBody: true,
    responseHeader: true,
    responseBody: true,
    error: true,
    logPrint: (obj) => print(obj), // console’ga chiqarish
  ),
);


// final dio = Dio(
//   BaseOptions(
//     baseUrl: 'https://7a3c890bf239.ngrok-free.app/api/v1',
//     validateStatus: (status)=> true,
//   )
// );