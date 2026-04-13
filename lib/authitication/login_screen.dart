import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shreejiindustries/common/utils.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  UserLoginController _userLoginController = Get.put(UserLoginController());

  Utils _utils = Utils();

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
        child: Scaffold(
            // resizeToAvoidBottomInset: false,
            body: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      "assets/images/login_bg.png",
                    ),
                    fit: BoxFit.fill),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: Get.width / 8, top: Get.width / 8),
              child: Image.asset(
                'assets/images/logo.png',
                width: Get.width / 3,
                height: Get.width / 4,
              ),
            ),
            Center(
              child: SingleChildScrollView(
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.all(Get.width / 20),
                        padding: EdgeInsets.all(Get.width / 14),
                        decoration: BoxDecoration(
                          color: AppColors.grey1,
                          borderRadius: BorderRadius.circular(Get.width / 30),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "Login",
                              style: TextStyle(
                                  color: AppColors.black,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appTabHeaderTextSize),
                            ),
                            SizedBox(height: Get.width / 28),
                            _utils.buildTextField(
                                controller:
                                    _userLoginController.userNameController,
                                hintText: "UserName"),
                            SizedBox(height: Get.width / 28),
                            _utils.buildTextField(
                              controller:
                                  _userLoginController.passwordController,
                              hintText: "Password",
                              obscureText: _userLoginController.passwordVisible,
                              passwordVisible:
                                  _userLoginController.passwordVisible,
                              onSuffixIconTap: () {
                                setState(() {
                                  _userLoginController.passwordVisible =
                                      !_userLoginController.passwordVisible;
                                });
                              },
                            ),
                            // SizedBox(height: Get.width / 28),
                            // TextButton(
                            //   onPressed: () {},
                            //   child: Align(
                            //     alignment: Alignment.topRight,
                            //     child: Text(
                            //       'Forgot Password ?',
                            //       style: TextStyle(
                            //           fontFamily: "roboto",
                            //           color: AppColors.black),
                            //       textAlign: TextAlign.right,
                            //     ),
                            //   ),
                            // ),
                            SizedBox(height: Get.width / 28),
                            Container(
                              width: Get.width / 2,
                              decoration: BoxDecoration(
                                color: AppColors.orange,
                                borderRadius:
                                    BorderRadius.circular(Get.width / 30),
                              ),
                              child: TextButton(
                                onPressed: () async {
                                  if (_userLoginController
                                      .userNameController.text.isEmpty) {
                                    Get.snackbar(
                                        'Alert', 'Please enter User Name ',
                                        mainButton: TextButton(
                                          onPressed: () {
                                            Get.back();
                                          },
                                          child: Text(
                                            'Close',
                                            style: TextStyle(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        icon: Icon(Icons.notification_add,
                                            color: AppColors.white),
                                        colorText: AppColors.white,
                                        backgroundColor: Colors.red);
                                  } else if (_userLoginController
                                      .passwordController.text.isEmpty) {
                                    Get.snackbar(
                                        'Alert', 'Please enter password',
                                        mainButton: TextButton(
                                          onPressed: () {
                                            Get.back();
                                          },
                                          child: Text(
                                            'Close',
                                            style: TextStyle(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        icon: Icon(Icons.notification_add,
                                            color: AppColors.white),
                                        colorText: AppColors.white,
                                        backgroundColor: Colors.red);
                                  } else {
                                    var connectivityResult =
                                        await (Connectivity()
                                            .checkConnectivity());
                                    if (connectivityResult ==
                                        ConnectivityResult.none) {
                                      Get.snackbar('Alert',
                                          'Please check your internet connection.',
                                          mainButton: TextButton(
                                            onPressed: () {
                                              Get.back();
                                            },
                                            child: Text(
                                              'Close',
                                              style: TextStyle(
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          icon: Icon(Icons.notification_add,
                                              color: AppColors.white),
                                          colorText: AppColors.white,
                                          backgroundColor: Colors.red);
                                    } else {
                                      GetStorage().write(
                                          "CrBy",
                                          _userLoginController
                                            .userNameController
                                                .text
                                                .toString());
                                      _userLoginController.userLoginCall(
                                          _userLoginController
                                              .userNameController.text
                                              .toString(),
                                          _userLoginController
                                              .passwordController.text
                                              .toString());
                                    }
                                  }
                                },
                                child: Text(
                                  "LOGIN",
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontFamily: "roboto",
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Obx(() => _userLoginController.isLoading.value
                ? displayLoader()
                : Container()),
          ],
        )));
  }
}
