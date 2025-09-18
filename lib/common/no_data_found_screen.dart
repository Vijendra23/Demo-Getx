import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class NoDataFoundScreen extends StatelessWidget {
  final String message;
  final String title;
  final Widget icon;
  const NoDataFoundScreen({Key? key,
    this.message="",
    this.title="No Data Found",
    this.icon=const Icon(Icons.error,color: Colors.grey,size: 40),
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        icon,
        SizedBox(height: 10.h),
          Text(
            title,
            style: TextStyle(
                color: Colors.black.withOpacity(0.3),
                fontSize: 16.sp,
                fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10.h),
          Text(
            message,
            style: TextStyle(
                color: Colors.black.withOpacity(0.5),
                fontSize: 13.sp,
                fontWeight: FontWeight.w400),
          ),
      ],),
    );
  }
}
