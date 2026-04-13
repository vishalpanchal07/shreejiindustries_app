import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/UI/TaskList/taskList_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/utils.dart';
import 'package:shreejiindustries/controller/task_Controller.dart';

class AddTaskFormScreen extends StatefulWidget {
  String? from;
  String? TaskEntryID;
  String? StartDate;
  String? Remarks;
  String? Status;
  String? FinancialYear;
  String? CreatedBy;
  String? CreatedDate;

  AddTaskFormScreen({
    Key? key,
    this.from,
    this.TaskEntryID,
    this.StartDate,
    this.Remarks,
    this.Status,
    this.FinancialYear,
    this.CreatedBy,
    this.CreatedDate,
  }) : super(key: key);

  @override
  State<AddTaskFormScreen> createState() => _AddTaskFormScreenState();
}

class _AddTaskFormScreenState extends State<AddTaskFormScreen> {
  TaskController taskController = Get.put(TaskController());
  Utils _utils = Utils();
  final FocusNode _taskFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    // Initialize dateController with current date in dd/MM/yyyy format
    taskController.dateController.text =
        DateFormat('dd/MM/yyyy').format(DateTime.now());
    // If editing an existing task, populate fields
    if (widget.from == "Edit" && widget.StartDate != null) {
      taskController.dateController.text = widget.StartDate!;
      taskController.taskEnterController.text = widget.Remarks ?? "";
    }
  }
  @override
  void dispose() async{
    _taskFocus.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey1,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: Text(
          widget.from == "Edit" ? "Edit Task" : "Add Task",
          style:  TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () => Get.to(() =>  TaskScreen()),
          icon:  Icon(
            CupertinoIcons.back,
            color: AppColors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding:  EdgeInsets.all(18.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _utils.buildLabel("Date"),
                  ],
                ),
                SizedBox(height: Get.width / 25),
                _utils.buildTextField(
                  color: AppColors.white,
                  readOnly: true,
                  onTap: () async {
                    FocusScope.of(context).requestFocus(_taskFocus);
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                    );
                    if (pickedDate != null) {
                      taskController.dateController.text =
                          DateFormat('dd/MM/yyyy').format(pickedDate);
                    }
                  },
                  controller: taskController.dateController,
                  hintText: "Date",
                ),
                SizedBox(height: Get.width / 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _utils.buildLabel("Task"),
                  ],
                ),
                SizedBox(height: Get.width / 25),
                _utils.buildTextField(
                  focusNode: _taskFocus,
                  onSubmitted: (value) {
                    FocusScope.of(context).unfocus();
                  },
                  color: AppColors.white,
                  readOnly: false,
                  controller: taskController.taskEnterController,
                  hintText: "Enter Task",
                ),
                SizedBox(height: Get.width / 12),
                ElevatedButton(
                  style: ButtonStyle(
                    minimumSize: WidgetStatePropertyAll(
                      Size(Get.width / 8, Get.height / 16),
                    ),
                    backgroundColor: WidgetStatePropertyAll(AppColors.appColor),
                  ),
                  onPressed: () {
                    saveTask();
                  },
                  child: Text(
                    widget.from == "Edit" ? "Update" : "Submit",
                    style: TextStyle(
                      fontSize: Get.width / 18,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void saveTask() {
    try {
      // Parse date from dd/MM/yyyy to yyyy/MM/dd for API
      String formattedStartDate = DateFormat('yyyy/MM/dd').format(
        DateFormat('dd/MM/yyyy').parse(taskController.dateController.text),
      );
      if (taskController.taskEnterController.text.isEmpty) {
        Get.snackbar(
          "Alert",
          "Please Enter Task",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        return;
      }
      taskController.addTaskEntryCall(
        widget.TaskEntryID ?? "0", // TaskEntryID
        formattedStartDate, // StartDate (yyyy/MM/dd)
        taskController.taskEnterController.text, // Remarks
        widget.Status ?? "0", // Status (0 for new tasks, or existing status for edit)
        getFinancialYear(), // FinancialYear
        GetStorage().read('name') ?? "", // CreatedBy
        DateFormat('yyyy/MM/dd').format(DateTime.now()), // CreatedDate
      );
    } catch (e) {
      Get.snackbar("Error", "Invalid date format: $e");
    }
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