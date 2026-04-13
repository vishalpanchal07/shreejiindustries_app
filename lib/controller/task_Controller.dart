
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/UI/TaskList/taskList_Screen.dart';
import 'package:shreejiindustries/api/api_call.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/model/AddTaskEntry_Model.dart';
import 'package:shreejiindustries/model/GetTaskEntryList_Model.dart';

class TaskController extends GetxController {
  TextEditingController dateController = TextEditingController();
  TextEditingController taskEnterController = TextEditingController();

  RxList<GetTaskEntryListModel> taskEntryList = <GetTaskEntryListModel>[].obs;
  late Future<GetTaskEntryListModel> taskEntryListObs;

  RxList<AddTaskEntryModel> addTaskEntry = <AddTaskEntryModel>[].obs;
  late Future<AddTaskEntryModel> addTaskEntryObs;
  RxList<DoneList> doneList = <DoneList>[].obs;
  RxList<PendingList> pendingList = <PendingList>[].obs;


  DateTime selectedDate = DateTime.now(); // Initialize with current date
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var currentMonthYear = '';

  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];



  @override
  void onInit() {
    super.onInit();
    // Set initial month/year
    currentMonthYear = DateFormat.MMM().format(selectedDate) +
        '/' +
        DateFormat('yyyy').format(selectedDate);
  }

  Future<void> getTaskEntryListData(String? month, String? year) async {
    isLoading.value = true;
    doneList.clear();
    pendingList.clear();

    try {
      final response = await APICall().getTaskEntryListResponse(month, year);

      if (response.status == 200 && response.data != null) {
        doneList.addAll(response.data!.doneList ?? []);
        pendingList.addAll(response.data!.pendingList ?? []);
      }
    } catch (e) {
      print("Error fetching task entry list: $e");
    } finally {
      isLoading.value = false;
      update(); // Notify GetBuilder widgets to rebuild
    }
  }


  void addTaskEntryCall(
    String TaskEntryID,
    String StartDate,
    String Remarks,
    String Status,
    String FinancialYear,
    String CreatedBy,
    String CreatedDate,
  ) {
    isLoading1(true);
    addTaskEntryObs = APICall().addTaskEntryResponse(TaskEntryID, StartDate,
        Remarks, Status, FinancialYear, CreatedBy, CreatedDate);
    addTaskEntryObs.then((value) {
      addTaskEntry.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "1") {
        Get.snackbar('Alert', "Task Added Successfully",
            colorText: AppColors.white, backgroundColor: Colors.green);

       Get.to(TaskScreen());
        // getTaskEntryListData(selectedDate.month.toString(), selectedDate.year.toString());
      } else if (value.status.toString() == "-1") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }
  void markTaskAsDone(PendingList task, int index) async {
    if (isLoading2.value) return; // Prevent duplicate taps

    isLoading2.value = true;
    try {
      // Call API to update task status to "Done"
      final response = await APICall().getTaskEntryStatusListResponse(task.taskEntryID);

      if (kDebugMode) {
        print("markTaskAsDone Response Status: ${response.status}");
        print("markTaskAsDone Response Message: ${response.message}");
      }

      // Handle multiple success status values
      if (response.status.toString() == "200" || response.status.toString() == "1") {
        // Update local state immediately for better UX
        pendingList.removeAt(index);
        DoneList doneTask = DoneList(
          remarks: task.remarks,
          startDate: task.startDate,
          status: "Done",
          taskEntryID: task.taskEntryID,
          userID: task.userID,
        );
        doneList.add(doneTask); // Add to doneList locally
        update(); // Notify GetBuilder to rebuild UI

        // Refresh lists from server to ensure consistency
        await getTaskEntryListData(
          selectedDate.month.toString(),
          selectedDate.year.toString(),
        );

        Get.snackbar('Success',"Task Done",
            colorText: AppColors.white, backgroundColor: Colors.green);
      } else {
        // Show error message from API
        Get.snackbar('Error', response.message ?? 'Failed to mark task as done',
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error marking task as done: $e");
      }
      Get.snackbar('Error', 'Failed to mark task as done: $e',
          colorText: AppColors.white, backgroundColor: Colors.red);
    } finally {
      isLoading2.value = false;
      update(); // Ensure UI is updated even if an error occurs
    }
  }
  // void markTaskAsDone(PendingList task, int index) async {
  //
  //   isLoading2.value = true;
  //   try {
  //     // Call API to update task status to "Done"
  //     final response = await APICall().getTaskEntryStatusListResponse(task.taskEntryID,);
  //
  //     if (response.status == "200") {
  //       // Update local state on success
  //
  //       pendingList.removeAt(index);
  //       DoneList doneTask = DoneList(
  //         remarks: task.remarks,
  //         startDate: task.startDate,
  //         status: "Done",
  //         taskEntryID: task.taskEntryID,
  //         userID: task.userID,
  //       );
  //       doneList.add(doneTask);
  //       update();
  //
  //       // getTaskEntryListData(selectedDate.month.toString(), selectedDate.year.toString());
  //       Get.snackbar('Success', response.message ?? 'Task marked as done',
  //           colorText: AppColors.white, backgroundColor: Colors.green);
  //     } else {
  //       // Show error message from API
  //       Get.snackbar('Done', response.message ?? 'Failed to mark task as done',
  //           colorText: AppColors.white, backgroundColor: Colors.green);
  //     }
  //   } catch (e) {
  //     print("Error marking task as done: $e");
  //     Get.snackbar("Error", "Failed to mark task as done: $e",
  //         colorText: AppColors.white, backgroundColor: Colors.red);
  //   } finally {
  //     isLoading2.value = false;
  //     update(); // Notify GetBuilder to rebuild UI
  //   }
  // }
}

