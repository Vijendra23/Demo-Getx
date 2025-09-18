import 'package:dartz/dartz.dart';
import 'package:simple_wallet_payments/data/models/payment_response.dart';
import 'package:simple_wallet_payments/data/models/vendors_list_response.dart';
import 'package:simple_wallet_payments/exception/failure.dart';

abstract class PaymentRepo
{
  Future<Either<Failure,PaymentResponse>> payAmount(String id,String amount);
}