import 'package:dartz/dartz.dart';
import 'package:simple_wallet_payments/data/models/vendors_list_response.dart';
import 'package:simple_wallet_payments/exception/failure.dart';

abstract class HomeRepo
{
  Future<Either<Failure,VendorListResponse>> getVendorsList();
}