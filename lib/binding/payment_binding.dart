import 'package:get/get.dart';
import 'package:simple_wallet_payments/repository/paymentRepo/payment_repo_impl.dart';
import 'package:simple_wallet_payments/service/http_service.dart';
import 'package:simple_wallet_payments/ui/payment/payment_controller.dart';

class PaymentBinding extends Bindings
{
  @override
  void dependencies() {
   Get.put(PaymentController(paymentRepo: Get.put(PaymentRepoImpl(httpService: Get.put(HttpService())))));
  }
}