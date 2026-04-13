import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/UI/Loan%20Request/loanRequestList_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/display_loader.dart';
import 'package:shreejiindustries/common/utils.dart';
import 'package:shreejiindustries/controller/loan_Controller.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class AddLoanRequest_Screen extends StatefulWidget {
  String? from;
  String? LoanRequestID;
  String? LoanRequestNo;
  String? LoanTypeID;
  String? LoanType;
  String? RequestDate;
  String? Amount;
  String? Tenure;
  String? InstallmentAmount;
  String? Remarks;
  String? Status;
  String? FinancialYear;
  String? CreatedBy;
  String? CreatedDate;

  AddLoanRequest_Screen({
    Key? key,
    this.from,
    this.LoanRequestID,
    this.LoanRequestNo,
    this.LoanTypeID,
    this.LoanType,
    this.RequestDate,
    this.Amount,
    this.Tenure,
    this.InstallmentAmount,
    this.Remarks,
    this.Status,
    this.FinancialYear,
    this.CreatedBy,
    this.CreatedDate,
  }) : super(key: key);

  @override
  State<AddLoanRequest_Screen> createState() => _AddLoanRequest_ScreenState();
}

class _AddLoanRequest_ScreenState extends State<AddLoanRequest_Screen> {
  Utils _utils = Utils();
  LoanController loanController = Get.put(LoanController());
  final FocusNode _amountFocus = FocusNode();
  final FocusNode _tenureFocus = FocusNode();
  final FocusNode _installmentAmountFocus = FocusNode();
  final FocusNode _remarksFocus = FocusNode();
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   loanController.dateController.text =
  //       DateFormat('dd-MM-yyyy').format(DateTime.now());
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     loanController.dateController.text = DateFormat('dd-MM-yyyy').format(DateTime.now());
  //     loanController.amountController.clear();
  //     loanController.installmentAmountController.clear();
  //
  //     if (widget.from == "Edit") {
  //
  //       loanController.dateController.text = widget.RequestDate ?? "";
  //       loanController.installmentAmountController.text = widget.InstallmentAmount ?? "";
  //       loanController.remarksController.text = widget.Remarks ?? "";
  //       loanController.installmentTenureController.text = widget.Tenure ?? "";
  //       loanController.amountController.text = widget.Amount ?? "";
  //       loanController.selectedValueLoan = widget.LoanTypeID ?? "";
  //       loanController.selectedIndexLoan = loanController.LoanType.indexOf(widget.LoanTypeID ?? "");
  //
  //     }
  //   });
  // }
  //@override
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Initialize date controller
      loanController.dateController.text =
          DateFormat('dd-MM-yyyy').format(DateTime.now());

      if (widget.from == "Edit" && widget.RequestDate != null)   {
        // Set fields for Edit mode
        loanController.amountController.text = widget.Amount ?? "";
        loanController.installmentAmountController.text = widget.InstallmentAmount ?? "";
        loanController.remarksController.text = widget.Remarks ?? "";
        loanController.installmentTenureController.text = widget.Tenure ?? "";
         loanController.selectedLoanType.value = widget.LoanType ?? "";
         loanController.LoanTypeID.value = widget.LoanTypeID ?? "";
         print("Loan ID ${loanController.LoanTypeID.value}");
        GetStorage().write("LoanType",
            loanController.LoanTypeID.value);
        try {
          // Log the incoming RequestDate for debugging
          print("widget.RequestDate: ${widget.RequestDate}");
          // Parse widget.RequestDate with flexible formats
          DateTime parsedDate = parseFlexibleDate(widget.RequestDate!);
          // Set dateController to dd-MM-yyyy format
          loanController.dateController.text =
              DateFormat('dd-MM-yyyy').format(parsedDate);
        } catch (e) {
          // Fallback to current date if parsing fails
          loanController.dateController.text =
              DateFormat('dd-MM-yyyy').format(DateTime.now());
          print("Error parsing widget.RequestDate: $e");
        }
      } else {
        // Clear controllers only in Add mode
        loanController.amountController.clear();
        loanController.installmentAmountController.clear();
        loanController.remarksController.clear();
        loanController.installmentTenureController.clear();
        loanController.selectedLoanType.value = "Select LoanType";
        loanController.LoanTypeID.value = "";
      }

      // Fetch loan types
      loanController.getLoanTypeData("1");
    });
  }
  @override
  void dispose() async{
    _amountFocus.dispose();
    _tenureFocus.dispose();
    _installmentAmountFocus.dispose();
    _remarksFocus.dispose();
    super.dispose();
  }
