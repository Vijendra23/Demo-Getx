import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:simple_wallet_payments/common/common_widget.dart';
import 'package:simple_wallet_payments/data/models/vendors_list_response.dart';
import 'package:simple_wallet_payments/repository/paymentRepo/payment_repo.dart';

class PaymentController extends GetxController
{

  final PaymentRepo paymentRepo;

  PaymentController({required this.paymentRepo});

  var amountController;
  final GlobalKey<FormState>paymentFormKey=GlobalKey<FormState>();
  var isObscureText=true.obs;
  late Vendor vendor;

  @override
  void onInit() {

    vendor=Get.arguments;

    initEasyLoading();
    amountController=TextEditingController();

    super.onInit();
  }

  Future<void> payAmount()
  async {
    EasyLoading.show(maskType: EasyLoadingMaskType.custom);
    final either=await paymentRepo.payAmount(vendor.id,amountController.text);
    either.fold((l){
      EasyLoading.dismiss();
      showSnackBar("Error", l.errorMessage, true);
    }, (r){

      if(r.success)
      {
        showSnackBar("Information", "Payment have been paid successfully", false);
      }
      else
      {
        showSnackBar("Error", "Something went wrong!!", true);
      }

      EasyLoading.dismiss();
    });
  }


  String? validateAmount(String value)
  {
    if(value.isEmpty)
    {
      return 'Enter valid amount';
    }
    else
    {
      return null;
    }
  }

  void checkPaymentValidation()
  {
    final isValid=paymentFormKey.currentState!.validate();
    if(!isValid)
    {
      return;
    }
    paymentFormKey.currentState!.save();
    payAmount();

  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  void onClose() {

    super.onClose();
  }
}