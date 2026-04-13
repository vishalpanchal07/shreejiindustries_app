import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shreejiindustries/api/api_call.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/utils.dart';
import 'package:shreejiindustries/model/AdvanceRequestList_Model.dart';
import 'package:shreejiindustries/model/DeleteAdvanceRequest_Model.dart';
import 'package:shreejiindustries/model/ViewAdvanceRequest_Model.dart';
import 'package:shreejiindustries/model/addAdvanceRequest_Model.dart';

import '../UI/Advance Request/advance_List.dart';

class AdvanceRequestController extends GetxController {
  TextEditingController dateController = TextEditingController();
  TextEditingController advanceAmountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  RxList<AdvanceRequestListModel> advanceRequestList =
      <AdvanceRequestListModel>[].obs;
  late Future<AdvanceRequestListModel> advanceRequestListObs;

  RxList<AddAdvanceRequestModel> addAdvanceRequest =
      <AddAdvanceRequestModel>[].obs;
  late Future<AddAdvanceRequestModel> addAdvanceRequestObs;

  RxList<ViewAdvanceRequestDetailsModel> viewAdvanceRequestDetails =
      <ViewAdvanceRequestDetailsModel>[].obs;
  late Future<ViewAdvanceRequestDetailsModel> viewAdvanceRequestDetailsObs;

  RxList<DeleteAdvanceRequestModel> deleteAdvanceRequest = <DeleteAdvanceRequestModel>[].obs;
  late Future<DeleteAdvanceRequestModel> deleteAdvanceRequestObs;

  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;

  var currentMonthYear;

  DateTime? selected;

  Utils _utils = Utils();

  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];

  String statusText = "";

  String approved = "";
  String disapproved = "";

  getAdvanceRequestData(String? Month, String? Year) async {
    isLoading(true);
    advanceRequestList.clear();
    advanceRequestListObs =
        APICall().getAdvanceRequestListResponse(Month, Year);
    advanceRequestListObs.then((value) {
      if (value.data != null) {
        advanceRequestList.addAll(
            value.data!.map((data) => AdvanceRequestListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading(false);
      update();
    });
  }

  void addAdvanceRequestCall(
    String AdvanceRequestID,
    String AdvanceRequestNo,
    String RequestDate,
    String Amount,
    String Remarks,
    String Status,
    String FinancialYear,
    String CreatedBy,
    String CreatedDate,
      String from
  ) {
    isLoading1(true);
    addAdvanceRequestObs = APICall().addAdvanceRequestResponse(
        AdvanceRequestID,
        AdvanceRequestNo,
        RequestDate,
        Amount,
        Remarks,
        Status,
        FinancialYear,
        CreatedBy,
        CreatedDate);
    addAdvanceRequestObs.then((value) {
      addAdvanceRequest.add(value);
      isLoading1(false);
      update();

      if (value.status.toString() == "1") {
        addAdvanceRequest.clear();
        addAdvanceRequest.add(value);
        Get.snackbar(
          "Success",
          from == "Add" ? "Advance Request Added Successfully!" : "Advance Request Updated Successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        // Get.snackbar('Alert', value.message.toString(),
        //     colorText: AppColors.white, backgroundColor: Colors.green);

        Get.to(Advance_RequestList_Screen());
      } else if (value.status.toString() == "-1") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

  deleteAdvanceCAll(String AdvanceRequestID) async {
    isLoading2(true);
    try {
      deleteAdvanceRequestObs = APICall().deleteAdvanceRequestResponse(AdvanceRequestID);
      var value = await deleteAdvanceRequestObs;
      deleteAdvanceRequest.clear();
      if (value.status.toString() == '200') {
        Get.offAll(() => Advance_RequestList_Screen());
        Get.snackbar('Success', 'Advance Request deleted successfully',
            backgroundColor: Colors.redAccent, colorText: Colors.white);
      } else {
        Get.snackbar('Error', 'Failed to delete Advance Request',
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      print('Exception in delete Advance Request: $e');
      Get.snackbar('Error', 'Failed to delete Advance',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading2(false);
    }
  }
}
