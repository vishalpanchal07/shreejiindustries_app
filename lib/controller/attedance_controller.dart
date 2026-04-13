import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/attendance_model.dart';
import '../model/break_in_attedance_model.dart';
import '../model/current_location_model.dart';
import 'dasboard_controller.dart';

class AttendanceController extends GetxController {
  RxList<AttendanceModel> attendanceModel = <AttendanceModel>[].obs;
  late Future<AttendanceModel> attendanceObs;

  RxList<LunchModel> breakAttendanceModel =
      <LunchModel>[].obs;
  late Future<LunchModel> breakAttendanceObs;

  RxList<CurrentLocationModel> currentLocationModel =
      <CurrentLocationModel>[].obs;
  late Future<CurrentLocationModel> currentLocationObs;

  DashBoardController _dashBoardController = Get.put(DashBoardController());

  var isLoading = false.obs;
  var isUserLoggedIn = false.obs;

  TextEditingController nextFollowupController = TextEditingController();

  final RxBool isClockedIn = false.obs;
  final RxBool isBreakClockedIn = false.obs;
  final RxBool isSwitchEnabled = true.obs;
  RxString clockInTime = "00:00".obs;
  RxString clockOutTime = "00:00".obs;

  RxString breakClockInTime = "00:00".obs;
  RxString breakClockOutTime = "00:00".obs;

  RxBool visit = false.obs;
  var outTime;
  var inTime;
  var breakOutTime;
  var breakInTime;
  var current_orders;
  var absent_total;
  var present_total;
  var TodaysAbsents_totals;
  var TodaysPresents_totals;
  var prev_orders;
  var current_payment;
  var sales_target_status;
  var visit_target_status;
  var payment_target_status;
  var prev_payment;
  var current_sales;
  var prev_sales;
  var current_visits;
  var prev_visits;
  var over_due_followup;
  var today_followup;
  var todayVisit;
  bool order = false;
  var IsNoOrder = 0;
  DateTime? selectedDate;
  DateTime? lastCheckInDate;
  DateTime? lastBreakCheckInDate;
  String switchStatus = "enabled";
  String breakSwitchStatus = "enabled";
  DateTime currentDate = DateTime.now();

  void attendanceCall() {
    isLoading(true);
    attendanceObs = APICall().attendanceResponse();
    attendanceObs.then((value) {
      attendanceModel.clear();
      attendanceModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
        //currentLocationCall();
        _dashBoardController.currentMonthDashBoardCall("True");
        // _dashBoardController.currentMonthDashBoardCall("False");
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

  void breakAttendanceCall() {
    isLoading(true);
    breakAttendanceObs = APICall().breakAttendanceResponse();
    breakAttendanceObs.then((value) {
      breakAttendanceModel.clear();
      breakAttendanceModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
        currentLocationCall();
       _dashBoardController.currentMonthDashBoardCall("True");
      //  _dashBoardController.currentMonthDashBoardCall("False");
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

  void currentLocationCall() {
    isLoading(true);
    currentLocationObs = APICall().currentLocationResponse();
    currentLocationObs.then((value) {
      currentLocationModel.clear();
      currentLocationModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
        // _dashBoardController.dashboardCall();
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }
}
