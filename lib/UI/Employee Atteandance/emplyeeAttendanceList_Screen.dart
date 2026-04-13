import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/app_font_size.dart';
import 'package:shreejiindustries/common/display_loader.dart';
import 'package:shreejiindustries/controller/employeeAttendance_Controller.dart';
import 'package:shreejiindustries/dashboard/dashbaord_screen.dart';

class Employee_AttendanceList_Screen extends StatefulWidget {
  const Employee_AttendanceList_Screen({super.key});

  @override
  State<Employee_AttendanceList_Screen> createState() =>
      _Employee_AttendanceList_ScreenState();
}

class _Employee_AttendanceList_ScreenState
    extends State<Employee_AttendanceList_Screen> {
  EmployeeController employeeController = EmployeeController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    employeeController.getAttendanceDetails();
  }
  @override
  Widget build(BuildContext context) {
    employeeController.currentMonthYear =
        DateFormat.MMM().format(employeeController.selectedDate) +
            '/' +
            DateFormat('yyyy').format(employeeController.selectedDate);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: Text(
          "Attendance Details",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () => Get.to(() => DashBoardScreen()),
          icon: Icon(CupertinoIcons.back, color: AppColors.white),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Obx(() {
            if (employeeController.isLoading.value) {
              return displayLoader();
            } else {
              if (employeeController.attendanceDetails.isEmpty) {
                return Center(child: Text("No Data Found"));
              } else {
                return Scrollbar(
                  thickness: 8,
                  thumbVisibility: true,
                  interactive: true,
                  trackVisibility: true,
                  radius: Radius.circular(10),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Table header
                          SizedBox(height: Get.width/22,),
                          Table(
                            // border: TableBorder.all(),
                            // columnWidths: const {
                            //   0: FixedColumnWidth(80),
                            //   1: FixedColumnWidth(80),
                            //   2: FixedColumnWidth(80),
                            //   3: FixedColumnWidth(80),
                            // },
                            children: [
                              TableRow(
                                decoration: BoxDecoration(color: AppColors.appColor),
                                children: [
                                  Padding(
                                    padding:  EdgeInsets.all(8.0),
                                    child: Text("      DATE", style: TextStyle(
                                        color: AppColors.white,
                                        fontWeight: FontWeight.bold)),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("        IN", style: TextStyle(
                                        color: AppColors.white,
                                        fontWeight: FontWeight.bold)),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("      OUT", style: TextStyle(
                                        color: AppColors.white,
                                        fontWeight: FontWeight.bold)),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("      P/A", style: TextStyle(
                                        color: AppColors.white,
                                        fontWeight: FontWeight.bold
                                    )),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // Table data
                          SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Table(
                              // border: TableBorder.all(),
                              // columnWidths: const {
                              //   0: FixedColumnWidth(80),
                              //   1: FixedColumnWidth(80),
                              //   2: FixedColumnWidth(80),
                              //   3: FixedColumnWidth(80),
                              // },
                              children: employeeController.attendanceDetails.map((attendance) {
                                return TableRow(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("         ${attendance.data![0].dDate ?? ''}",
                                          style: TextStyle(

                                              fontWeight: FontWeight.bold
                                          )
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("     ${attendance.data![0].inTime ?? '00:00'}",
                                          style: TextStyle(

                                              fontWeight: FontWeight.bold
                                          )
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("     ${attendance.data![0].outTime ?? '00:00'}",
                                          style: TextStyle(

                                              fontWeight: FontWeight.bold
                                          )
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                       "        ${ attendance.data![0].present ?? ''}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: attendance.data![0].present == 'P'
                                              ? Colors.green
                                              : Colors.red,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
            }
          }),
        ],
      ),
    );
  }

  Future<void> _showMonthYear({required BuildContext context}) async {
    final selected = await showMonthPicker(
      context: context,
      initialDate: employeeController.selectedDate,
      firstDate: DateTime(2019),
      lastDate: DateTime(2030),
    );
    if (selected != null) {
      setState(() {
        employeeController.selectedDate = selected;
        // employeeController.getTaskEntryListData(
        //   selected.month.toString(),
        //   selected.year.toString(),
        // );
      });
    }
  }
}
