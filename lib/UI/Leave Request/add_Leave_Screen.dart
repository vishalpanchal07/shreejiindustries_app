
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/UI/Leave%20Request/leave_List_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/utils.dart';
import 'package:shreejiindustries/controller/leave_Controller.dart';

class AddLeaveScreen extends StatefulWidget {
  final String? from;
  final String? LeaveRequestID;
  final String? LeaveRequestNo;
  final String? RequestDate;
  final String? EmployeeName;
  final String? FromDate;
  final String? ToDate;
  final String? TotalDays;
  final String? LeaveReason;
  final String? Status;
  final String? FinancialYear;

  AddLeaveScreen({
    Key? key,
    this.from,
    this.LeaveRequestID,
    this.LeaveRequestNo,
    this.RequestDate,
    this.EmployeeName,
    this.FromDate,
    this.ToDate,
    this.TotalDays,
    this.LeaveReason,
    this.Status,
    this.FinancialYear,
  }) : super(key: key);

  @override
  State<AddLeaveScreen> createState() => _AddLeaveScreenState();
}

class _AddLeaveScreenState extends State<AddLeaveScreen> {
  Utils _utils = Utils();
  LeaveController leaveController = Get.put(LeaveController());

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (widget.from == "Add") {
          leaveController.generateLeaveNo();
        }
        leaveController.getEmployeeData("1"); // Fetch employee data
        // Initialize with widget data or default values
        leaveController.requestDateController.text = widget.RequestDate != null
            ? DateFormat('dd-MM-yyyy')
                .format(parseFlexibleDate(widget.RequestDate!))
            : DateFormat('dd-MM-yyyy').format(DateTime.now());
        leaveController.toDateController.text = widget.ToDate != null
            ? DateFormat('dd-MM-yyyy').format(parseFlexibleDate(widget.ToDate!))
            : DateFormat('dd-MM-yyyy').format(DateTime.now());
        leaveController.fromDateController.text = widget.FromDate != null
            ? DateFormat('dd-MM-yyyy')
                .format(parseFlexibleDate(widget.FromDate!))
            : DateFormat('dd-MM-yyyy').format(DateTime.now());
        leaveController.totalDaysController.text = widget.TotalDays ?? "0";
        leaveController.leaveReasonController.text = widget.LeaveReason ?? "";

        leaveController.leaveRequestNoController.text =
            widget.LeaveRequestNo ?? "";
        // Recalculate total days if in Edit mode with valid dates
        if (widget.from == "Edit" &&
            widget.RequestDate != null &&
            widget.ToDate != null &&
            widget.FromDate != null) {
          try {
            _calculateTotalDays();
          } catch (e) {
            print("Error parsing dates for total days: $e");
          }
        }

