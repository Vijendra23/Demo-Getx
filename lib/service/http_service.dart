import 'dart:collection';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/adapter.dart';
import 'package:dio/dio.dart';
import 'package:dio/src/response.dart';
import 'package:simple_wallet_payments/constants/api_constant.dart';
import 'package:simple_wallet_payments/exception/failure.dart';
class HttpService
{
  late Dio _dio;
  HttpService(){
    init();
  }
  void init() {
    _dio= Dio(BaseOptions(
        baseUrl:ApiConstant.BASE_URL,
    ));

    (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
        (HttpClient dioClient) {
      dioClient.badCertificateCallback =
      ((X509Certificate cert, String host, int port) => true);
      return dioClient;
    };

    initializeInterceptors();
  }

  Future<Either<Failure,Response>> get<T>(String path,{Map<String, dynamic>? queryParameters})async =>
      safeApiHelperRequest(() => _dio.get(path,queryParameters: queryParameters));

  Future<Either<Failure,Response>> delete<T>(String path,{Map<String, dynamic>? queryParameters})async =>
      safeApiHelperRequest(() => _dio.delete(path,queryParameters: queryParameters));

  Future<Either<Failure,Response>> put(String path,HashMap<String,dynamic> body,{dynamic headers})async =>
      safeApiHelperRequest(() =>
      _dio.put(path,data: body,options: Options(headers: headers)));


  Future<Either<Failure,Response>> post(String path,HashMap<String,dynamic> body,{dynamic headers})async =>
      safeApiHelperRequest(() =>
         // _dio.post(path,data: FormData.fromMap(body),options: Options(headers: headers)));
          _dio.post(path,data: body,options: Options(headers: headers)));


  Future<Either<Failure,Response>> uploadImage(String path,FormData body,{dynamic headers})async =>
      safeApiHelperRequest(() =>
          _dio.post(path,data: body,options: Options(headers: headers)));

  Future<Either<Failure,Response>> safeApiHelperRequest(Future<dynamic> Function() function) async {
    try {
      Response  response = await function.call();
      if(response.statusCode==200)
        return Right(response);
      else if(response.statusCode==204)
        return left(NoDataFoundFailure(response.data["message"]??"Something went wrong"));
      return Left(ServerFailure(response.statusMessage??"Something went wrong"));
    } on DioError catch(e) {
      return Left(ServerFailure(_handleError(e)));
    }
  }

  initializeInterceptors()
  {
    _dio.interceptors.add(InterceptorsWrapper(
      onError: (error,handler)
      {
        print(error.message);
        handler.next(error);
      },
      onRequest: (request,handler)
        {
          print("${request.method} | ${request.baseUrl}${request.path}");
          handler.next(request);

        },
      onResponse:(response,handler)
        {
          print("${response.statusCode} | ${response.statusMessage} | ${response.data}");
          handler.next(response);
        }

    ));
  }

  String _handleError(DioError error) {
    String errorDescription = "";
    if (error is DioError) {
      DioError dioError = error;
      switch (dioError.type) {

        case DioErrorType.connectTimeout:
          errorDescription = "Connection timeout with API server";
          break;
        case DioErrorType.sendTimeout:
          errorDescription = "Send timeout in connection with API server";
          break;
        case DioErrorType.receiveTimeout:
          errorDescription = "Receive timeout in connection with API server";
          break;
        case DioErrorType.response:
          {
            if(dioError.response?.statusCode==401)
              {
                errorDescription = "Access denied due to unauthorized access";
              }
            else
              {
                errorDescription = "Received invalid status code: ${dioError.response?.statusCode}";
                print('${dioError.response?.statusMessage}');
              }
          }
          break;
        case DioErrorType.cancel:
          errorDescription = "Request to API server was cancelled";
          break;
        case DioErrorType.other:
          errorDescription = "Unexpected error occurred";
          break;
      }
    } else {
      errorDescription = "Unexpected error occurred";
    }
    return errorDescription;
  }



}