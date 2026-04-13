import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/restric.dart';
import '../../common/utils.dart';
import '../../controller/login_controller.dart';
import '../../model/user_profile_details_model.dart';
import '../dashboard/dashbaord_screen.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final UserLoginController _userLoginController =
      Get.put(UserLoginController());

  DateTime? selectedDate;
  Utils _utils = Utils();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _userLoginController.getUserProfileCall();
    });
  }

  pickImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 300,
      maxHeight: 300,
    );
    if (pickedFile != null) {
      _userLoginController.selectFile = File(pickedFile.path);
      setState(() {});
      print("imageFile ---> ${_userLoginController.selectFile}");
    }
  }

  Future pickImageFromGallery() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return;
      final imageTemp = File(image.path);
      setState(() => this._userLoginController.selectFile = imageTemp);
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  showBottomSheet() {
    Get.bottomSheet(
      Container(
        height: Get.width / 4,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
              onTap: () {
                pickImage();
                Get.back();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.camera_alt,
                    color: AppColors.appColor,
                    size: Get.width / AppFontsSize.ImageSize,
                  ),
                  Text(
                    'Camera',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                pickImageFromGallery();
                Get.back();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.photo_library,
                    color: AppColors.appColor,
                    size: Get.width / AppFontsSize.ImageSize,
                  ),
                  Text('Gallery',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: Get.width / AppFontsSize.appRegularTextSize,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _DateofBirth(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _userLoginController.dateOfBirthDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _userLoginController.dateOfBirthDate = picked;
        _userLoginController.dateofBirthController.text =
            DateFormat('dd/MM/yyyy')
                .format(_userLoginController.dateOfBirthDate!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(DashBoardScreen());

        return false;
      },
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          appBar: AppBar(
            backgroundColor: AppColors.appColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            centerTitle: true,
            title: Text(
              'Profile Setting',
              style: TextStyle(
                  fontFamily: "roboto",
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  fontSize: Get.width / AppFontsSize.appHeaderTextSize),
            ),
            iconTheme: IconThemeData(color: Colors.white),
          ),
          body: Stack(
            children: [
              Container(
                color: Colors.grey[200],
                child: Column(
                  children: [
                    Expanded(
                      child: Obx(() {
                        if (_userLoginController.isLoading1.value) {
                          return displayLoader();
                        } else {
                          return SafeArea(
                            child: SingleChildScrollView(
                              child: Container(
                                margin: EdgeInsets.only(
                                    left: Get.width / 20,
                                    bottom: Get.width / 10,
                                    top: Get.width / 20,
                                    right: Get.width / 20),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            showBottomSheet();
                                          },
                                          child: Stack(
                                            children: [
                                              CircleAvatar(
                                                radius: 50.0,
                                                backgroundImage: _userLoginController
                                                            .selectFile !=
                                                        null
                                                    ? FileImage(
                                                        _userLoginController
                                                            .selectFile!)
                                                    : _userLoginController
                                                            .image.isNotEmpty
                                                        ? NetworkImage(
                                                            _userLoginController
                                                                .image)
                                                        : AssetImage(
                                                                'assets/images/si_logo.png')
                                                            as ImageProvider,
                                              ),
                                              Positioned(
                                                right: 0,
                                                bottom: 0,
                                                child: CircleAvatar(
                                                  radius: 18.0,
                                                  backgroundColor:
                                                      AppColors.appColor,
                                                  child: Icon(
                                                    size: Get.width / 22,
                                                    Icons.edit,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                    ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildLabel("Full Name"),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildTextField(
                                      controller:
                                          _userLoginController.nameController,
                                      hintText: 'Enter Full Name',
                                    ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildLabel("Mobile"),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildTextField(
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        RestrictedTextInputFormatter(
                                            RegExp(r'[.,()]')),
                                      ],
                                      controller: _userLoginController
                                          .mobileNoController,
                                      hintText: 'Enter Mobile No',
                                    ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildLabel("Email"),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildTextField(
                                      controller:
                                          _userLoginController.emailController,
                                      hintText: 'Enter Email',
                                    ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        _utils.buildLabel("Date of Birth"),
                                      ],
                                    ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildTextField(
                                        readOnly: true,
                                        onTap: () {
                                          _DateofBirth(context);
                                        },
                                        controller: _userLoginController
                                            .dateofBirthController,
                                        hintText: "Date"),
                                    // SizedBox(
                                    //   height: Get.width / 25,
                                    // ),
                                    // _utils.buildLabel("City"),
                                    // SizedBox(
                                    //   height: Get.width / 25,
                                    // ),
                                    // _utils.buildTextField(
                                    //   controller:
                                    //       _userLoginController.cityController,
                                    //   hintText: 'Enter City',
                                    // ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildLabel("Address"),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildTextField(
                                      controller: _userLoginController
                                          .addressController,
                                      hintText: 'Enter Address',
                                    ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildLabel("Pincode"),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    _utils.buildTextField(
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        RestrictedTextInputFormatter(
                                            RegExp(r'[.,()]')),
                                      ],
                                      controller: _userLoginController
                                          .pinCodeController,
                                      hintText: 'Enter Pincode',
                                    ),
                                    SizedBox(
                                      height: Get.width / 25,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: Get.width / 2,
                                          decoration: BoxDecoration(
                                            color: AppColors.appColor,
                                            borderRadius: BorderRadius.circular(
                                                Get.width / 30),
                                          ),
                                          child: TextButton(
                                            onPressed: () async {
                                              var connectivityResult =
                                                  await (Connectivity()
                                                      .checkConnectivity());
                                              if (connectivityResult ==
                                                  ConnectivityResult.none) {
                                                Get.snackbar('Alert',
                                                    'Please check your internet connection.',
                                                    colorText: AppColors.white,
                                                    backgroundColor:
                                                        Colors.red);
                                              } else {
                                                _userLoginController.updateUserProfileCall(
                                                    UserProfileDetailsModel(
                                                        _userLoginController
                                                            .nameController.text
                                                            .toString(),
                                                        _userLoginController
                                                            .dateofBirthController
                                                            .text
                                                            .toString(),
                                                        "",//_userLoginController.cityController.text.toString(),
                                                        _userLoginController
                                                            .pinCodeController
                                                            .text
                                                            .toString(),
                                                        _userLoginController
                                                            .mobileNoController
                                                            .text
                                                            .toString(),
                                                        _userLoginController
                                                            .addressController
                                                            .text
                                                            .toString(),
                                                        _userLoginController
                                                            .emailController
                                                            .text
                                                            .toString(),
                                                        _userLoginController
                                                            .selectFile));
                                              }
                                            },
                                            child: Text(
                                              "SUBMIT",
                                              style: TextStyle(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "roboto",
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }
                      }),
                    )
                  ],
                ),
              ),
              Obx(() => _userLoginController.isLoading1.value
                  ? displayLoader()
                  : Container()),
            ],
          ),
        ),
      ),
    );
  }
}
