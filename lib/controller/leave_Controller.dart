import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shreejiindustries/UI/Leave%20Request/leave_List_Screen.dart';
import 'package:shreejiindustries/api/api_call.dart';
import 'package:shreejiindustries/model/GetEmployeeList_Model.dart';
import 'package:shreejiindustries/model/addLeaveRequest_Model.dart';
import 'package:shreejiindustries/model/deleteLeaveRequest_Model.dart';
import 'package:shreejiindustries/model/getLeaveNo_Model.dart';
import 'package:shreejiindustries/model/getLeaveRequestList_Model.dart';

import '../common/app_colors.dart';

class LeaveController extends GetxController {
  TextEditingController dateController = TextEditingController();
  TextEditingController leaveRequestNoController = TextEditingController();
  TextEditingController requestDateController = TextEditingController();
  TextEditingController employeeNameController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController fromDateController = TextEditingController();
  TextEditingController leaveReasonController = TextEditingController();
  TextEditingController totalDaysController = TextEditingController();

  RxList<GetEmployeeListModel> employeeList = <GetEmployeeListModel>[].obs;
  late Future<GetEmployeeListModel> employeeListObs;

  RxList<AddLeaveRequestModel> addLeaveRequest = <AddLeaveRequestModel>[].obs;
  late Future<AddLeaveRequestModel> addLeaveRequestObs;

  RxList<GetLeaveRequestListModel> leaveRequestList =
      <GetLeaveRequestListModel>[].obs;
  late Future<GetLeaveRequestListModel> leaveRequestListObs;

  RxList<DeleteLeaveRequestModel> deleteLeaveRequestDelete = <DeleteLeaveRequestModel>[].obs;
  late Future<DeleteLeaveRequestModel> deleteLeaveRequestObs;

  RxList<GetLeaveNoModel> leaveNoList = <GetLeaveNoModel>[].obs;
  late Future<GetLeaveNoModel> leaveNoListObs;

  DateTime selectedDate = DateTime.now(); // Initialize with current date
  DateTime? selected;
  var currentMonthYear = '';
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;
  var selectedEmployeeName = 'Select Employee Name'.obs;
  var EmployeeID = "".obs;
  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];

  getLeaveRequestData(String? Month, String? Year) async {
    isLoading(true);
    leaveRequestList.clear();
    leaveRequestListObs = APICall().getLeaveRequestListResponse(Month, Year);
    leaveRequestListObs.then((value) {
      if (value.data != null) {
        leaveRequestList.addAll(
            value.data!.map((data) => GetLeaveRequestListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading(false);
      update();
    });
  }

  getEmployeeData(String? Status) async {
    isLoading1(true);
    employeeList.clear();
    employeeListObs = APICall().getEmployeeListResponse(Status);
    employeeListObs.then((value) {
      if (value.data != null) {
        employeeList.addAll(
            value.data!.map((data) => GetEmployeeListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading3(false);
      update();
    });
  }

  void addLeaveRequestCall(
      String LeaveRequestID,
      String LeaveRequestNo,
      String RequestDate,
      String FromDate,
      String ToDate,
      String TotalDays,
      String Remarks,
      String Status,
      String FinancialYear  ,
      String CreatedBy  ,
      String CreatedDate  ,
    String from,
  ) {
    isLoading2(true);
    addLeaveRequestObs = APICall().addLeaveResponse(
        LeaveRequestID,
        LeaveRequestNo,
        RequestDate,
        FromDate,
        ToDate,
        TotalDays,
        Remarks,
        Status,
        FinancialYear,
        CreatedBy,
        CreatedDate);
    addLeaveRequestObs.then((value) {
      addLeaveRequest.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "1") {
        Get.snackbar(
          "Success",
          from == "Add"
              ? "Loan Request Added Successfully!"
              : "Loan Request Updated Successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        // Get.snackbar('Alert', value.message.toString(),
        //     colorText: AppColors.white, backgroundColor: Colors.green);

        Get.to(LeaveListScreen());
      } else if (value.status.toString() == "-1") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }



  deleteLeaveRequestCAll(String LeaveRequestID) async {
    isLoading3(true);
    try {
      deleteLeaveRequestObs = APICall().deleteLeaveRequestResponse(LeaveRequestID);
      var value = await deleteLeaveRequestObs;
      deleteLeaveRequestDelete.clear();
      if (value.status.toString() == '200') {
        Get.offAll(() => LeaveListScreen());
        Get.snackbar('Success', 'Leave Request deleted successfully',
            backgroundColor: Colors.redAccent, colorText: Colors.white);
      } else {
        Get.snackbar('Error', 'Failed to delete Leave Request',
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      print('Exception in delete Leave Request: $e');
      Get.snackbar('Error', 'Failed to delete Leave',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading3(false);
    }
  }

  Future<String> generateLeaveNo() async {
    try {
      final response = await APICall().getLeaveNoResponse();
      if (response.data != null && response.data!.isNotEmpty) {
        leaveRequestNoController.text = response.data![0].leaveRequestNo.toString();
        return leaveRequestNoController.text;
      }
      leaveRequestNoController.text = '001';
      return '001';
    } catch (e) {
      print('Error generating Booking No: $e');
      leaveRequestNoController.text = '001';
      return '001';
    }
  }
}
