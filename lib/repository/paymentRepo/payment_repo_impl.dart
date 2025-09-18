import 'package:dartz/dartz.dart';
import 'package:simple_wallet_payments/constants/api_constant.dart';
import 'package:simple_wallet_payments/data/models/payment_response.dart';
import 'package:simple_wallet_payments/exception/failure.dart';
import 'package:simple_wallet_payments/repository/paymentRepo/payment_repo.dart';
import 'package:simple_wallet_payments/service/http_service.dart';

class PaymentRepoImpl extends PaymentRepo
{

  final HttpService httpService;
  PaymentRepoImpl({required this.httpService});

  @override
  Future<Either<Failure, PaymentResponse>> payAmount(String id,String amount) async {
    var response=await httpService.get("${ApiConstant.PAYMENT_API}?id=$id&amount=$amount");
    return response.fold((l){
      return left(l);
    }, (r){
      print(r.data.toString());
      return right(PaymentResponse.fromJson(r.data));
    });
  }
}

