
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shreejiindustries/UI/TaskList/addTaskForm_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/app_font_size.dart';
import 'package:shreejiindustries/common/display_loader.dart';
import 'package:shreejiindustries/controller/loan_Controller.dart';
import 'package:shreejiindustries/controller/task_Controller.dart';
import 'package:shreejiindustries/dashboard/dashbaord_screen.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> with SingleTickerProviderStateMixin {
  final TaskController taskController = Get.put(TaskController());
  LoanController loanController = Get.put(LoanController());
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      taskController.taskEnterController.clear();
      taskController.getTaskEntryListData(
        taskController.selectedDate.month.toString(),
        taskController.selectedDate.year.toString(),
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    taskController.currentMonthYear =
        DateFormat.MMM().format(taskController.selectedDate) +
            '/' +
            DateFormat('yyyy').format(taskController.selectedDate);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        shape:  RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title:  Text(
          "Task",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () => Get.to(() =>  DashBoardScreen()),
          icon:  Icon(CupertinoIcons.back, color: AppColors.white),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.white,
          unselectedLabelColor: AppColors.white.withOpacity(0.6),
          indicatorColor: AppColors.white,
          labelStyle: TextStyle(
            fontSize: Get.width / 18,
            fontWeight: FontWeight.bold,
          ),
          tabs:  [
            Tab(child: Container(
              width: Get.width/3,
              height: Get.width/8,
              child: Card(
                color: Colors.indigo[700],
                elevation: 11,
                child: Center(
                  child: Text("Pending",
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: Get.width/18
                  ),
                  ),
                ),
              ),
            ),
            ),
      Tab(child: Container(
        width: Get.width/3,
        height: Get.width/8,
        child: Card(
          color: Colors.indigo[700],
          elevation: 11,
          child: Center(
            child: Text("Done",
              style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: Get.width/18
              ),
            ),
          ),
        ),
      ),
      )],
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              GestureDetector(
                onTap: () => _showMonthYear(context: context),
                child: Container(
                  margin: EdgeInsets.all(Get.width / 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.arrow_back_ios, color: AppColors.appColor),
                      GetBuilder<TaskController>(
                        builder: (controller) => Text(
                          controller.currentMonthYear,
                          style: TextStyle(
                            fontFamily: "roboto",
                            fontWeight: FontWeight.w500,
                            color: AppColors.appColor,
                            fontSize: Get.width / AppFontsSize.appHeaderTextSize,
                          ),
                        ),
                      ),
                       Icon(Icons.arrow_forward_ios, color: AppColors.appColor),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: GetBuilder<TaskController>(
                  builder: (controller) {
                    return Stack(
                      children: [
                        TabBarView(
                          controller: _tabController,
                          children: [
                            // Pending Tasks Tab
                            if (controller.isLoading.value)
                              displayLoader()
                            else if (controller.pendingList.isEmpty)
                               Center(
                                child: Text(
                                  'No pending tasks found for\nthis selected month',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 16,
                                    fontFamily: "roboto",
                                  ),
                                ),
                              )
                            else
                              _buildTaskList(controller.pendingList, context, isPending: true),
                            // Done Tasks Tab
                            if (controller.isLoading.value)
                              displayLoader()
                            else if (controller.doneList.isEmpty)
                               Center(
                                child: Text(
                                  'No done tasks found for\nthis selected month',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 16,
                                    fontFamily: "roboto",
                                  ),
                                ),
                              )
                            else
                              _buildTaskList(controller.doneList, context, isPending: false),
                          ],
                        ),
                        if (controller.isLoading2.value)
                          Container(
                            color: Colors.black.withOpacity(0.3),
                            child: Center(child: displayLoader()),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
          Obx(() => taskController.isLoading2.value
              ? Container(
            color: Colors.black26,
            child:  Center(child: displayLoader()),
          )
              : const SizedBox.shrink()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.border,
        child:  Icon(Icons.add, color: AppColors.white),
        onPressed: () => Get.to(() =>  AddTaskFormScreen()),
      ),
    );
  }

  Widget _buildTaskList(List<dynamic> taskList, BuildContext context, {required bool isPending}) {
    final ScrollController scrollController = ScrollController();

    return Scrollbar(
      controller: scrollController,
      thickness: 8,
      thumbVisibility: true,
      interactive: true,
      trackVisibility: true,
      radius: const Radius.circular(10),
      child: ListView.builder(
        controller: scrollController,
        itemCount: taskList.length,
        padding: EdgeInsets.only(bottom: MediaQuery.sizeOf(context).width / 5),
        itemBuilder: (context, index) {
          var task = taskList[index];
          DateTime taskDate = DateFormat('dd/MM/yyyy').parse(task.startDate!);
          String imagePath = taskController.imageList[index % taskController.imageList.length];

          return Card(
            margin: EdgeInsets.all(Get.width / 45),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Get.width / 20),
            ),
            elevation: 2,
            child: Container(
              padding: EdgeInsets.all(Get.width / 30),
              child: Row(
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        imagePath,
                        height: Get.width / 4,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          color: Colors.white.withOpacity(0.1),
                          padding: EdgeInsets.all(Get.width / 32),
                          child: Column(
                            children: [
                              Text(
                                DateFormat('dd').format(taskDate),
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.deepOrange,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                DateFormat('MMM,yyyy').format(taskDate),
                                style: const TextStyle(fontSize: 12, color: Colors.teal),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: Get.width / 20),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.remarks ?? 'No remarks',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: Get.width / AppFontsSize.appRegularTextSize,
                            fontFamily: "roboto",
                          ),
                        ),
                        // SizedBox(height: Get.width / 35),
                        // Text(
                        //   'Task ID: ${task.taskEntryID}',
                        //   maxLines: 1,
                        //   overflow: TextOverflow.ellipsis,
                        //   style: TextStyle(
                        //     color: AppColors.grey,
                        //     fontWeight: FontWeight.w500,
                        //     fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                        //     fontFamily: "roboto",
                        //   ),
                        // ),
                        SizedBox(height: Get.width / 35),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Status: ${task.status}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: task.status == 'Done' ? Colors.green : Colors.red,
                                fontWeight: FontWeight.w500,
                                fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                fontFamily: "roboto",
                              ),
                            ),
                            if (isPending && !taskController.isLoading2.value)
                              GestureDetector(
                                onTap: () {
                                 setState(() {
                                   setState(() {
                                     taskController.markTaskAsDone(task, index);
                                     taskController.getTaskEntryListData(
                                       taskController.selectedDate.month.toString(),
                                       taskController.selectedDate.year.toString(),
                                     );
                                   });
                                 });
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: Get.width / 20,
                                    vertical: Get.width / 40,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(Get.width / 40),
                                  ),
                                  child:  Text(
                                    'Done',
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "roboto",
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showMonthYear({required BuildContext context}) async {
    final selected = await showMonthPicker(
      context: context,
      initialDate: taskController.selectedDate,
      firstDate: DateTime(2019),
      lastDate: DateTime(2030),
    );
    if (selected != null) {
      setState(() {
        taskController.selectedDate = selected;
        taskController.getTaskEntryListData(
          selected.month.toString(),
          selected.year.toString(),
        );
      });
    }
  }
}