import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/UI/Advance%20Request/advance_List.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/utils.dart';
import 'package:shreejiindustries/controller/advance_Controller.dart';

class AddAdvance_Request extends StatefulWidget {
  String? from;
  String? AdvanceRequestID;
  String? AdvanceRequestNo;
  String? RequestDate;
  String? Amount;
  String? Remarks;
  String? Status;
  String? FinancialYear;
  String? CreatedBy;
  String? CreatedDate;

  AddAdvance_Request({
    Key? key,
    this.from,
    this.AdvanceRequestID,
    this.AdvanceRequestNo,
    this.RequestDate,
    this.Amount,
    this.Remarks,
    this.Status,
    this.FinancialYear,
    this.CreatedBy,
    this.CreatedDate,
  }) : super(key: key);

  @override
  State<AddAdvance_Request> createState() => _AddAdvance_RequestState();
}

class _AddAdvance_RequestState extends State<AddAdvance_Request> {
  Utils _utils = Utils();
  AdvanceRequestController advanceRequestController = Get.put(AdvanceRequestController());
  final FocusNode _amountFocus = FocusNode();
  final FocusNode _remarksFocus = FocusNode();
  @override
  void initState() {
    super.initState();
    // Initialize with current date in dd-MM-yyyy format


    WidgetsBinding.instance.addPostFrameCallback((_) {
      advanceRequestController.dateController.text =
          DateFormat('dd-MM-yyyy').format(DateTime.now());
      if (widget.from == "Edit" && widget.RequestDate != null) {
        try {
          // Log the incoming RequestDate for debugging
          print("widget.RequestDate: ${widget.RequestDate}");
          // Parse widget.RequestDate with flexible formats
          DateTime parsedDate = parseFlexibleDate(widget.RequestDate!);
          // Set dateController to dd-MM-yyyy format
          advanceRequestController.dateController.text =
              DateFormat('dd-MM-yyyy').format(parsedDate);
        } catch (e) {
          // Fallback to current date if parsing fails
          advanceRequestController.dateController.text =
              DateFormat('dd-MM-yyyy').format(DateTime.now());
          print("Error parsing widget.RequestDate: $e");
        }
        // Load other fields for Edit mode
        advanceRequestController.advanceAmountController.text = widget.Amount ?? "";
        advanceRequestController.remarksController.text = widget.Remarks ?? "";
      } else {
        // Clear controllers for Add mode
        advanceRequestController.advanceAmountController.clear();
        advanceRequestController.remarksController.clear();
      }
    });
  }
  @override
  void dispose() async{
    _amountFocus.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.grey1,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: Text(
          widget.from == "Add" ? "Add Advance Request" : "Advance Request Edit",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () {
            Get.to(() => Advance_RequestList_Screen());
          },
          icon: Icon(
            CupertinoIcons.back,
            color: AppColors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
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
                          FocusScope.of(context).requestFocus(_amountFocus);
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2101),
                          );
                          if (pickedDate != null) {
                            advanceRequestController.dateController.text =
                                DateFormat('dd-MM-yyyy').format(pickedDate);
                          }
                        },
                        controller: advanceRequestController.dateController,
                        hintText: "Date",
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Advance Amount "),
                        ],
                      ),
                      SizedBox(
                        height: Get.width / 25,
                      ),
                      _utils.buildTextField(
                        focusNode: _amountFocus,
                        color: AppColors.white,
                        readOnly: false,
                        controller: advanceRequestController.advanceAmountController,
                        hintText: "Amount",
                        onSubmitted: (value) {
                          FocusScope.of(context).requestFocus(_remarksFocus);
                        },
                      ),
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
                        controller: advanceRequestController.remarksController,
                        hintText: "Enter Remarks Here",
                      ),
                      SizedBox(
                        height: Get.width / 12,
                      ),
                      if (widget.Status.toString() == "Pending")
                        ElevatedButton(
                          style: ButtonStyle(
                            minimumSize: WidgetStatePropertyAll(
                              Size(Get.width / 8, Get.height / 16),
                            ),
                            backgroundColor: WidgetStatePropertyAll(AppColors.appColor),
                          ),
                          onPressed: () {
                            saveAdvance();
                          },
                          child: Text(
                            "Submit",
                            style: TextStyle(
                              fontSize: Get.width / 18,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (widget.from == "Add")
                  ElevatedButton(
                    style: ButtonStyle(
                      minimumSize: WidgetStatePropertyAll(
                        Size(Get.width / 8, Get.height / 16),
                      ),
                      backgroundColor: WidgetStatePropertyAll(AppColors.appColor),
                    ),
                    onPressed: () {
                      saveAdvance();
                    },
                    child: Text(
                      "Submit",
                      style: TextStyle(
                        fontSize: Get.width / 18,
                        color: AppColors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  void saveAdvance() {
    try {
      // Trim the input to remove any stray whitespace
      String inputDate = advanceRequestController.dateController.text.trim();
      if (inputDate.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Select a Valid Date",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        return;
      }

      // Try parsing the date with multiple formats
      DateTime parsedDate = parseFlexibleDate(inputDate);
      // Format the date as yyyy/MM/dd for the API
      String formattedStartDate = DateFormat('yyyy/MM/dd').format(parsedDate);

      print("formattedStartDate: $formattedStartDate");

      // Validate amount
      if (advanceRequestController.advanceAmountController.text.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Enter Amount",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        return;
      }

      // Validate amount
      if (advanceRequestController.remarksController.text.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Enter Remarks",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        return;
      }

      // Proceed with the API call
      advanceRequestController.addAdvanceRequestCall(
        widget.AdvanceRequestID ?? "0", // AdvanceRequestID
        "", // AdvanceRequestNo
        formattedStartDate, // RequestDate in yyyy/MM/dd
        advanceRequestController.advanceAmountController.text, // Amount
        advanceRequestController.remarksController.text, // Remarks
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
  // void saveAdvance() {
  //   // Parse the date with the correct format (dd-MM-yyyy)
  //   String inputDate = advanceRequestController.dateController.text.trim();
  //   DateTime parsedDate = DateFormat('dd-MM-yyyy').parseStrict(inputDate);
  //   // Format the date as yyyy/MM/dd for the API
  //   String formattedStartDate = DateFormat('yyyy/MM/dd').format(parsedDate);
  //
  //   print("formattedStartDate $formattedStartDate");
  //   if (advanceRequestController.advanceAmountController.text.isEmpty) {
  //     Get.snackbar(
  //       "Alert",
  //       "Please Enter Amount",
  //       backgroundColor: Colors.orange,
  //       colorText: Colors.white,
  //     );
  //     return;
  //   }
  //   advanceRequestController.addAdvanceRequestCall(
  //     widget.AdvanceRequestID ?? "0", // AdvanceRequestID
  //     "", // AdvanceRequestNo
  //     formattedStartDate, // RequestDate
  //     advanceRequestController.advanceAmountController.text, // amount
  //     advanceRequestController.remarksController.text, // remarks
  //     "1", // status
  //     getFinancialYear(), // FinancialYear
  //     GetStorage().read("name") ?? "", // CreatedBy
  //     DateFormat('yyyy/MM/dd').format(DateTime.now()),
  //     widget.from ?? "Add",
  //   );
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
  // String getFinancialYear() {
  //   DateTime now = DateTime.now();
  //   int currentYear = now.year;
  //   int nextYear = currentYear + 1;
  //   String shortFinancialYear =
  //       "${currentYear.toString().substring(2)}${nextYear.toString().substring(2)}";
  //   return shortFinancialYear;
  // }
}