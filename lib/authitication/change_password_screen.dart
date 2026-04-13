import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/login_controller.dart';
import '../dashboard/dashbaord_screen.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  UserLoginController _userLoginController = Get.put(UserLoginController());

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: WillPopScope(
        onWillPop: () async {
          Get.offAll(DashBoardScreen());

          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Get.offAll(DashBoardScreen());
              },
            ),
            backgroundColor: AppColors.appColor,
            shadowColor: Colors.transparent,
            title: Text(
              "Change Password",
              style: TextStyle(
                  fontFamily: "roboto",
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  fontSize: Get.width / AppFontsSize.appHeaderTextSize
              ),
            ),
            iconTheme: IconThemeData(color: Colors.white),
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(Get.width / 28),
                      child: Column(
                        children: [
                          Container(
                            child: Image.asset(
                              'assets/images/change_password.png',
                              width: Get.width / 2,
                              height: Get.width / 2,
                            ),
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Row(
                            children: [
                              Text(
                                "current Password",
                                style: TextStyle(
                                  fontFamily: "roboto",
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.black,
                                  letterSpacing: 0.5,
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          TextFormField(
                            controller:
                                _userLoginController.currentPasswordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.white,
                              hintText: 'Enter current passsword',
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    setState(() {
                                      _userLoginController.PassWordVisible =
                                          !_userLoginController.PassWordVisible;
                                    });
                                  });
                                },
                                child: Padding(
                                  padding:
                                      EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                      height: Get.width / 28,
                                      width: Get.width / 28,
                                      child:
                                          _userLoginController.PassWordVisible
                                              ? Icon(
                                                  Icons.visibility_sharp,
                                                  color: AppColors.appColor,
                                                )
                                              : Icon(
                                                  Icons.visibility_off,
                                                  color: AppColors.appColor,
                                                )),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColors.appColor),
                                borderRadius:
                                    BorderRadius.circular(Get.width / 28),
                              ),
                              hintStyle: TextStyle(
                                  color: AppColors.grey,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize),
                              contentPadding: EdgeInsets.all(Get.width / 20),
                              border: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: AppColors.border),
                                  borderRadius:
                                      BorderRadius.circular(Get.width / 28)),
                            ),
                            obscureText: !_userLoginController.PassWordVisible,
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Row(
                            children: [
                              Text(
                                "New Password",
                                style: TextStyle(
                                  fontFamily: "roboto",
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.black,
                                  letterSpacing: 0.5,
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          TextFormField(
                            controller:
                                _userLoginController.newPasswordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.white,
                              hintText: 'Enter new passsword',
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    setState(() {
                                      _userLoginController.NpassWordVisible =
                                          !_userLoginController
                                              .NpassWordVisible;
                                    });
                                  });
                                },
                                child: Padding(
                                  padding:
                                      EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                      height: Get.width / 28,
                                      width: Get.width / 28,
                                      child:
                                          _userLoginController.NpassWordVisible
                                              ? Icon(
                                                  Icons.visibility_sharp,
                                                  color: AppColors.appColor,
                                                )
                                              : Icon(
                                                  Icons.visibility_off,
                                                  color: AppColors.appColor,
                                                )),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColors.appColor),
                                borderRadius:
                                    BorderRadius.circular(Get.width / 28),
                              ),
                              hintStyle: TextStyle(
                                  color: AppColors.grey,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize),
                              contentPadding: EdgeInsets.all(Get.width / 20),
                              border: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: AppColors.border),
                                  borderRadius:
                                      BorderRadius.circular(Get.width / 28)),
                            ),
                            obscureText: !_userLoginController.NpassWordVisible,
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Row(
                            children: [
                              Text(
                                "Confirm Password",
                                style: TextStyle(
                                  fontFamily: "roboto",
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.black,
                                  letterSpacing: 0.5,
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          TextFormField(
                            controller:
                                _userLoginController.confirmPassController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.white,
                              hintText: 'Enter confirm passsword',
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    setState(() {
                                      _userLoginController.CpassWordVisible =
                                          !_userLoginController
                                              .CpassWordVisible;
                                    });
                                  });
                                },
                                child: Padding(
                                  padding:
                                      EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                      height: Get.width / 28,
                                      width: Get.width / 28,
                                      child:
                                          _userLoginController.CpassWordVisible
                                              ? Icon(
                                                  Icons.visibility_sharp,
                                                  color: AppColors.appColor,
                                                )
                                              : Icon(
                                                  Icons.visibility_off,
                                                  color: AppColors.appColor,
                                                )),
                                ),
                              ),
                              hintStyle: TextStyle(
                                  color: AppColors.grey,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize),
                              contentPadding: EdgeInsets.all(Get.width / 20),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColors.appColor),
                                borderRadius:
                                    BorderRadius.circular(Get.width / 28),
                              ),
                              border: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: AppColors.border),
                                  borderRadius:
                                      BorderRadius.circular(Get.width / 28)),
                            ),
                            obscureText: !_userLoginController.CpassWordVisible,
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Container(
                            width: Get.width / 1.2,
                            decoration: BoxDecoration(
                              color: AppColors.appColor,
                              borderRadius:
                                  BorderRadius.circular(Get.width / 30),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                if (_userLoginController
                                    .currentPasswordController.text.isEmpty) {
                                  Get.snackbar('Alert', 'Please enter Password',
                                      colorText: AppColors.white,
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
                                      backgroundColor: Colors.red);
                                } else if (_userLoginController
                                    .newPasswordController.text.isEmpty) {
                                  Get.snackbar(
                                      'Alert', 'Please enter New Password',
                                      colorText: AppColors.white,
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
                                      backgroundColor: Colors.red);
                                } else if (_userLoginController
                                    .confirmPassController.text.isEmpty) {
                                  Get.snackbar(
                                      'Alert', 'Please enter Confirm Password',
                                      colorText: AppColors.white,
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
                                      backgroundColor: Colors.red);
                                } else if (_userLoginController
                                        .newPasswordController.text !=
                                    _userLoginController
                                        .confirmPassController.text) {
                                  Get.snackbar('Alert',
                                      'Password and confirm password should be same',
                                      colorText: AppColors.white,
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
                                      backgroundColor: Colors.red);
                                } else {
                                  var connectivityResult = await (Connectivity()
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
                                    _userLoginController.ChangePasswordCall(
                                        _userLoginController
                                            .currentPasswordController.text
                                            .toString(),
                                        _userLoginController
                                            .newPasswordController.text
                                            .toString(),
                                        _userLoginController
                                            .confirmPassController.text
                                            .toString());
                                  }
                                }
                              },
                              child: Text(
                                "Change Password",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Obx(() => _userLoginController.isLoading.value
                  ? displayLoader()
                  : Container()),
            ],
          ),
        ),
      ),
    );
  }
}
