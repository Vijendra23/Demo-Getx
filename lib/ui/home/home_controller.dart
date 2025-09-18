import 'package:get/get.dart';
import 'package:simple_wallet_payments/data/models/vendors_list_response.dart';
import 'package:simple_wallet_payments/repository/homeRepo/home_repo.dart';
import 'package:simple_wallet_payments/routes/app_pages.dart';
import 'package:simple_wallet_payments/service/http_service2.dart';

class HomeController extends GetxController
{
  final HomeRepo homeRepo;
  HomeController({required this.homeRepo});

  var  isLoading=true.obs;
  var  isSuccess=false.obs;
  var  errorMessage="Data not found".obs;
  var  vendorList=<Vendor>[].obs;

  @override
  void onInit() {
    super.onInit();
    getVendorList();
    HttpService2 httpService2=HttpService2();
    httpService2.callQuery(''' query listAllAccounts {
  listAllAccounts( email:"sarthak@mindpeers.co") {                
    orgName
    userEmail
    userName
    logo 
    orgId
  }
}
''');
  }

  Future<void> getVendorList()
  async {
    try {
      isLoading.value=true;
      final either=await homeRepo.getVendorsList();
      either.fold((l){
            isLoading.value=false;
          }, (r){
            if(r.vendors!=null && r.vendors!.length>0)
            {
              isSuccess.value=true;
              vendorList.value =r.vendors!;
            }
            else
            {
              errorMessage.value="Vendors not found!!";
            }

            isLoading.value=false;

          });
    } catch (e,stacktrace) {
      print("Exception==$e");
      print("Stacktrace==${stacktrace.toString()}");
      isLoading.value=false;
      errorMessage.value="Server Error!!";
    }
  }

  void redirectToPaymentScreen(Vendor vendor)
  {
    Get.toNamed("${Routes.PAYMENT}",arguments: vendor);
  }
  @override
  void dispose() {
    super.dispose();
  }
  @override
  void onClose() {
    super.onClose();
  }
}