        // Add listeners to update total days when dates change
        leaveController.toDateController.addListener(_calculateTotalDays);
        leaveController.fromDateController.addListener(_calculateTotalDays);
      },
    );
  }

  void _calculateTotalDays() {
    try {
      DateTime fromDate = DateFormat('dd-MM-yyyy')
          .parseStrict(leaveController.fromDateController.text);
      DateTime toDate = DateFormat('dd-MM-yyyy')
          .parseStrict(leaveController.toDateController.text);

      int totalDays = toDate.difference(fromDate).inDays;

      if (totalDays >= 0) {
        leaveController.totalDaysController.text = totalDays.toString();
      } else {
        leaveController.totalDaysController.text = "0";
        // Get.snackbar(
        //   "Alert",
        //   "To Date cannot be before From Date",
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        // );
      }
    } catch (e) {
      leaveController.totalDaysController.text = "0";
      print("Error calculating total days: $e");
    }
  }

  DateTime parseFlexibleDate(String inputDate) {
    final formats = [
      DateFormat('dd/MM/yyyy'),
      DateFormat('dd-MM-yyyy'),
      DateFormat('yyyy-MM-dd'),
      DateFormat('yyyy/MM/dd'),
      DateFormat('M/d/yyyy h:mm:ss a'), // Added to handle 7/10/2025 12:00:00 AM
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
  void dispose() {
    leaveController.toDateController.removeListener(_calculateTotalDays);
    leaveController.fromDateController.removeListener(_calculateTotalDays);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: Text(
          widget.from == "Add" ? "Add Leave Request" : "Leave Request Edit",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () {
            Get.to(LeaveListScreen());
          },
          icon: Icon(
            CupertinoIcons.back,
            color: AppColors.white,
          ),
        ),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Leave Request No"),
                        ],
                      ),
                      SizedBox(height: Get.width / 25),
                      _utils.buildTextField(
                          color: AppColors.grey1,
                          readOnly: true,
                          controller: leaveController.leaveRequestNoController,
                          hintText: "Leave Request No"),
                      SizedBox(height: Get.width / 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Request Date"),
                        ],
                      ),
                      SizedBox(height: Get.width / 25),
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
                            leaveController.requestDateController.text =
                                DateFormat('dd-MM-yyyy').format(pickedDate);
                          }
                        },
                        controller: leaveController.requestDateController,
                        hintText: "Date",
                      ),
                      SizedBox(height: Get.width / 25),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("From Date"),
                        ],
                      ),
                      SizedBox(height: Get.width / 25),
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
                            leaveController.fromDateController.text =
                                DateFormat('dd-MM-yyyy').format(pickedDate);
                            _calculateTotalDays();
                          }
                        },
                        controller: leaveController.fromDateController,
                        hintText: "Date",
                      ),
                      SizedBox(height: Get.width / 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("To Date"),
                        ],
                      ),
                      SizedBox(height: Get.width / 25),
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
                            leaveController.toDateController.text =
                                DateFormat('dd-MM-yyyy').format(pickedDate);
                            _calculateTotalDays();
                          }
                        },
                        controller: leaveController.toDateController,
                        hintText: "Date",
                      ),
                      SizedBox(height: Get.width / 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Total Days"),
                        ],
                      ),
                      SizedBox(height: Get.width / 25),
                      _utils.buildTextField(
                          color: AppColors.white,
                          readOnly: true,
                          controller: leaveController.totalDaysController,
                          hintText: "Total Days"),
                      SizedBox(height: Get.width / 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _utils.buildLabel("Leave Reason"),
                        ],
                      ),
                      SizedBox(height: Get.width / 25),
                      _utils.buildTextField(
                          color: AppColors.white,
                          readOnly: false,
                          maxLines: 3,
                          controller: leaveController.leaveReasonController,
                          hintText: "Leave Reason"),
                      SizedBox(height: Get.width / 12),
                      if (widget.Status.toString() == "Pending" ||
                          widget.from == "Add")
                        Center(
                          child: ElevatedButton(
                            style: ButtonStyle(
                                minimumSize: WidgetStatePropertyAll(
                                    Size(Get.width / 8, Get.height / 16)),
                                backgroundColor:
                                    WidgetStatePropertyAll(AppColors.appColor)),
                            onPressed: () {
                              saveLeave();
                            },
                            child: Text(
                              "Submit",
                              style: TextStyle(
                                  fontSize: Get.width / 18,
                                  color: AppColors.white),
                            ),
                          ),
                        ),
                      SizedBox(height: Get.width / 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  saveLeave() {
    String inputDate = leaveController.requestDateController.text.trim();
    DateTime parsedDate = DateFormat('dd-MM-yyyy').parseStrict(inputDate);
    String formattedStartDate = DateFormat('yyyy/MM/dd').format(parsedDate);

    String toDate = leaveController.toDateController.text.trim();
    DateTime parsedToDate = DateFormat('dd-MM-yyyy').parseStrict(toDate);
    String formattedToDate = DateFormat('yyyy/MM/dd').format(parsedToDate);

    String fromDate = leaveController.fromDateController.text.trim();
    DateTime parsedFromDate = DateFormat('dd-MM-yyyy').parseStrict(fromDate);
    String formattedFromDate = DateFormat('yyyy/MM/dd').format(parsedFromDate);

    // if (toDate.isEmpty) {
    //   Get.snackbar(
    //     "Alert",
    //     "Please Select To Date",
    //     backgroundColor: Colors.deepPurple,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }

    if (leaveController.leaveReasonController.text.isEmpty) {
      Get.snackbar(
        "Alert",
        "Please Enter Leave Reason",
        backgroundColor: Colors.deepPurple,
        colorText: Colors.white,
      );
      return;
    }

    leaveController.addLeaveRequestCall(
      widget.LeaveRequestID ?? "0", // LeaveRequestID
      leaveController.leaveRequestNoController.text, // LeaveRequestNo
      formattedStartDate, // RequestDate
      formattedFromDate, // FromDate
      formattedToDate, // ToDate
      leaveController.totalDaysController.text, // TotalDays
      leaveController.leaveReasonController.text, // Remarks
      "1", // Status
      getFinancialYear(), // FinancialYear
      GetStorage().read("name") ?? "", // CreatedBy
      DateFormat('yyyy/MM/dd').format(DateTime.now()), // CreatedDate
      widget.from ?? "Add", // Action
    );
  }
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
