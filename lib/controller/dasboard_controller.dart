import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/current_month_dashboard_model.dart';
import '../model/previous_month_dashboard_model.dart';

class DashBoardController extends GetxController {
  RxList<CurrentMonthDashboardModel> currentMonthDashboardModel =
      <CurrentMonthDashboardModel>[].obs;
  late Future<CurrentMonthDashboardModel> currentMonthDashboardObs;

  RxList<PreviousMonthDashboardModel> previousMonthDashboardModel =
      <PreviousMonthDashboardModel>[].obs;
  late Future<PreviousMonthDashboardModel> previousMonthDashboardObs;

  var isLoading = false.obs;

  DateTime? selectedDate;

  TextEditingController nextFollowupController = TextEditingController();

  void currentMonthDashBoardCall(String isCurrentMonth) {
    isLoading(true);
    currentMonthDashboardModel.clear();
    currentMonthDashboardObs = APICall().currentMonthDashboardResponse(isCurrentMonth);
    currentMonthDashboardObs.then((value) {
      currentMonthDashboardModel.clear();
      currentMonthDashboardModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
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

  void previousMonthDashBoardCall() {
    isLoading(true);
    currentMonthDashboardModel.clear();
    previousMonthDashboardObs = APICall().previousMonthDashboardResponse();
    previousMonthDashboardObs.then((value) {
      previousMonthDashboardModel.clear();
      previousMonthDashboardModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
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
}
