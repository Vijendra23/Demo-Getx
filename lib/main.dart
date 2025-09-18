import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:simple_wallet_payments/routes/app_pages.dart';
import 'package:simple_wallet_payments/service/http_service2.dart';

HttpService2 httpService2=HttpService2();

Future<void> main() async {
  runApp(SimpleWalletPaymentApp());
}
class SimpleWalletPaymentApp extends StatelessWidget {
  // This categoryScreen is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(
      client: httpService2.client,
      child: ScreenUtilInit(
        designSize: Size(360, 690),
        builder: () =>  GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Simple Wallet Payment',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
           initialRoute: Routes.INITIAL,
          getPages: AppPages.pages,
          builder: EasyLoading.init(),
        ),
      ),
    );
  }
}