import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'app_colors.dart';
import 'app_font_size.dart';

class displayLoader extends StatelessWidget {
  const displayLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        height: Get.height,
        alignment: Alignment.center,
        width: Get.width,
        child: Container(
          width: Get.width / 3,
          height: Get.width / 3,
          padding: EdgeInsets.all(Get.width / 30),
          decoration: BoxDecoration(
              color: AppColors.appColor,
              borderRadius: BorderRadius.circular(5)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                  child: CircularProgressIndicator(
                    color: AppColors.white,
                  )),
              SizedBox(
                height: Get.width / 20,
              ),
              Text('Loading...',
                  style: TextStyle(
                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                      color: AppColors.white,
                      fontFamily: 'Inter'))
            ],
          ),
        ),
      ),
    );
  }
}
