import 'package:get/get.dart';
import 'package:simple_wallet_payments/binding/home_binding.dart';
import 'package:simple_wallet_payments/binding/payment_binding.dart';
import 'package:simple_wallet_payments/ui/home/home_screen.dart';
import 'package:simple_wallet_payments/ui/payment/payment_screen.dart';
part './app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
        name: Routes.INITIAL,
        page: () => HomeScreen(),
        binding: HomeBinding()
       ),
    GetPage(
        name: Routes.PAYMENT,
        page: () => PaymentScreen(),
        binding: PaymentBinding(),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 400),
    ),
  ];
}
