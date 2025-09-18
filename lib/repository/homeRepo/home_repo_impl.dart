import 'package:dartz/dartz.dart';
import 'package:simple_wallet_payments/constants/api_constant.dart';
import 'package:simple_wallet_payments/data/models/vendors_list_response.dart';
import 'package:simple_wallet_payments/exception/failure.dart';
import 'package:simple_wallet_payments/repository/homeRepo/home_repo.dart';
import 'package:simple_wallet_payments/service/http_service.dart';

class HomeRepoImpl extends HomeRepo
{

  final HttpService httpService;
  HomeRepoImpl({required this.httpService});

  @override
  Future<Either<Failure, VendorListResponse>> getVendorsList() async {
    var response=await httpService.get("${ApiConstant.VENDOR_LIST_API}");
    return response.fold((l){
      return left(l);
    }, (r){
      print(r.data.toString());
      return right(VendorListResponse.fromJson(r.data));
    });
  }
}

