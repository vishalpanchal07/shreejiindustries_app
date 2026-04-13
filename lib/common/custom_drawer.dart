import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shreejiindustries/UI/Employee%20Atteandance/emplyeeAttendanceList_Screen.dart';
import 'package:shreejiindustries/UI/Leave%20Request/leave_List_Screen.dart';
import 'package:shreejiindustries/UI/Loan%20Request/loanRequestList_Screen.dart';
import 'package:shreejiindustries/UI/Production%20Entry/production_List_Screen.dart';
import 'package:shreejiindustries/UI/TaskList/taskList_Screen.dart';
import 'package:shreejiindustries/authitication/change_password_screen.dart';
import 'package:shreejiindustries/common/utils.dart';
import 'package:shreejiindustries/controller/login_controller.dart';
import 'package:shreejiindustries/dashboard/dashbaord_screen.dart';
import 'package:shreejiindustries/user_profile/user_profile_screen.dart';
import '../UI/Advance Request/advance_List.dart';
import 'app_colors.dart';
import 'app_font_size.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  UserLoginController _userLoginController = Get.put(UserLoginController());

  Utils utils = Utils();
  final userID = GetStorage().read("UserID");
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _userLoginController.getUserProfileCall();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: ListTileTheme(
              textColor: Colors.black,
              iconColor: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                // padding: EdgeInsets.zero,
                children: [
                  GetStorage().read("image") == "" ||
                          GetStorage().read("image") == null
                      ? GestureDetector(
                          onTap: () {
                            Get.to(UserProfileScreen());
                          },
                          child: Stack(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: Get.width / 20),
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  height: Get.width / 3.5,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: CircleAvatar(
                                  radius: 18.0,
                                  backgroundColor: AppColors.appColor,
                                  child: Icon(
                                    size: Get.width / 22,
                                    Icons.edit,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            //  Navigate to the profile screen
                            Get.to(UserProfileScreen());
                          },
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 50.0,
                                backgroundImage: NetworkImage(
                                  GetStorage().read("image"),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: CircleAvatar(
                                  radius: 18.0,
                                  backgroundColor: AppColors.appColor,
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
                  SizedBox(
                    height: Get.width / 28,
                  ),
                  Container(
                    child: Text(
                      "${GetStorage().read('name')}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: "roboto",
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                          fontSize: Get.width / AppFontsSize.appHeaderTextSize),
                    ),
                  ),
                  SizedBox(
                    height: Get.width / 28,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(DashBoardScreen());
                    },
                    child: Container(
                      decoration: BoxDecoration(color: AppColors.appColor),
                      padding: EdgeInsets.all(Get.width / 35),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.home,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Home',
                            style: TextStyle(
                              color: AppColors.white,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  GestureDetector(
                    onTap: () {
                      Get.to(TaskScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.task,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Task',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(LoanRequestList_Screen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.money,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Loan Request',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(Advance_RequestList_Screen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.paypal,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Advance Request',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(LeaveListScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.holiday_village,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Leave Request',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if(GetStorage().read("DepartmentName") == "Admin" ||
                      GetStorage().read("DepartmentName") == "Manager" ||
                      GetStorage().read("DepartmentName") == "Production")

                    Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  if(GetStorage().read("DepartmentName") == "Admin" ||
                      GetStorage().read("DepartmentName") == "Manager" ||
                      GetStorage().read("DepartmentName") == "Production")
                  GestureDetector(
                    onTap: () {
                      Get.to(Production_List_Screen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.production_quantity_limits_sharp,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Production Entry',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(Employee_AttendanceList_Screen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.people,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Employee Attendance',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(ChangePasswordScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.password,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Change Password',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      utils.showLogOutDialog(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.logout,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'LogOut',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
