import 'dart:collection';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:simple_wallet_payments/exception/failure.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
class HttpService2
{
  static HttpLink httpLink = HttpLink("https://api.staging.mindpeers.co/graph-api");
  HttpService2(){
    init();
  }

  Future<void> init() async {
    await initHiveForFlutter();
    final AuthLink authLink = AuthLink(
      getToken: () async => 'Bearer <YOUR_PERSONAL_ACCESS_TOKEN>',
      // OR
      // getToken: () => 'Bearer <YOUR_PERSONAL_ACCESS_TOKEN>',
    );
    //link = authLink.concat(httpLink);
  }

  ValueNotifier<GraphQLClient> client = ValueNotifier(
  GraphQLClient(
  cache: GraphQLCache(store: InMemoryStore()), link:httpLink),
  );

  GraphQLClient clientToQuery()
  {
    return GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(store: InMemoryStore())
    );
  }

  Future<Either<Failure,Map<String,dynamic>?>> callQuery(String query) async {
    QueryResult result=await clientToQuery().query(
        QueryOptions(
            document: gql(query),
            pollInterval: const Duration(seconds: 10)
        ),
    );

    print("${result.data}");
    if(result.hasException)
      {
        print("${result.exception.toString()}");
        return  Left(ServerFailure(result.exception.toString()));
      }
    else
      {
        return Right(result.data);
      }
  }

 /* Future<Either<Failure,Response>> get<T>(String path,{Map<String, dynamic>? queryParameters})async =>
      safeApiHelperRequest(() => _dio.get(path,queryParameters: queryParameters));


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
  }*/



}