// Helper function to parse multiple date formats
  DateTime parseFlexibleDate(String inputDate) {
    final formats = [
      DateFormat('dd/MM/yyyy'), // e.g., 04/07/2025
      DateFormat('dd-MM-yyyy'), // e.g., 04-07-2025
      DateFormat('yyyy-MM-dd'), // e.g., 2025-07-04
      DateFormat('yyyy/MM/dd'), // e.g., 2025/07/04
    ];
    for (var format in formats) {
      try {
        return format.parseStrict(inputDate.trim());
      } catch (e) {
        continue;
      }
    }
    throw FormatException("No matching date format for: $inputDate");
  }

// Helper function to parse multiple date formats

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey1,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: Text(
          widget.from == "Add" ? "Add Loan Request" : "Loan Request Edit",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
            onPressed: () {
              Get.to(LoanRequestList_Screen());
            },
            icon: Icon(
              CupertinoIcons.back,
              color: AppColors.white,
            )),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(18.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Date"),
                        ],
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      _utils.buildTextField(
                        color: AppColors.white,
                        readOnly: true,
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2101),
                          );
                          if (pickedDate != null) {
                            loanController.dateController.text =
                                DateFormat('dd-MM-yyyy').format(pickedDate);
                          }
                        },
                        controller: loanController.dateController,
                        hintText: "Date",
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Loan Type"),
                        ],
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                     Obx(() =>  Container(

                       child: DropdownSearch<String>(
                         items: loanController.loanTypeList
                             .expand((loanType) => loanType.data!)
                             .map((loanTypeList) => loanTypeList.loanType ?? '')
                             .toList(),
                         popupProps: PopupProps.menu(
                           showSearchBox: true,
                           constraints: BoxConstraints(
                             maxHeight: Get.height / 3.5,
                             minWidth: Get.width / 8,
                           ),
                         ),
                         dropdownDecoratorProps: DropDownDecoratorProps(
                           baseStyle: TextStyle(
                               fontSize: Get.width / 28, fontWeight: FontWeight.bold),
                           dropdownSearchDecoration: InputDecoration(
                             filled: true,
                             fillColor: AppColors.white,
                             enabledBorder: OutlineInputBorder(
                               borderSide: BorderSide(width: 1, color: Colors.black26),
                               borderRadius: BorderRadius.circular(Get.width / 28),
                             ),
                             focusedBorder: OutlineInputBorder(
                               borderSide: BorderSide(color: Colors.blueAccent),
                               borderRadius: BorderRadius.circular(Get.width / 28),
                             ),
                           ),
                         ),
                         selectedItem: loanController.selectedLoanType.value,
                         itemAsString: (item) => item,
                         onChanged: (value) {
                           FocusScope.of(context).requestFocus(_amountFocus);
                           if (value != null && value.isNotEmpty) {
                             final selectedLoanType = loanController.loanTypeList
                                 .expand((LoanTypeList) => LoanTypeList.data!)
                                 .firstWhere((LoanType) =>
                             LoanType.loanType == value);
                             loanController.selectedLoanType.value =
                             selectedLoanType.loanType!;
                             loanController.LoanTypeID.value =
                                 selectedLoanType.loanTypeID.toString();
                             GetStorage().write("LoanType",
                                 loanController.LoanTypeID.value);
                             print(
                                 "LoanType ID: ${loanController.LoanTypeID.value}, "
                                     "LoanType Name: ${loanController.selectedLoanType.value}");
                           }
                         },
                       ),
                     ),),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Amount "),
                        ],
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      _utils.buildTextField(
                        focusNode: _amountFocus,
                          onSubmitted: (value) {
                            FocusScope.of(context).requestFocus(_tenureFocus);
                          },
                          color: AppColors.white,
                          readOnly: false,
                          keyboardType: TextInputType.number,
                          controller: loanController.amountController,
                          hintText: "Enter Amount"),
                      SizedBox(
                        height: Get.width / 12,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Installment Tenure "),
                        ],
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      _utils.buildTextField(
                          focusNode: _tenureFocus,
                          onSubmitted: (value) {
                            FocusScope.of(context).requestFocus(_remarksFocus);
                          },
                          color: AppColors.white,
                          readOnly: false,
                          keyboardType: TextInputType.number,
                          controller: loanController.installmentTenureController,
                          hintText: "Installment Tenure "),
                      SizedBox(
                        height: Get.width / 12,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Installment Amount "),
                        ],
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      _utils.buildTextField(
                          focusNode: _installmentAmountFocus,
                          onSubmitted: (value) {
                            FocusScope.of(context).requestFocus(_remarksFocus);
                          },
                          color: AppColors.white,
                          readOnly: true,
                          controller: loanController.installmentAmountController,
                          hintText: "Installment Amount "),
                      SizedBox(
                        height: Get.width / 12,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Remarks "),
                        ],
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      _utils.buildTextField(
                          focusNode: _remarksFocus,
                          onSubmitted: (value) {
                            FocusScope.of(context).unfocus();
                          },
                          color: AppColors.white,
                          readOnly: false,
                          maxLines: 3,
                          controller: loanController.remarksController,
                          hintText: "Enter Remarks"),
                      SizedBox(
                        height: Get.width / 12,
                      ),
                      if (widget.Status.toString() == "Pending")
                        ElevatedButton(
                          style: ButtonStyle(
                              minimumSize: WidgetStatePropertyAll(
                                  Size(Get.width / 8, Get.height / 16)),
                              backgroundColor:
                              WidgetStatePropertyAll(AppColors.appColor)),
                          onPressed: () {
                            saveLoan();
                          },
                          child: Text(
                            "Submit",
                            style: TextStyle(
                                fontSize: Get.width / 18, color: AppColors.white),
                          ),
                        ),
                      if (widget.from == "Add")
                        ElevatedButton(
                          style: ButtonStyle(
                              minimumSize: WidgetStatePropertyAll(
                                  Size(Get.width / 8, Get.height / 16)),
                              backgroundColor:
                              WidgetStatePropertyAll(AppColors.appColor)),
                          onPressed: () {
                            saveLoan();

                          },
                          child: Text(
                            "Submit",
                            style: TextStyle(
                                fontSize: Get.width / 18, color: AppColors.white),
                          ),
                        ),
                      SizedBox(
                        height: Get.width / 8,
                      ),
                    ],

                  ),
                ),
              ],
            ),
          ),
          Obx(() => loanController.isLoading3.value
              ? Container(
            color: Colors.black26,
            child:  Center(child: displayLoader()),
          )
              : const SizedBox.shrink()),
        ],
      )
    );
  }
  saveLoan() {
    try {
      // Trim the input to remove any stray whitespace
      String inputDate = loanController.dateController.text.trim();
      if (inputDate.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Select a Valid Date",
          backgroundColor: Colors.deepPurple,
          colorText: Colors.white,
        );
        return;
      }

      // Parse the date with dd-MM-yyyy format
      DateTime parsedDate = DateFormat('dd-MM-yyyy').parseStrict(inputDate);
      // Format the date as yyyy/MM/dd for the API
      String formattedStartDate = DateFormat('yyyy/MM/dd').format(parsedDate);

      print("formattedStartDate: $formattedStartDate");

      // Validate amount
      if (loanController.LoanTypeID.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Enter Loan Type",
          backgroundColor: Colors.deepPurple,
          colorText: Colors.white,
        );
        return;
      }
      if (loanController.amountController.text.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Enter Amount",
          backgroundColor: Colors.deepPurple,
          colorText: Colors.white,
        );
        return;
      }

      if (loanController.installmentTenureController.text.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Enter InstallmentTenure",
          backgroundColor: Colors.deepPurple,
          colorText: Colors.white,
        );
        return;
      }


      // Proceed with the API call
      loanController.addLoanRequestCall(
        widget.LoanRequestID ?? "0", // LoanRequestID
        "", // LoanRequestNo
        loanController.LoanTypeID.toString(), // LoanTypeID
        formattedStartDate, // RequestDate in yyyy/MM/dd
        loanController.amountController.text, // Amount
        loanController.installmentTenureController.text, // Tenure
        loanController.installmentAmountController.text, // InstallmentAmount
        loanController.remarksController.text, // Remarks
        "1", // Status
        getFinancialYear(), // FinancialYear
        GetStorage().read("name") ?? "", // CreatedBy
        DateFormat('yyyy/MM/dd').format(DateTime.now()), // CreatedDate
        widget.from ?? "Add", // Action
      );

    } catch (e) {
      Get.snackbar(
        "Error",
        "Invalid date format. Please use DD-MM-YYYY.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print("Date parsing error: $e");
    }
  }
  // String getFinancialYear() {
  //   DateTime now = DateTime.now();
  //   int currentYear = now.year;
  //   int nextYear = currentYear + 1;
  //   String shortFinancialYear =
  //       "${currentYear.toString().substring(2)}${nextYear.toString().substring(2)}";
  //   return shortFinancialYear;
  // }
  String getFinancialYear() {
    DateTime now = DateTime.now();

    int startYear;
    int endYear;

    // Financial year starts from April
    if (now.month >= 4) {
      startYear = now.year;
      endYear = now.year + 1;
    } else {
      // Jan, Feb, March
      startYear = now.year - 1;
      endYear = now.year;
    }

    return "${startYear.toString().substring(2)}${endYear.toString().substring(2)}";
  }
}
