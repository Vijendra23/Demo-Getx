import 'package:get/get.dart';
import 'package:simple_wallet_payments/repository/homeRepo/home_repo_impl.dart';
import 'package:simple_wallet_payments/service/http_service.dart';
import 'package:simple_wallet_payments/ui/home/home_controller.dart';

class HomeBinding extends Bindings
{
  @override
  void dependencies() {
   Get.put(HomeController(homeRepo: Get.put(HomeRepoImpl(httpService: Get.put(HttpService())))));
  }
}