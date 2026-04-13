import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/dashboard/dashbaord_screen.dart';
import 'package:shreejiindustries/model/GetProfile_Model.dart';
import 'package:shreejiindustries/model/ProfileImageUpload_Model.dart';
import 'package:shreejiindustries/model/UpdateProfile_Model.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/change_password_model.dart';
import '../model/login_model.dart';
import '../model/user_profile_details_model.dart';
import '../model/user_profile_image_model.dart';
import '../model/user_profile_model.dart';

class UserLoginController extends GetxController {
  RxList<LoginModel> userLoginModel = <LoginModel>[].obs;
  late Future<LoginModel> userLoginObs;

  RxList<UpdateProfileModel> userProfileModel = <UpdateProfileModel>[].obs;
  late Future<UpdateProfileModel> userProfileObs;

  RxList<GetProfileModel> getUserProfileModel = <GetProfileModel>[].obs;
  late Future<GetProfileModel> getUserProfileObs;

  RxList<ProfileImageUploadModel> userProfileImageModel =
      <ProfileImageUploadModel>[].obs;

  late Future<ProfileImageUploadModel> userProfileImageObs;

  late Future<ChangePasswordModel> changePasswordObs;

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dateofBirthController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController userEmailController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController cityController = TextEditingController();

  DateTime? dateOfBirthDate = DateTime.now();

  File? selectFile;
  String image = "";

  var isLoading = false.obs;
  var isLoading1 = false.obs;

  TextEditingController passwordController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  bool passwordVisible = false;

  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  bool PassWordVisible = false;
  bool CpassWordVisible = false;
  bool NpassWordVisible = false;

  String? userID;
  String? userType;
  String? userName;
  String? departmentId;
  String? departmentName;

  void userLoginCall(String UserName, String Password) {
    isLoading(true);
    userLoginObs = APICall().loginResponse(
      UserName,
      Password,
    );
    userLoginObs.then((value) {
      userLoginModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
       userID = value.data!.userID;
         userType = value.data!.userType;
         userName = value.data!.userName;
         departmentId = value.data!.departmentId;
         departmentName = value.data!.departmentName;

        GetStorage().write('UserID', userID);
        GetStorage().write('DepartmentId', departmentId);
        GetStorage().write('DepartmentName', departmentName);

        GetStorage().write('UserType', userType);
        GetStorage().write('name', userName);
      //  GetStorage().write('name', value.data!.userName);
       print("UserID +${  userID = value.data!.userID}");
        print("GetStorage().read('UserID') +${GetStorage().read('UserID')}");
        print("GetStorage().read('UserType') +${GetStorage().read('UserType')}");
        print("GetStorage().read('name') +${GetStorage().read('name')}");
        print("DepartmentId  +--->${GetStorage().read('DepartmentId')}");
        print("DepartmentName  +--->${GetStorage().read('DepartmentName')}");

        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.green);

        Get.offAll(DashBoardScreen());
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void ChangePasswordCall(
      String OldPassword, String NewPassword, String ConfirmPassword) {
    isLoading(true);
    changePasswordObs = APICall()
        .changePasswordResponse(OldPassword, NewPassword, ConfirmPassword);
    changePasswordObs.then((value) {
      isLoading(false);
      update();
      if (value.status.toString() == '200') {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
        Get.offAll(DashBoardScreen());
      } else {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void profileImageCall(
    File? data,
  ) {
    isLoading1(true);
    userProfileImageObs = APICall().userProfileImage(data);
    userProfileImageObs.then((value) {
      userProfileImageModel.clear();

      userProfileImageModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        getUserProfileCall();
        Get.snackbar('Alert', "Data Updated SuccessFully",
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
        Get.to(DashBoardScreen());
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      } else {
        Get.snackbar('Alert', "something wrong",
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void updateUserProfileCall(UserProfileDetailsModel userProfileDetailsModel) {
    isLoading1(true);
    userProfileObs = APICall().updateProfileResponse(
      userProfileDetailsModel.Name!,
      userProfileDetailsModel.BirthDate!,
      userProfileDetailsModel.City!,
      userProfileDetailsModel.Pincode!,
      userProfileDetailsModel.MobileNo!,
      userProfileDetailsModel.Address!,
      userProfileDetailsModel.UserEmail!,
    );
    userProfileObs.then((value) {
      userProfileModel.clear();
      userProfileModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        if (selectFile != null) {
          profileImageCall(userProfileDetailsModel.SelectFile!);
        } else {
          getUserProfileCall();
          Get.snackbar('Alert', "Data Updated SuccessFully",
              mainButton: TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Close',
                  style: TextStyle(
                      color: AppColors.white, fontWeight: FontWeight.bold),
                ),
              ),
              icon: Icon(Icons.notification_add, color: AppColors.white),
              colorText: AppColors.white,
              backgroundColor: Colors.green);
          Get.off(DashBoardScreen());
        }
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void getUserProfileCall() {
    isLoading1(true);
    getUserProfileObs = APICall().getProfileResponse();
    getUserProfileObs.then((value) {
      getUserProfileModel.clear();
      getUserProfileModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {


        nameController.text = value.data![0].name.toString();
        dateofBirthController.text = value.data![0].birthDate.toString();
        addressController.text = value.data![0].address.toString();
        pinCodeController.text = value.data![0].pincode.toString();
        emailController.text = value.data![0].userEmail.toString();
        mobileNoController.text = value.data![0].mobileNo.toString();
        image = value.data![0].profileImage.toString();
        GetStorage().write("image", image);
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }
}
