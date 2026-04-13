import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shreejiindustries/UI/Loan%20Request/loanRequestList_Screen.dart';
import 'package:shreejiindustries/api/api_call.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/model/AdvanceRequestList_Model.dart';
import 'package:shreejiindustries/model/DeleteLoanRequest_Model.dart';
import 'package:shreejiindustries/model/LoanTypeList_Model.dart';
import 'package:shreejiindustries/model/ViewLoanRequest_Model.dart';
import 'package:shreejiindustries/model/addLoanRequest_Model.dart';
import 'package:shreejiindustries/model/loanRequestList_Model.dart';

class LoanController extends GetxController {
  TextEditingController dateController = TextEditingController();
  TextEditingController loanTypeController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController installmentTenureController = TextEditingController();
  TextEditingController installmentAmountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  RxList<LoanRequestListModel> loanRequestList = <LoanRequestListModel>[].obs;
  late Future<LoanRequestListModel> loanRequestListObs;

  RxList<ViewLoanRequestDetailsModel> viewLoanRequestDetails =<ViewLoanRequestDetailsModel>[].obs;
  late Future<ViewLoanRequestDetailsModel> viewLoanRequestDetailsObs;

  RxList<AddLoanRequestModel> addLoanRequest = <AddLoanRequestModel>[].obs;
  late Future<AddLoanRequestModel> addLoanRequestObs;

  RxList<DeleteLoanRequestModel> deleteLoanRequestDelete = <DeleteLoanRequestModel>[].obs;
  late Future<DeleteLoanRequestModel> deleteLoanRequestObs;

  RxList<LoanTypeListModel> loanTypeList = <LoanTypeListModel>[].obs;
  late Future<LoanTypeListModel> loanTypeListObs;

  DateTime selectedDate = DateTime.now(); // Initialize with current date
  DateTime? selected;
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var currentMonthYear = '';

  // final List<String> LoanType = ["Select Loan Type",'Home Loan','Personal Loan', ];
  // String? selectedValueLoan = 'Select Loan Type';
  // int selectedIndexLoan = -1;

  var selectedLoanType = 'Select LoanType'.obs;
  var LoanTypeID = "".obs;
  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];
  void calculateInstallmentAmount() {
    double loanAmount = double.tryParse(amountController.text) ?? 0.0;
    double tenure = double.tryParse(installmentTenureController.text) ?? 0.0;

    if (tenure > 0) {
      double installmentAmount = loanAmount / tenure;
      installmentAmountController.text = installmentAmount.toStringAsFixed(2);
    } else {
      installmentAmountController.text = "0.00";
    }
    update(); // Update the UI to reflect the new value
  }

  @override
  void onInit() {
    super.onInit();
    // Add listeners to recalculate when amount or tenure changes
    amountController.addListener(calculateInstallmentAmount);
    installmentTenureController.addListener(calculateInstallmentAmount);
  }

  @override
  void dispose() {
    amountController.removeListener(calculateInstallmentAmount);
    installmentTenureController.removeListener(calculateInstallmentAmount);
    amountController.dispose();
    installmentTenureController.dispose();
    installmentAmountController.dispose();
    dateController.dispose();
    remarksController.dispose();
    super.dispose();
  }
  getLoanRequestData(String? Month, String? Year) async {
    isLoading(true);
    loanRequestList.clear();
    loanRequestListObs = APICall().getLoanRequestListResponse(Month, Year);
    loanRequestListObs.then((value) {
      if (value.data != null) {
        loanRequestList.addAll(
            value.data!.map((data) => LoanRequestListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading(false);
      update();
    });
  }

  getLoanTypeData(String? Status) async {
    isLoading3(true);
    loanTypeList.clear();
    loanTypeListObs = APICall().getLoanTypeListResponse(Status);
    loanTypeListObs.then((value) {
      if (value.data != null) {
        loanTypeList.addAll(
            value.data!.map((data) => LoanTypeListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading3(false);
      update();
    });
  }


  void addLoanRequestCall(
    String LoanRequestID,
    String LoanRequestNo,
    String LoanTypeID,
    String RequestDate,
    String Amount,
    String Tenure,
    String InstallmentAmount,
    String Remarks,
    String Status,
    String FinancialYear,
    String CreatedBy,
    String CreatedDate,
    String from,
  ) {
    isLoading1(true);
    addLoanRequestObs = APICall().addLoanRequestResponse(
        LoanRequestID,
        LoanRequestNo,
        LoanTypeID,
        RequestDate,
        Amount,
        Tenure,
        InstallmentAmount,
        Remarks,
        Status,
        FinancialYear,
        CreatedBy,
        CreatedDate);
    addLoanRequestObs.then((value) {
      addLoanRequest.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "1") {

        Get.snackbar(
          "Success",
          from == "Add" ? "Loan Request Added Successfully!" : "Loan Request Updated Successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        // Get.snackbar('Alert', value.message.toString(),
        //     colorText: AppColors.white, backgroundColor: Colors.green);

        Get.to(LoanRequestList_Screen());
      } else if (value.status.toString() == "-1") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

  // viewLoanData(String? LoanRequestID) async {
  //   isLoading(true);
  //   viewLoanRequestDetails.clear();
  //   viewLoanRequestDetailsObs = APICall().getViewLoanRequestListResponse(LoanRequestID);
  //   viewLoanRequestDetailsObs.then((value) {
  //     if (value.data != null) {
  //       viewLoanRequestDetails.addAll(
  //           value.data!.map((data) => ViewLoanRequestDetailsModel(data: [data])));
  //     }
  //
  //     // currentBalance.value = value.currentBalance!;
  //
  //     isLoading(false);
  //     update();
  //   });
  // }

  deleteLoanRequestCAll(String LoanRequestID) async {
    isLoading2(true);
    try {
      deleteLoanRequestObs = APICall().deleteLoanRequestResponse(LoanRequestID);
      var value = await deleteLoanRequestObs;
      deleteLoanRequestDelete.clear();
      if (value.status.toString() == '200') {
        Get.offAll(() => LoanRequestList_Screen());
        Get.snackbar('Success', 'Loan Request deleted successfully',
            backgroundColor: Colors.redAccent, colorText: Colors.white);
      } else {
        Get.snackbar('Error', 'Failed to delete Loan Request',
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      print('Exception in delete Loan Request: $e');
      Get.snackbar('Error', 'Failed to delete Loan',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading2(false);
    }
  }
}
