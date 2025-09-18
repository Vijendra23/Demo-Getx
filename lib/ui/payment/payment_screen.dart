import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:simple_wallet_payments/ui/payment/payment_controller.dart';

class PaymentScreen extends GetView<PaymentController>
{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        centerTitle: true,
        title: Text(
          "Payment",
          style:TextStyle(
              color: Colors.white,
              fontSize: 22.sp
          ),
          textAlign: TextAlign.center,
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(child: paymentScreenBody())
    );
  }


  // Body of payment screen
  Widget paymentScreenBody()
  {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 24.w),
      child: Form(
        key: controller.paymentFormKey,
        child: Column(
          children: [
            SizedBox(height: 45.h),
            Center(
              child: Text(
                "${controller.vendor.name}",
                style:  TextStyle(
                    color: Colors.black,
                    fontSize: 32.sp
                ),
              ),
            ),
            SizedBox(height: 40.h),
            amountInputField(),
            SizedBox(height: 40.h),
            payButton(),
          ],
        ),
      ),
    );
  }

  Widget amountInputField()
  {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      controller: controller.amountController,
      keyboardType: TextInputType.number,
      style: TextStyle(
          color: Color(0xFF352641),
          fontSize: 14.sp
      ),
      decoration: InputDecoration(
        alignLabelWithHint: true,
        hintText: "Amount",
        hintStyle: TextStyle(
            color: Colors.grey.withOpacity(0.5),
            fontSize: 14.sp
        ),
        labelText: "Amount",
        labelStyle:  TextStyle(
            color: Colors.deepOrangeAccent,
            fontSize: 14.sp
        ),
        border: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.tealAccent,width: 1.w)
        ),
        focusedBorder:UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.tealAccent,width: 1.w)
        ),
      ),

      validator: (value){
        return controller.validateAmount(value!);
      },
    );
  }

  Widget payButton()
  {
    return SizedBox(
      height: 44.h,
      width: 1.sw,
      child: ElevatedButton(
        child: Text(
          "Pay Amount",
          style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp
          ),
        ),
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(Colors.green),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    side: BorderSide(color: Colors.white,width: 1.w)
                )
            )

        ),
        onPressed: () {
          controller.checkPaymentValidation();
        },
      ),
    );
  }

}
