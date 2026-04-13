import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shreejiindustries/UI/Leave%20Request/add_Leave_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/app_font_size.dart';
import 'package:shreejiindustries/common/display_loader.dart';
import 'package:shreejiindustries/controller/leave_Controller.dart';
import 'package:shreejiindustries/dashboard/dashbaord_screen.dart';

class LeaveListScreen extends StatefulWidget {
  const LeaveListScreen({super.key});

  @override
  State<LeaveListScreen> createState() => _LeaveListScreenState();
}

class _LeaveListScreenState extends State<LeaveListScreen> {
  LeaveController leaveController = Get.put(LeaveController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (leaveController.selected == null) {
      leaveController.selected = DateTime.now();
    }

    leaveController.getLeaveRequestData(
      leaveController.selected!.month.toString(),
      leaveController.selected!.year.toString(),
    );
  },);
  }
  @override
  Widget build(BuildContext context) {
    leaveController.currentMonthYear =
        DateFormat.MMM().format(leaveController.selectedDate) +
            '/' +
            DateFormat('yyyy').format(leaveController.selectedDate);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: WillPopScope(
        onWillPop: () async {
          Get.offAll(DashBoardScreen());
          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            backgroundColor: AppColors.appColor,
            centerTitle: true,
            title: Text(
              'Leave Request List',
              style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            iconTheme: IconThemeData(color: Colors.white),
            leading: IconButton(
              onPressed: () {
                Get.to(DashBoardScreen());
              },
              icon: Icon(CupertinoIcons.back),
            ),
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      _showMonthYear(context: context);
                    },
                    child: Container(
                      margin: EdgeInsets.all(Get.width / 25),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.arrow_back_ios,
                                color: AppColors.appColor,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Text(
                                      '${leaveController.currentMonthYear}',
                                      style: TextStyle(
                                        fontFamily: "roboto",
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.appColor,
                                        fontSize: Get.width / AppFontsSize.appHeaderTextSize,
                                      ),
                                    ),
                                  ],
                                  mainAxisAlignment: MainAxisAlignment.center,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.appColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Obx(() {
                      if (leaveController.isLoading.value) {
                        return displayLoader();
                      } else {
                        if (leaveController.leaveRequestList.isEmpty) {
                          return Center(
                            child: Text(
                              'No Leave data  found for\nthis selected month ',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                fontFamily: "roboto",
                              ),
                            ),
                          );
                        } else {
                          return Scrollbar(
                            thickness: 8,
                            thumbVisibility: true,
                            interactive: true,
                            trackVisibility: true,
                            radius: Radius.circular(10),
                            child: ListView.builder(
                              itemCount: leaveController.leaveRequestList.length,
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.sizeOf(context).width / 5,
                              ),
                              itemBuilder: (context, index) {
                                final expenseList = leaveController.leaveRequestList[index];

                                return Column(
                                  children: expenseList.data!.map((expenseList) {
                                    DateTime expenseDate = DateFormat('MM/dd/yyyy').parse(expenseList.requestDate!);
                                    String imagePath = leaveController.imageList[index % leaveController.imageList.length];

                                    return Card(
                                      margin: EdgeInsets.all(Get.width / 45),
                                      color: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(Get.width / 20),
                                      ),
                                      elevation: 2,
                                      child: Container(
                                        padding: EdgeInsets.only(
                                          left: Get.width / 30,
                                          right: Get.width / 30,
                                          top: Get.width / 30,
                                          bottom: Get.width / 30,
                                        ),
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
                                                          '${DateFormat('dd').format(expenseDate)}',
                                                          style: TextStyle(
                                                            fontSize: 18,
                                                            color: Colors.deepOrange,
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                        ),
                                                        Text(
                                                          '${DateFormat('MMM,yyyy').format(expenseDate)}',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            color: Colors.teal,
                                                          ),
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
                                                children: [
                                                  Text(
                                                    '${expenseList.personName}',
                                                    style: TextStyle(
                                                      color: AppColors.orange,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                                      fontFamily: "roboto",
                                                    ),
                                                  ),
                                                  // Row(
                                                  //   mainAxisAlignment: MainAxisAlignment.end,
                                                  //   children: [
                                                  //
                                                  //   ],
                                                  // ),
                                                  // SizedBox(height: Get.width / 180),

                                                  Row(
                                                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Text("Status :",
                                                        style: TextStyle(
                                                          color: AppColors.grey,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: Get.width / 26,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),
                                                      Text(
                                                        " ${expenseList.status.toString()}",
                                                        maxLines: 1,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: TextStyle(
                                                          color: expenseList.status.toString() == "Pending"
                                                              ? AppColors.appColor
                                                              : expenseList.status.toString() == "Accepted"
                                                              ? Colors.green[800]
                                                              : expenseList.status.toString() == "Rejected"
                                                              ? Colors.red
                                                              : Colors.red,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),

                                                      Padding(
                                                        padding:  EdgeInsets.only(left: Get.width/5),
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            Get.to(
                                                                AddLeaveScreen(
                                                                  from: "Edit",
                                                                  LeaveRequestID: expenseList.leaveRequestID,
                                                                  LeaveRequestNo: expenseList.leaveRequestNo,
                                                                  RequestDate: expenseList.requestDate,
                                                                  FromDate: expenseList.fromDate,
                                                                  ToDate: expenseList.toDate,
                                                                  TotalDays: expenseList.totalDays,
                                                                  LeaveReason: expenseList.remarks,
                                                                  Status: expenseList.status,

                                                                ));
                                                          },
                                                          child: Container(
                                                            width: Get.width / 9.5,
                                                            height: Get.width / 10,
                                                            child: Card(
                                                              color: AppColors.appColor,
                                                              child: Icon(
                                                                Icons.edit_note_outlined,
                                                                color: AppColors.white,
                                                                size: Get.width / 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                   ),
                                                  // SizedBox(height: Get.width / 180),
                                                  Row(
                                                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              'Total Days : ',
                                                              style: TextStyle(
                                                                color: AppColors.grey,
                                                                fontWeight: FontWeight.bold,
                                                                fontSize: Get.width / 26,
                                                                fontFamily: "roboto",
                                                              ),
                                                            ),
                                                            Text(
                                                              '${expenseList.totalDays}',
                                                              style: TextStyle(
                                                                color: AppColors.appColor,
                                                                    fontWeight: FontWeight.bold,
                                                                fontSize: Get.width /28,
                                                                fontFamily: "roboto",
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      // SizedBox(
                                                      //   width: Get.width / 5,
                                                      // ),
                                                      if (expenseList.status.toString() == "Pending")
                                                        Padding(
                                                          padding:  EdgeInsets.only(left: Get.width/6),
                                                          child: IconButton(
                                                            onPressed: () {
                                                              // GetStorage().write("BookingID", bookingData.bookingID.toString());
                                                              Get.defaultDialog(
                                                                title: "Delete Leave Request",
                                                                middleText:
                                                                "Are you sure you want to delete ${expenseList.leaveRequestNo}?",
                                                                actions: [
                                                                  Container(
                                                                    width: MediaQuery.sizeOf(context).width / 5,
                                                                    height: MediaQuery.sizeOf(context).width / 10,
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors.appColor,
                                                                      borderRadius: BorderRadius.circular(
                                                                          MediaQuery.sizeOf(context).width / 30),
                                                                    ),
                                                                    child: TextButton(
                                                                      onPressed: () {
                                                                        leaveController.deleteLeaveRequestCAll(expenseList.leaveRequestID.toString());
                                                                        print("Deleted Leave request: ${expenseList.leaveRequestID}");
                                                                        Get.back();
                                                                      },
                                                                      child: Text(
                                                                        "Yes",
                                                                        style: TextStyle(
                                                                            color: AppColors.white,
                                                                            fontFamily: "roboto",
                                                                            fontSize: MediaQuery.sizeOf(context).width /
                                                                                AppFontsSize.appRegularTextSize),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: MediaQuery.sizeOf(context).width / 5,
                                                                    height: MediaQuery.sizeOf(context).width / 10,
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors.appColor,
                                                                      borderRadius: BorderRadius.circular(
                                                                          MediaQuery.sizeOf(context).width / 30),
                                                                    ),
                                                                    child: TextButton(
                                                                      onPressed: () => Get.back(),
                                                                      child: Text(
                                                                        "No",
                                                                        style: TextStyle(
                                                                            color: AppColors.white,
                                                                            fontFamily: "roboto",
                                                                            fontSize: MediaQuery.sizeOf(context).width /
                                                                                AppFontsSize.appRegularTextSize),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                            icon: Container(
                                                              width: Get.width / 9.3,
                                                              height: Get.width / 10,
                                                              child: Card(
                                                                color: AppColors.appColor,
                                                                child: Icon(
                                                                  Icons.delete,
                                                                  color: AppColors.white,
                                                                  size: Get.width / 22,
                                                                ),
                                                                elevation: 11,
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
                                  }).toList(),
                                );
                              },
                            ),
                          );
                        }
                      }
                    }),
                  ),
                ],
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            child: Icon(
              Icons.add,
              color: AppColors.white,
            ),
            backgroundColor: AppColors. grey,
            onPressed: () {
              Get.to(AddLeaveScreen(
                from: "Add",
              ));
            },
          ),
        ),
      ),
    );
  }
  Future<void> _showMonthYear({
    required BuildContext context,
  }) async {
    final selected = await showMonthPicker(
      context: context,
      initialDate: leaveController.selected ?? DateTime.now(),
      firstDate: DateTime(2019),
      lastDate: DateTime(2030),
    );
    if (selected != null) {
      final selectedMonth = selected.month;
      final selectedYear = selected.year;

      setState(() {
        leaveController.selected = selected;
        leaveController.getLeaveRequestData(
          leaveController.selected!.month.toString(),
          leaveController.selected!.year.toString(),
        );
      });
    }
  }
}
