import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:simple_wallet_payments/common/common_widget.dart';
import 'package:simple_wallet_payments/common/no_data_found_screen.dart';
import 'package:simple_wallet_payments/ui/home/home_controller.dart';

class HomeScreen extends GetView<HomeController>
{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        centerTitle: true,
        title: Text(
          "Vendor List",
          style:TextStyle(
              color: Colors.white,
              fontSize: 22.sp
          ),
          textAlign: TextAlign.center,
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Obx((){
        if(controller.isLoading.value)
        {
          return Center(child: showProgress());
        }
        else if(controller.isSuccess.value)
        {
          return vendorScreenBody();
        }
        else
        {
          return Center(
            child: NoDataFoundScreen(
              title: controller.errorMessage.value,
            ),
          );
        }
      }),
    );
  }


  // Body of home screen
  Widget vendorScreenBody()
  {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
      child: ListView.separated(
        itemCount: controller.vendorList.length,
        separatorBuilder: (BuildContext context,int index)
        {
          return Padding(padding: EdgeInsets.only(top: 15.h));
        },
        itemBuilder: (BuildContext context,int index){
          return vendorItem(index);
        },
      ),
    );
  }

  Widget vendorItem(int index)
  {
    return SizedBox(
      height: 60.h,
      width: 1.sw,
      child: ElevatedButton(
        child: Text(
          "${controller.vendorList[index].name}",
          style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp
          ),
        ),
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(Colors.purple),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    side: BorderSide(color: Colors.white,width: 1.w)
                )
            )
        ),
        onPressed: () {
          controller.redirectToPaymentScreen(controller.vendorList[index]);
        },
      ),
    );
  }
}
