// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/scheduler.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:intl/intl.dart';
// import 'package:motion_tab_bar/MotionTabBarController.dart';
// import 'package:percent_indicator/circular_percent_indicator.dart';
// import '../../common/app_colors.dart';
// import '../../common/app_font_size.dart';
// import '../../common/custom_drawer.dart';
// import '../../common/display_loader.dart';
// import '../../common/utils.dart';
// import '../../controller/attedance_controller.dart';
// import '../../controller/dasboard_controller.dart';
// import '../../controller/timer_controller.dart';
//
// class DashBoardScreen extends StatefulWidget {
//   @override
//   _DashBoardScreenState createState() => _DashBoardScreenState();
// }
//
// class _DashBoardScreenState extends State<DashBoardScreen>
//     with TickerProviderStateMixin {
//   DashBoardController _dashBoardController = Get.put(DashBoardController());
//
//   AttendanceController _attendanceController = Get.put(AttendanceController());
//   TimerController timerController = Get.find<TimerController>();
//   MotionTabBarController? _motionTabBarController;
//   late TabController _tabController;
//   final DateFormat dateFormatter = DateFormat('yyyy-MM-dd');
//
//   Utils utils = Utils();
//   final RxBool isClockedIn = false.obs;
//   final RxBool isSwitchEnabled = true.obs;
//   RxString clockInTime = "00:00".obs;
//   RxString clockOutTime = "00:00".obs;
//   RxBool visit = false.obs;
//   var OutTime = "00:00";
//   var InTime = "00:00";
//   bool order = false;
//   var IsNoOrder = 0;
//
//   DateTime? lastCheckInDate;
//   DateTime currentDate = DateTime.now();
//
//   String switchStatus = "enabled";
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     GetStorage().read('UserID');
//     fetchLocation();
//     _tabController = TabController(length: 2, vsync: this);
//
//     _tabController.addListener(() {
//       if (_tabController.indexIsChanging) {
//         // Call API based on the selected tab index
//         if (_tabController.index == 0) {
//           SchedulerBinding.instance.scheduleFrameCallback((_) {
//             _dashBoardController.currentMonthDashBoardCall("True");
//           });
//         } else if (_tabController.index == 1) {
//           SchedulerBinding.instance.scheduleFrameCallback((_) {
//             _dashBoardController.currentMonthDashBoardCall("False");
//           });
//         }
//       }
//     });
//
//     checkAndResetLastCheckInDate();
//     checkAndResetLastBreakCheckInDate();
//     _motionTabBarController = MotionTabBarController(
//       initialIndex: 1,
//       length: 5,
//       vsync: this,
//     );
//
//     print("Lat1 + ${GetStorage().read('lat')}");
//     print("Long1 + ${GetStorage().read('long')}");
//
//     print("user_id + ${GetStorage().read('UserID')}");
//
//     SchedulerBinding.instance.scheduleFrameCallback((_) {
//       _dashBoardController.currentMonthDashBoardCall("True");
//     });
//   }
//
//   String getTimeString() {
//     final now = DateTime.now();
//     final formattedTime = DateFormat.jm().format(now);
//     return formattedTime;
//   }
//
//   void checkAndResetLastCheckInDate() {
//     if (_attendanceController.lastCheckInDate == null ||
//         !isSameDay(_attendanceController.lastCheckInDate!,
//             _attendanceController.currentDate)) {
//       _attendanceController.lastCheckInDate = _attendanceController.currentDate;
//
//       if (GetStorage().read("lastClockOutDate") !=
//           _attendanceController.currentDate) {
//         setState(() {
//           _attendanceController.clockOutTime.value = "00:00";
//           _attendanceController.clockInTime.value = "00:00";
//         });
//       }
//     }
//   }
//
//   void checkAndResetLastBreakCheckInDate() {
//     if (_attendanceController.lastBreakCheckInDate == null ||
//         !isSameDay(_attendanceController.lastBreakCheckInDate!,
//             _attendanceController.currentDate)) {
//       _attendanceController.lastBreakCheckInDate =
//           _attendanceController.lastBreakCheckInDate;
//
//       if (GetStorage().read("lastBreakClockOutDate") !=
//           _attendanceController.lastBreakCheckInDate) {
//         setState(() {
//           _attendanceController.breakClockOutTime.value = "00:00";
//           _attendanceController.breakClockInTime.value = "00:00";
//         });
//       }
//     }
//   }
//
//   bool isSameDay(DateTime date1, DateTime date2) {
//     return date1.year == date2.year &&
//         date1.month == date2.month &&
//         date1.day == date2.day;
//   }
//
//   Future<void> _nextFollowUpDate(
//       BuildContext context, StateSetter setState) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(), // Blocks previous dates
//       lastDate: DateTime(2100), // Set a reasonable future date limit
//     );
//     if (picked != null) {
//       setState(() {
//         _dashBoardController.nextFollowupController.text =
//             DateFormat('yyyy-MM-dd').format(picked);
//       });
//     }
//   }
//
//   Future<void> fetchLocation() async {
//     try {
//       print('Fetching location...');
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//
//       if (position != null) {
//         // Save latitude and longitude in storage.
//
//         print("lat +${position.latitude}");
//         print("long +${position.longitude}");
//         GetStorage().write("lat", position.latitude);
//         GetStorage().write("long", position.longitude);
//
//         // Move to the next screen immediately after fetching the location.
//         print('Location fetched. Moving to the next screen...');
//       } else {
//         print('Location data is null.');
//       }
//     } catch (e) {
//       // Handle any errors that occur during location retrieval.
//       print('Error fetching location: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MediaQuery(
//       data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//       child: WillPopScope(
//         onWillPop: () => utils.showExitPopup(context),
//         child: Scaffold(
//           backgroundColor: AppColors.grey1,
//           appBar: AppBar(
//             backgroundColor: AppColors.appColor,
//             centerTitle: true,
//             iconTheme: IconThemeData(color: Colors.white),
//             title: Text(
//               'Dashboard',
//               style: TextStyle(
//                   color: AppColors.white,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: "roboto",
//                   fontSize: Get.width / AppFontsSize.appHeaderTextSize),
//             ),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.vertical(
//                 bottom: Radius.circular(30),
//               ),
//             ),
//           ),
//           drawer: CustomDrawer(),
//           // bottomNavigationBar: CurvedNavigationBar(
//           //   backgroundColor: Colors.transparent,
//           //   index: 0,
//           //   items: <Widget>[
//           //     Image.asset(
//           //       'assets/images/tab1.png',
//           //       color: AppColors.dash_1,
//           //       width: Get.width / 12,
//           //       height: Get.width / 16,
//           //     ),
//           //     Image.asset(
//           //       'assets/images/dash_1.png',
//           //       color: AppColors.dash_1,
//           //       width: Get.width / 12,
//           //       height: Get.width / 16,
//           //     ),
//           //     Image.asset(
//           //       'assets/images/tab2.png',
//           //       color: AppColors.dash_1,
//           //       width: Get.width / 12,
//           //       height: Get.width / 16,
//           //     ),
//           //     Image.asset(
//           //       'assets/images/dash_2.png',
//           //       color: AppColors.dash_1,
//           //       width: Get.width / 12,
//           //       height: Get.width / 16,
//           //     ),
//           //     Image.asset(
//           //       'assets/images/tab5.png',
//           //       color: AppColors.dash_1,
//           //       width: Get.width / 12,
//           //       height: Get.width / 16,
//           //     ),
//           //   ],
//           //   onTap: (index) {
//           //     if (index == 0) {
//           //       Get.offAll(() => DashBoardScreen());
//           //     } else if (index == 1) {
//           //       Get.offAll(() => RequireMentScreen());
//           //     } else if (index == 2) {
//           //       Get.offAll(() => PaymentScreen());
//           //     } else if (index == 3) {
//           //       Get.offAll(() => SalesScreen());
//           //     } else if (index == 4) {
//           //       Get.offAll(() => SiteVisitScreen());
//           //     }
//           //   },
//           // ),
//           body: Stack(
//             children: [
//               Obx(() {
//                 if (_dashBoardController.isLoading.value) {
//                   return displayLoader();
//                 } else {
//                   if (_dashBoardController.currentMonthDashboardModel.isEmpty) {
//                     return Center(child: Text('No data'));
//                   } else {
//                     return ListView.builder(
//                       itemCount: _dashBoardController
//                           .currentMonthDashboardModel.length,
//                       itemBuilder: (context, index) {
//                         var item = _dashBoardController
//                             .currentMonthDashboardModel[index];
//
//                         _attendanceController.outTime =
//                             item.data!.attendance!.endTime.toString();
//
//                         _attendanceController.inTime =
//                             item.data!.attendance!.startTime.toString();
//
//                         _attendanceController.breakOutTime =
//                             item.data!.attendance!.lunchEndTime.toString();
//
//                         _attendanceController.breakInTime =
//                             item.data!.attendance!.lunchStartTime.toString();
//
//                         if (_attendanceController.inTime.toString().isEmpty ||
//                             _attendanceController.outTime.toString().isEmpty) {
//                           _attendanceController.switchStatus =
//                               "enabled"; // Enable the switch if OutTime is "00:00"
//                         } else {
//                           _attendanceController.switchStatus =
//                               "disabled"; // Disable the switch if OutTime is not "00:00"
//                         }
//
//                         if (_attendanceController.breakInTime
//                                 .toString()
//                                 .isEmpty ||
//                             _attendanceController.breakOutTime
//                                 .toString()
//                                 .isEmpty) {
//                           _attendanceController.breakSwitchStatus =
//                               "enabled"; // Enable the switch if OutTime is "00:00"
//                           print("test_break_time");
//                         } else {
//                           _attendanceController.breakSwitchStatus =
//                               "disabled"; // Disable the switch if OutTime is not "00:00"
//                           print("test_break_time_2");
//                         }
//
//                         return Column(
//                           children: [
//
//                             Container(
//                               margin: EdgeInsets.only(
//                                   left: Get.width / 20,
//                                   top: Get.width / 40,
//                                   right: Get.width / 20),
//                               child: Column(
//                                 children: [
//                                   Obx(
//                                         () => Container(
//                                       decoration: BoxDecoration(
//                                         color: AppColors.white,
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color:
//                                             Colors.grey.withOpacity(0.1),
//                                             spreadRadius: 5,
//                                             blurRadius: 7,
//                                             offset: Offset(0,
//                                                 3), // changes position of shadow
//                                           ),
//                                         ],
//                                         borderRadius: BorderRadius.circular(
//                                             Get.width / 15),
//                                       ),
//                                       width: Get.width / 1.1,
//                                       height: Get.width / 2.1,
//                                       padding: EdgeInsets.only(
//                                           left: Get.width / 28,
//                                           top: Get.width / 26,
//                                           bottom: Get.width / 26),
//                                       child: Column(
//                                         mainAxisAlignment:
//                                         MainAxisAlignment.start,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               RichText(
//                                                 text: TextSpan(
//                                                   children: [
//                                                     TextSpan(
//                                                       text: 'Attendance',
//                                                       style: TextStyle(
//                                                           color:
//                                                           AppColors.grey,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appRegularTextSiz5,
//                                                           fontWeight:
//                                                           FontWeight.bold,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing: 1.0),
//                                                     ),
//                                                     TextSpan(
//                                                       text:
//                                                       '${_attendanceController.inTime.toString().isEmpty || _attendanceController.outTime.toString().isEmpty ? ' In' : ' Out'}',
//                                                       style: TextStyle(
//                                                           color: _attendanceController
//                                                               .isClockedIn
//                                                               .value
//                                                               ? AppColors
//                                                               .green
//                                                               : Colors
//                                                               .greenAccent,
//                                                           fontWeight:
//                                                           FontWeight.bold,
//                                                           fontSize: Get.width /
//                                                               AppFontsSize
//                                                                   .appRegularTextSiz5,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing:
//                                                           1.0 // Change to your desired colors
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               SizedBox(
//                                                 width: Get.width / 4,
//                                               ),
//                                               Switch(
//                                                 value: _attendanceController
//                                                     .switchStatus ==
//                                                     "enabled",
//                                                 onChanged: (value) {
//                                                   if (_attendanceController
//                                                       .outTime
//                                                       .toString() !=
//                                                       "00:00" &&
//                                                       _attendanceController
//                                                           .inTime
//                                                           .toString() !=
//                                                           "00:00" &&
//                                                       _attendanceController
//                                                           .outTime
//                                                           .toString()
//                                                           .isNotEmpty) {
//                                                     return; // Do nothing if the switch is disabled
//                                                   }
//
//                                                   setState(() {
//                                                     if (_attendanceController
//                                                         .inTime ==
//                                                         "00:00" ||
//                                                         _attendanceController
//                                                             .outTime ==
//                                                             "00:00" ||
//                                                         _attendanceController
//                                                             .breakOutTime ==
//                                                             "00:00" ||
//                                                         _attendanceController
//                                                             .breakInTime ==
//                                                             "00:00") {
//                                                       _attendanceController
//                                                           .attendanceCall();
//                                                     } else if ((_attendanceController
//                                                         .breakOutTime
//                                                         .isNotEmpty &&
//                                                         _attendanceController
//                                                             .breakOutTime !=
//                                                             "00:00") &&
//                                                         (_attendanceController
//                                                             .breakInTime
//                                                             .isEmpty ||
//                                                             _attendanceController
//                                                                 .breakInTime ==
//                                                                 "00:00")) {
//                                                       Get.snackbar(
//                                                         'Alert',
//                                                         "Please break in.",
//                                                         colorText:
//                                                         AppColors.white,
//                                                         backgroundColor:
//                                                         AppColors
//                                                             .appColor,
//                                                         messageText: Text(
//                                                           "Please break in.",
//                                                           style: TextStyle(
//                                                             fontWeight:
//                                                             FontWeight
//                                                                 .bold,
//                                                             color: AppColors
//                                                                 .white,
//                                                           ),
//                                                         ),
//                                                       );
//                                                     } else {
//                                                       if ((_attendanceController
//                                                           .breakOutTime
//                                                           .isNotEmpty &&
//                                                           _attendanceController
//                                                               .breakOutTime !=
//                                                               "00:00") &&
//                                                           (_attendanceController
//                                                               .breakInTime
//                                                               .isEmpty ||
//                                                               _attendanceController
//                                                                   .breakInTime ==
//                                                                   "00:00")) {
//                                                         Get.snackbar(
//                                                           'Alert',
//                                                           "Please break in.",
//                                                           colorText:
//                                                           AppColors.white,
//                                                           backgroundColor:
//                                                           AppColors
//                                                               .appColor,
//                                                           messageText: Text(
//                                                             "Please break in.",
//                                                             style: TextStyle(
//                                                               fontWeight:
//                                                               FontWeight
//                                                                   .bold,
//                                                               color: AppColors
//                                                                   .white,
//                                                             ),
//                                                           ),
//                                                         );
//                                                       } else {
//                                                         _attendanceController
//                                                             .attendanceCall();
//                                                       }
//                                                     }
//
//                                                     if (_attendanceController
//                                                         .inTime
//                                                         .toString()
//                                                         .isEmpty ||
//                                                         _attendanceController
//                                                             .outTime
//                                                             .toString()
//                                                             .isEmpty) {
//                                                       setState(() {
//                                                         _attendanceController
//                                                             .switchStatus =
//                                                         "disabled";
//                                                       });
//                                                       print(
//                                                           'Switch Button is ON');
//                                                     } else {
//                                                       setState(() {
//                                                         _attendanceController
//                                                             .switchStatus =
//                                                         "enabled";
//                                                       });
//                                                       print(
//                                                           'Switch Button is OFF');
//                                                     }
//
//                                                     if (_attendanceController
//                                                         .outTime
//                                                         .toString() !=
//                                                         "00:00") {
//                                                       setState(() {
//                                                         _attendanceController
//                                                             .switchStatus =
//                                                         "disabled";
//                                                       });
//                                                     }
//                                                   });
//                                                 },
//                                                 activeTrackColor:
//                                                 _attendanceController
//                                                     .inTime
//                                                     .toString()
//                                                     .isEmpty ||
//                                                     _attendanceController
//                                                         .outTime
//                                                         .toString()
//                                                         .isEmpty
//                                                     ? AppColors.appColor
//                                                     : Colors.grey,
//                                               )
//                                             ],
//                                           ),
//                                           Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment.spaceEvenly,
//                                             children: [
//                                               Column(
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       Image.asset(
//                                                         'assets/images/in_time.png',
//                                                         width: Get.width / 12,
//                                                         height:
//                                                         Get.width / 12,
//                                                       ),
//                                                       SizedBox(
//                                                         width: Get.width / 85,
//                                                       ),
//                                                       Text(
//                                                         "In Time",
//                                                         style: TextStyle(
//                                                           color:
//                                                           AppColors.grey,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appTitleHeaderTextSize,
//                                                           fontFamily:
//                                                           "sans-serif",
//                                                           letterSpacing: 1.0,
//                                                         ),
//                                                       )
//                                                     ],
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       SizedBox(
//                                                         width: Get.width / 10,
//                                                       ),
//                                                       Text(
//                                                         textAlign:
//                                                         TextAlign.center,
//                                                         _attendanceController
//                                                             .inTime ==
//                                                             "00:00" ||
//                                                             _attendanceController
//                                                                 .inTime
//                                                                 .toString()
//                                                                 .isEmpty
//                                                             ? "00:00"
//                                                             : "${_attendanceController.inTime.toString()}",
//                                                         style: TextStyle(
//                                                           color:
//                                                           AppColors.black,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appRegularTextSize,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing: 1.0,
//                                                         ),
//                                                       )
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                               Container(
//                                                 width: 0.5,
//                                                 height: Get.width / 4,
//                                                 color: Colors.grey,
//                                               ),
//                                               Column(
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       Image.asset(
//                                                         'assets/images/out_time.png',
//                                                         width: Get.width / 12,
//                                                         height:
//                                                         Get.width / 12,
//                                                       ),
//                                                       SizedBox(
//                                                         width: Get.width / 85,
//                                                       ),
//                                                       Text(
//                                                         "Out Time",
//                                                         style: TextStyle(
//                                                           color:
//                                                           AppColors.grey,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appTitleHeaderTextSize,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing: 1.0,
//                                                         ),
//                                                       )
//                                                     ],
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       SizedBox(
//                                                         width: Get.width / 10,
//                                                       ),
//                                                       if (GetStorage().read(
//                                                           "lastClockOutDate") !=
//                                                           _attendanceController
//                                                               .currentDate)
//                                                         Text(
//                                                           _attendanceController
//                                                               .outTime ==
//                                                               "00:00 " ||
//                                                               _attendanceController
//                                                                   .outTime
//                                                                   .toString()
//                                                                   .isEmpty
//                                                               ? "00:00"
//                                                               : "${_attendanceController.outTime.toString()}",
//                                                           textAlign: TextAlign
//                                                               .center,
//                                                           style: TextStyle(
//                                                             color: AppColors
//                                                                 .black,
//                                                             fontSize: Get
//                                                                 .width /
//                                                                 AppFontsSize
//                                                                     .appRegularTextSize,
//                                                             fontFamily:
//                                                             "roboto",
//                                                             letterSpacing:
//                                                             1.0,
//                                                           ),
//                                                         )
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: EdgeInsets.only(
//                                   left: Get.width / 20,
//                                   top: Get.width / 40,
//                                   right: Get.width / 20),
//                               child: Column(
//                                 children: [
//                                   Obx(
//                                         () => Container(
//                                       decoration: BoxDecoration(
//                                         color: AppColors.white,
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color:
//                                             Colors.grey.withOpacity(0.1),
//                                             spreadRadius: 5,
//                                             blurRadius: 7,
//                                             offset: Offset(0,
//                                                 3), // changes position of shadow
//                                           ),
//                                         ],
//                                         borderRadius: BorderRadius.circular(
//                                             Get.width / 15),
//                                       ),
//                                       width: Get.width / 1.1,
//                                       height: Get.width / 2.1,
//                                       padding: EdgeInsets.only(
//                                           left: Get.width / 28,
//                                           top: Get.width / 26,
//                                           bottom: Get.width / 26),
//                                       child: Column(
//                                         mainAxisAlignment:
//                                         MainAxisAlignment.start,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               RichText(
//                                                 text: TextSpan(
//                                                   children: [
//                                                     TextSpan(
//                                                       text: 'Break',
//                                                       style: TextStyle(
//                                                           color:
//                                                           AppColors.grey,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appRegularTextSiz5,
//                                                           fontWeight:
//                                                           FontWeight.bold,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing: 1.0),
//                                                     ),
//                                                     TextSpan(
//                                                       text:
//                                                       '${_attendanceController.breakInTime.toString().isEmpty || _attendanceController.breakOutTime.toString().isEmpty ? ' In' : ' Out'}',
//                                                       style: TextStyle(
//                                                           color: _attendanceController
//                                                               .isBreakClockedIn
//                                                               .value
//                                                               ? AppColors
//                                                               .green
//                                                               : Colors
//                                                               .greenAccent,
//                                                           fontWeight:
//                                                           FontWeight.bold,
//                                                           fontSize: Get.width /
//                                                               AppFontsSize
//                                                                   .appRegularTextSiz5,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing:
//                                                           1.0 // Change to your desired colors
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               SizedBox(
//                                                 width: Get.width / 2.3,
//                                               ),
//                                               Switch(
//                                                 value: _attendanceController.breakSwitchStatus == "enabled",
//                                                 onChanged: (value) {
//                                                   // Prevent break action if user hasn't clocked in
//                                                   if (_attendanceController.inTime.toString().isEmpty ||
//                                                       _attendanceController.inTime == "00:00") {
//                                                     Get.snackbar(
//                                                       'Alert',
//                                                       "Please add your attendance to break out.",
//                                                       colorText: AppColors.white,
//                                                       backgroundColor: AppColors.appColor,
//                                                       messageText: Text(
//                                                         "Please add your attendance to break out.",
//                                                         style: TextStyle(
//                                                           fontWeight: FontWeight.bold,
//                                                           color: AppColors.white,
//                                                         ),
//                                                       ),
//                                                     );
//                                                     return;
//                                                   }
//
//                                                   // Prevent break action if user has clocked out
//                                                   if (_attendanceController.outTime.toString().isNotEmpty &&
//                                                       _attendanceController.outTime != "00:00") {
//                                                     Get.snackbar(
//                                                       'Alert',
//                                                       "You are already out.",
//                                                       colorText: AppColors.white,
//                                                       backgroundColor: AppColors.appColor,
//                                                       messageText: Text(
//                                                         "You are already out.",
//                                                         style: TextStyle(
//                                                           fontWeight: FontWeight.bold,
//                                                           color: AppColors.white,
//                                                         ),
//                                                       ),
//                                                     );
//                                                     return;
//                                                   }
//
//                                                   setState(() {
//                                                     // Call breakAttendanceCall to handle break-in or break-out
//                                                     _attendanceController.breakAttendanceCall();
//
//                                                     // Update switch status based on break state
//                                                     if (_attendanceController.breakInTime.toString().isEmpty ||
//                                                         _attendanceController.breakOutTime.toString().isEmpty) {
//                                                       _attendanceController.breakSwitchStatus = "disabled";
//                                                       print('Break Switch is ON (Break In)');
//                                                     } else {
//                                                       _attendanceController.breakSwitchStatus = "enabled";
//                                                       print('Break Switch is OFF (Break Out)');
//                                                     }
//                                                   });
//                                                 },
//                                                 activeTrackColor: _attendanceController.breakInTime.toString().isEmpty ||
//                                                     _attendanceController.breakOutTime.toString().isEmpty
//                                                     ? AppColors.appColor
//                                                     : Colors.grey,
//                                               )
//                                               // Switch(
//                                               //   value: _attendanceController
//                                               //       .breakSwitchStatus ==
//                                               //       "enabled",
//                                               //   onChanged: (value) {
//                                               //     if (_attendanceController
//                                               //         .inTime
//                                               //         .toString()
//                                               //         .isEmpty ||
//                                               //         _attendanceController
//                                               //             .inTime ==
//                                               //             "00:00") {
//                                               //       Get.snackbar(
//                                               //         'Alert',
//                                               //         "Please add your attendance to break out.",
//                                               //         colorText:
//                                               //         AppColors.white,
//                                               //         backgroundColor:
//                                               //         AppColors.appColor,
//                                               //         messageText: Text(
//                                               //           "Please add your attendance to break out.",
//                                               //           style: TextStyle(
//                                               //             fontWeight:
//                                               //             FontWeight.bold,
//                                               //             color:
//                                               //             AppColors.white,
//                                               //           ),
//                                               //         ),
//                                               //       );
//                                               //     } else if ((_attendanceController
//                                               //         .outTime
//                                               //         .toString()
//                                               //         .isNotEmpty &&
//                                               //         _attendanceController
//                                               //             .outTime !=
//                                               //             "00:00") &&
//                                               //         (_attendanceController
//                                               //             .inTime
//                                               //             .toString()
//                                               //             .isNotEmpty &&
//                                               //             _attendanceController
//                                               //                 .inTime !=
//                                               //                 "00:00")) {
//                                               //       Get.snackbar(
//                                               //         'Alert',
//                                               //         "You are already out.",
//                                               //         colorText:
//                                               //         AppColors.white,
//                                               //         backgroundColor:
//                                               //         AppColors.appColor,
//                                               //         messageText: Text(
//                                               //           "You are already out.",
//                                               //           style: TextStyle(
//                                               //             fontWeight:
//                                               //             FontWeight.bold,
//                                               //             color:
//                                               //             AppColors.white,
//                                               //           ),
//                                               //         ),
//                                               //       );
//                                               //     } else {
//                                               //       if (_attendanceController
//                                               //           .breakInTime
//                                               //           .toString() !=
//                                               //           "00:00" &&
//                                               //           _attendanceController
//                                               //               .breakOutTime
//                                               //               .toString() !=
//                                               //               "00:00" &&
//                                               //           _attendanceController
//                                               //               .breakInTime
//                                               //               .toString()
//                                               //               .isNotEmpty) {
//                                               //         return; // Do nothing if the switch is disabled
//                                               //       }
//                                               //
//                                               //       setState(() {
//                                               //         _attendanceController
//                                               //             .breakAttendanceCall();
//                                               //
//                                               //         if (_attendanceController.breakInTime.toString().isEmpty ||
//                                               //             _attendanceController.breakOutTime.toString().isEmpty) {
//                                               //           setState(() {
//                                               //             _attendanceController
//                                               //                 .breakSwitchStatus =
//                                               //             "disabled";
//                                               //           });
//                                               //           print(
//                                               //               'Switch Button is ON');
//                                               //         } else {
//                                               //           setState(() {
//                                               //             _attendanceController
//                                               //                 .breakSwitchStatus =
//                                               //             "enabled";
//                                               //           });
//                                               //           print(
//                                               //               'Switch Button is OFF');
//                                               //         }
//                                               //
//                                               //         if (_attendanceController
//                                               //             .breakOutTime
//                                               //             .toString() !=
//                                               //             "00:00") {
//                                               //           setState(() {
//                                               //             _attendanceController
//                                               //                 .breakSwitchStatus =
//                                               //             "disabled";
//                                               //           });
//                                               //         }
//                                               //       });
//                                               //     }
//                                               //   },
//                                               //   activeTrackColor:
//                                               //   _attendanceController
//                                               //       .breakInTime
//                                               //       .toString()
//                                               //       .isEmpty ||
//                                               //       _attendanceController
//                                               //           .breakOutTime
//                                               //           .toString()
//                                               //           .isEmpty
//                                               //       ? AppColors.appColor
//                                               //       : Colors.grey,
//                                               // )
//                                             ],
//                                           ),
//                                           Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment.spaceEvenly,
//                                             children: [
//                                               Column(
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       Image.asset(
//                                                         'assets/images/in_time.png',
//                                                         width: Get.width / 12,
//                                                         height:
//                                                         Get.width / 12,
//                                                       ),
//                                                       SizedBox(
//                                                         width: Get.width / 85,
//                                                       ),
//                                                       Text(
//                                                         "In Time",
//                                                         style: TextStyle(
//                                                           color:
//                                                           AppColors.grey,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appTitleHeaderTextSize,
//                                                           fontFamily:
//                                                           "sans-serif",
//                                                           letterSpacing: 1.0,
//                                                         ),
//                                                       )
//                                                     ],
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       SizedBox(
//                                                         width: Get.width / 10,
//                                                       ),
//                                                       Text(
//                                                         textAlign:
//                                                         TextAlign.center,
//                                                         _attendanceController
//                                                             .breakInTime ==
//                                                             "00:00" ||
//                                                             _attendanceController
//                                                                 .breakInTime
//                                                                 .toString()
//                                                                 .isEmpty
//                                                             ? "00:00"
//                                                             : "${_attendanceController.breakInTime.toString()}",
//                                                         style: TextStyle(
//                                                           color:
//                                                           AppColors.black,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appRegularTextSize,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing: 1.0,
//                                                         ),
//                                                       )
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                               Container(
//                                                 width: 0.5,
//                                                 height: Get.width / 4,
//                                                 color: Colors.grey,
//                                               ),
//                                               Column(
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       Image.asset(
//                                                         'assets/images/out_time.png',
//                                                         width: Get.width / 12,
//                                                         height:
//                                                         Get.width / 12,
//                                                       ),
//                                                       SizedBox(
//                                                         width: Get.width / 85,
//                                                       ),
//                                                       Text(
//                                                         "Out Time",
//                                                         style: TextStyle(
//                                                           color:
//                                                           AppColors.grey,
//                                                           fontSize: Get
//                                                               .width /
//                                                               AppFontsSize
//                                                                   .appTitleHeaderTextSize,
//                                                           fontFamily:
//                                                           "roboto",
//                                                           letterSpacing: 1.0,
//                                                         ),
//                                                       )
//                                                     ],
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       SizedBox(
//                                                         width: Get.width / 10,
//                                                       ),
//                                                       if (GetStorage().read(
//                                                           "lastBreakClockOutDate") !=
//                                                           _attendanceController
//                                                               .currentDate)
//                                                         Text(
//                                                           _attendanceController
//                                                               .breakOutTime ==
//                                                               "00:00 " ||
//                                                               _attendanceController
//                                                                   .breakOutTime
//                                                                   .toString()
//                                                                   .isEmpty
//                                                               ? "00:00"
//                                                               : "${_attendanceController.breakOutTime.toString()}",
//                                                           textAlign: TextAlign
//                                                               .center,
//                                                           style: TextStyle(
//                                                             color: AppColors
//                                                                 .black,
//                                                             fontSize: Get
//                                                                 .width /
//                                                                 AppFontsSize
//                                                                     .appRegularTextSize,
//                                                             fontFamily:
//                                                             "roboto",
//                                                             letterSpacing:
//                                                             1.0,
//                                                           ),
//                                                         )
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         );
//                       },
//                     );
//                   }
//                 }
//               }),
//               Obx(() => _dashBoardController.isLoading.value
//                   ? displayLoader()
//                   : Container()),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class CustomAppBarClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.lineTo(0, size.height - 50);
//     path.quadraticBezierTo(
//         size.width / 2, size.height, size.width, size.height - 50);
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }
//
//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/custom_drawer.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/attedance_controller.dart';
import '../../controller/dasboard_controller.dart';
import '../../controller/timer_controller.dart';

class DashBoardScreen extends StatefulWidget {
  @override
  _DashBoardScreenState createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen>
    with TickerProviderStateMixin {
  final DashBoardController _dashBoardController = Get.put(DashBoardController());
  final AttendanceController _attendanceController = Get.put(AttendanceController());
  final TimerController timerController = Get.find<TimerController>();
  MotionTabBarController? _motionTabBarController;
  late TabController _tabController;
  final DateFormat dateFormatter = DateFormat('yyyy-MM-dd');
  final Utils utils = Utils();

  @override
  void initState() {
    super.initState();
    GetStorage().read('UserID');
    fetchLocation();
    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        if (_tabController.index == 0) {
          SchedulerBinding.instance.scheduleFrameCallback((_) {
            _dashBoardController.currentMonthDashBoardCall("True");
          });
        } else if (_tabController.index == 1) {
          SchedulerBinding.instance.scheduleFrameCallback((_) {
            _dashBoardController.currentMonthDashBoardCall("False");
          });
        }
      }
    });

    checkAndResetLastCheckInDate();
    checkAndResetLastBreakCheckInDate();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 1,
      length: 5,
      vsync: this,
    );

    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _dashBoardController.currentMonthDashBoardCall("True");
    });
  }

  void checkAndResetLastCheckInDate() {
    if (_attendanceController.lastCheckInDate == null ||
        !isSameDay(_attendanceController.lastCheckInDate!, _attendanceController.currentDate)) {
      _attendanceController.lastCheckInDate = _attendanceController.currentDate;
      if (GetStorage().read("lastClockOutDate") != _attendanceController.currentDate) {
        setState(() {
          _attendanceController.clockInTime.value = "00:00";
          _attendanceController.clockOutTime.value = "00:00";
        });
      }
    }
  }

  void checkAndResetLastBreakCheckInDate() {
    if (_attendanceController.lastBreakCheckInDate == null ||
        !isSameDay(_attendanceController.lastBreakCheckInDate!, _attendanceController.currentDate)) {
      _attendanceController.lastBreakCheckInDate = _attendanceController.currentDate;
      if (GetStorage().read("lastBreakClockOutDate") != _attendanceController.currentDate) {
        setState(() {
          _attendanceController.breakClockInTime.value = "00:00";
          _attendanceController.breakClockOutTime.value = "00:00";
        });
      }
    }
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Future<void> fetchLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      GetStorage().write("lat", position.latitude);
      GetStorage().write("long", position.longitude);
    } catch (e) {
      print('Error fetching location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: WillPopScope(
        onWillPop: () => utils.showExitPopup(context),
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          appBar: AppBar(
            backgroundColor: AppColors.appColor,
            centerTitle: true,
            iconTheme: const IconThemeData(color: Colors.white),
            title: Text(
              'Dashboard',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontFamily: "roboto",
                fontSize: Get.width / AppFontsSize.appHeaderTextSize,
              ),
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
          ),
          drawer: CustomDrawer(),
          body: Stack(
            children: [
              Obx(() {
                if (_dashBoardController.isLoading.value) {
                  return displayLoader();
                } else if (_dashBoardController.currentMonthDashboardModel.isEmpty) {
                  return const Center(child: Text('No data'));
                } else {
                  return ListView.builder(
                    itemCount: _dashBoardController.currentMonthDashboardModel.length,
                    itemBuilder: (context, index) {
                      var item = _dashBoardController.currentMonthDashboardModel[index];

                      // Update attendance times
                      _attendanceController.inTime = item.data!.attendance!.startTime.toString();
                      _attendanceController.outTime = item.data!.attendance!.endTime.toString();
                      _attendanceController.breakInTime = item.data!.attendance!.lunchStartTime.toString();
                      _attendanceController.breakOutTime = item.data!.attendance!.lunchEndTime.toString();
                      _attendanceController.absent_total = item.data!.absent!.totalAbsent.toString();
                      _attendanceController.present_total = item.data!.present!.totalPresent.toString();
                      _attendanceController.TodaysAbsents_totals = item.data!.absents!.todaysAbsent.toString();
                      _attendanceController.TodaysPresents_totals = item.data!.presents!.todaysPresent.toString();


                      // Determine switch status and label for attendance
                      bool isSwitchEnabled = _attendanceController.inTime.isNotEmpty &&
                          _attendanceController.inTime != "00:00" &&
                          (_attendanceController.outTime.isEmpty || _attendanceController.outTime == "00:00");
                      String attendanceLabel = (_attendanceController.inTime == "00:00" ||
                          _attendanceController.inTime.isEmpty) &&
                          (_attendanceController.outTime == "00:00" || _attendanceController.outTime.isEmpty)
                          ? 'Out'
                          : _attendanceController.outTime == "00:00" || _attendanceController.outTime.isEmpty
                          ? 'In'
                          : 'Out';

                      // Determine break switch status
                      bool isBreakSwitchEnabled = _attendanceController.breakInTime.isNotEmpty &&
                          _attendanceController.breakInTime != "00:00" &&
                          (_attendanceController.breakOutTime.isEmpty || _attendanceController.breakOutTime == "00:00");

                      return Column(
                        children: [
                          // Attendance Section
                          Container(
                            margin: EdgeInsets.only(
                              left: Get.width / 20,
                              top: Get.width / 40,
                              right: Get.width / 20,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 5,
                                    blurRadius: 7,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(Get.width / 15),
                              ),
                              width: Get.width / 1.1,
                              height: Get.width / 2.1,
                              padding: EdgeInsets.only(
                                left: Get.width / 28,
                                top: Get.width / 26,
                                bottom: Get.width / 26,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Attendance ',
                                              style: TextStyle(
                                                color: AppColors.grey,
                                                fontSize: Get.width / AppFontsSize.appRegularTextSiz5,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "roboto",
                                                letterSpacing: 1.0,
                                              ),
                                            ),
                                            TextSpan(
                                              text: attendanceLabel,
                                              style: TextStyle(
                                                color: attendanceLabel == 'In' ? AppColors.green : Colors.greenAccent,
                                                fontWeight: FontWeight.bold,
                                                fontSize: Get.width / AppFontsSize.appRegularTextSiz5,
                                                fontFamily: "roboto",
                                                letterSpacing: 1.0,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: Get.width / 4),
                                      Switch(
                                        value: isSwitchEnabled,
                                        onChanged: (value) {
                                          if (_attendanceController.outTime.isNotEmpty &&
                                              _attendanceController.outTime != "00:00") {
                                            return; // Disable switch if outTime is set
                                          }
                                          setState(() {
                                            _attendanceController.attendanceCall();
                                          });
                                        },
                                        activeTrackColor: isSwitchEnabled ? AppColors.appColor : Colors.grey,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                'assets/images/in_time.png',
                                                width: Get.width / 12,
                                                height: Get.width / 12,
                                              ),
                                              SizedBox(width: Get.width / 85),
                                              Text(
                                                "In Time",
                                                style: TextStyle(
                                                  color: AppColors.grey,
                                                  fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize,
                                                  fontFamily: "sans-serif",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              SizedBox(width: Get.width / 10),
                                              Text(
                                                _attendanceController.inTime == "00:00" ||
                                                    _attendanceController.inTime.isEmpty
                                                    ? "00:00"
                                                    : _attendanceController.inTime,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: AppColors.black,
                                                  fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                                  fontFamily: "roboto",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Container(
                                        width: 0.5,
                                        height: Get.width / 4,
                                        color: Colors.grey,
                                      ),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                'assets/images/out_time.png',
                                                width: Get.width / 12,
                                                height: Get.width / 12,
                                              ),
                                              SizedBox(width: Get.width / 85),
                                              Text(
                                                "Out Time",
                                                style: TextStyle(
                                                  color: AppColors.grey,
                                                  fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize,
                                                  fontFamily: "roboto",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              SizedBox(width: Get.width / 10),
                                              Text(
                                                _attendanceController.outTime == "00:00" ||
                                                    _attendanceController.outTime.isEmpty
                                                    ? "00:00"
                                                    : _attendanceController.outTime,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: AppColors.black,
                                                  fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                                  fontFamily: "roboto",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Break Section
                          Container(
                            margin: EdgeInsets.only(
                              left: Get.width / 20,
                              top: Get.width / 40,
                              right: Get.width / 20,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 5,
                                    blurRadius: 7,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(Get.width / 15),
                              ),
                              width: Get.width / 1.1,
                              height: Get.width / 2.1,
                              padding: EdgeInsets.only(
                                left: Get.width / 28,
                                top: Get.width / 26,
                                bottom: Get.width / 26,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Lunch ',
                                              style: TextStyle(
                                                color: AppColors.grey,
                                                fontSize: Get.width / AppFontsSize.appRegularTextSiz5,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "roboto",
                                                letterSpacing: 1.0,
                                              ),
                                            ),
                                            TextSpan(
                                              text: _attendanceController.breakInTime == "00:00" ||
                                                  _attendanceController.breakInTime.isEmpty
                                                  ? 'Out'
                                                  : _attendanceController.breakOutTime == "00:00" ||
                                                  _attendanceController.breakOutTime.isEmpty
                                                  ? 'In'
                                                  : 'Out',
                                              style: TextStyle(
                                                color: _attendanceController.breakInTime != "00:00" &&
                                                    _attendanceController.breakInTime.isNotEmpty &&
                                                    (_attendanceController.breakOutTime == "00:00" ||
                                                        _attendanceController.breakOutTime.isEmpty)
                                                    ? AppColors.green
                                                    : Colors.greenAccent,
                                                fontWeight: FontWeight.bold,
                                                fontSize: Get.width / AppFontsSize.appRegularTextSiz5,
                                                fontFamily: "roboto",
                                                letterSpacing: 1.0,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: Get.width / 2.3),
                                      Switch(
                                        value: isBreakSwitchEnabled,
                                        onChanged: (value) {
                                          if (_attendanceController.inTime.isEmpty ||
                                              _attendanceController.inTime == "00:00") {
                                            Get.snackbar(
                                              'Alert',
                                              "Please add your attendance to break out.",
                                              colorText: AppColors.white,
                                              backgroundColor: AppColors.appColor,
                                              messageText: Text(
                                                "Please add your attendance to break out.",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.white,
                                                ),
                                              ),
                                            );
                                            return;
                                          }
                                          if (_attendanceController.outTime.isNotEmpty &&
                                              _attendanceController.outTime != "00:00") {
                                            Get.snackbar(
                                              'Alert',
                                              "You are already out.",
                                              colorText: AppColors.white,
                                              backgroundColor: AppColors.appColor,
                                              messageText: Text(
                                                "You are already out.",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.white,
                                                ),
                                              ),
                                            );
                                            return;
                                          }
                                          setState(() {
                                            _attendanceController.breakAttendanceCall();
                                          });
                                        },
                                        activeTrackColor: isBreakSwitchEnabled ? AppColors.appColor : Colors.grey,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                'assets/images/in_time.png',
                                                width: Get.width / 12,
                                                height: Get.width / 12,
                                              ),
                                              SizedBox(width: Get.width / 85),
                                              Text(
                                                "In Time",
                                                style: TextStyle(
                                                  color: AppColors.grey,
                                                  fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize,
                                                  fontFamily: "sans-serif",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              SizedBox(width: Get.width / 10),
                                              Text(
                                                _attendanceController.breakInTime == "00:00" ||
                                                    _attendanceController.breakInTime.isEmpty
                                                    ? "00:00"
                                                    : _attendanceController.breakInTime,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: AppColors.black,
                                                  fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                                  fontFamily: "roboto",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Container(
                                        width: 0.5,
                                        height: Get.width / 4,
                                        color: Colors.grey,
                                      ),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                'assets/images/out_time.png',
                                                width: Get.width / 12,
                                                height: Get.width / 12,
                                              ),
                                              SizedBox(width: Get.width / 85),
                                              Text(
                                                "Out Time",
                                                style: TextStyle(
                                                  color: AppColors.grey,
                                                  fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize,
                                                  fontFamily: "roboto",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              SizedBox(width: Get.width / 10),
                                              Text(
                                                _attendanceController.breakOutTime == "00:00" ||
                                                    _attendanceController.breakOutTime.isEmpty
                                                    ? "00:00"
                                                    : _attendanceController.breakOutTime,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: AppColors.black,
                                                  fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                                  fontFamily: "roboto",
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: Get.width/20,),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  child: Container(
                                    decoration:
                                    BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey
                                              .withOpacity(
                                              0.1),
                                          spreadRadius: 5,
                                          blurRadius: 7,
                                          offset: Offset(0,
                                              3), // changes position of shadow
                                        ),
                                      ],
                                      color:
                                      AppColors.white,
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                          Get.width /
                                              15),
                                    ),
                                    width: Get.width / 5.0,
                                    height: Get.width / 2.3,
                                    margin: EdgeInsets.only(
                                        left:
                                        Get.width / 28,
                                        right:
                                        Get.width / 28,
                                        bottom:
                                        Get.width / 26),
                                    padding:
                                    EdgeInsets.only(
                                        left:
                                        Get.width /
                                            28,
                                        top: Get.width /
                                            26),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height:
                                          Get.width /
                                              28,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                "${_attendanceController.present_total.toString()}",
                                                style:
                                                TextStyle(
                                                  color: AppColors
                                                      .dash_4,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appTitleHeaderTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                  letterSpacing:
                                                  1.0,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height:
                                          Get.width /
                                              10,
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              decoration:
                                              BoxDecoration(),
                                              child: Image
                                                  .asset(
                                                'assets/images/tab5.png',
                                                color:
                                                AppColors
                                                    .cyan,
                                                width:
                                                Get.width /
                                                    12,
                                                height:
                                                Get.width /
                                                    16,
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                              Get.width /
                                                  45,
                                            ),
                                            Flexible(
                                              child: Text(
                                                "Total Month Present",
                                                style:
                                                TextStyle(
                                                  color: Colors
                                                      .black,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appRegularTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  onTap: () {

                                    // Get.to(OverDueFollowVisitListScreen(from: "over_due_lead_follow",));
                                  },
                                ),
                              ),
                              SizedBox(
                                  width: Get.width /130),
                              Expanded(
                                child: GestureDetector(
                                  child: Container(
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      AppColors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey
                                              .withOpacity(
                                              0.1),
                                          spreadRadius: 5,
                                          blurRadius: 7,
                                          offset: Offset(0,
                                              3), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                          Get.width /
                                              15),
                                    ),
                                    width: Get.width / 5.0,
                                    height: Get.width / 2.3,
                                    margin: EdgeInsets.only(
                                        left:
                                        Get.width / 28,
                                        right:
                                        Get.width / 28,
                                        bottom:
                                        Get.width / 26),
                                    padding:
                                    EdgeInsets.only(
                                        left:
                                        Get.width /
                                            28,
                                        top: Get.width /
                                            26),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height:
                                          Get.width /
                                              28,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                "${_attendanceController.absent_total.toString()}",
                                                style:
                                                TextStyle(
                                                  color: AppColors
                                                      .dash_1,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appTitleHeaderTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                  letterSpacing:
                                                  1.0,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height:
                                          Get.width /
                                              10,
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              decoration:
                                              BoxDecoration(),
                                              child: Image
                                                  .asset(
                                                'assets/images/tab5.png',
                                                color:
                                                AppColors
                                                    .cyan,
                                                width:
                                                Get.width /
                                                    12,
                                                height:
                                                Get.width /
                                                    16,
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                              Get.width /
                                                  45,
                                            ),
                                            Flexible(
                                              child: Text(
                                                "Total Month Absent",
                                                style:
                                                TextStyle(
                                                  color: Colors
                                                      .black,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appRegularTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  onTap: () {
                                    // Get.to(SiteVisitScreen(from: "Followup_DateVisit",));
                                    // Get.to(FollowUpVisit());
                                    // Get.to(TodayFollowVisitListScreen(from: "Followup_DateVisit",));
                                  },
                                ),
                              ),


                            ],
                          ),
                          if(GetStorage().read("DepartmentName") == "Admin" || GetStorage().read("DepartmentName") == "Manager")
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  child: Container(
                                    decoration:
                                    BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey
                                              .withOpacity(
                                              0.1),
                                          spreadRadius: 5,
                                          blurRadius: 7,
                                          offset: Offset(0,
                                              3), // changes position of shadow
                                        ),
                                      ],
                                      color:
                                      AppColors.white,
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                          Get.width /
                                              15),
                                    ),
                                    width: Get.width / 5.0,
                                    height: Get.width / 2.3,
                                    margin: EdgeInsets.only(
                                        left:
                                        Get.width / 28,
                                        right:
                                        Get.width / 28,
                                        bottom:
                                        Get.width / 26),
                                    padding:
                                    EdgeInsets.only(
                                        left:
                                        Get.width /
                                            28,
                                        top: Get.width /
                                            26),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height:
                                          Get.width /
                                              28,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                "${_attendanceController.TodaysPresents_totals.toString()}",
                                                style:
                                                TextStyle(
                                                  color: AppColors
                                                      .dash_4,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appTitleHeaderTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                  letterSpacing:
                                                  1.0,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height:
                                          Get.width /
                                              10,
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              decoration:
                                              BoxDecoration(),
                                              child: Image
                                                  .asset(
                                                'assets/images/tab5.png',
                                                color:
                                                AppColors
                                                    .cyan,
                                                width:
                                                Get.width /
                                                    12,
                                                height:
                                                Get.width /
                                                    16,
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                              Get.width /
                                                  45,
                                            ),
                                            Flexible(
                                              child: Text(
                                                "Today's Total Present",
                                                style:
                                                TextStyle(
                                                  color: Colors
                                                      .black,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appRegularTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  onTap: () {

                                    // Get.to(OverDueFollowVisitListScreen(from: "over_due_lead_follow",));
                                  },
                                ),
                              ),
                              SizedBox(
                                  width: Get.width /130),
                              Expanded(
                                child: GestureDetector(
                                  child: Container(
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      AppColors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey
                                              .withOpacity(
                                              0.1),
                                          spreadRadius: 5,
                                          blurRadius: 7,
                                          offset: Offset(0,
                                              3), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                          Get.width /
                                              15),
                                    ),
                                    width: Get.width / 5.0,
                                    height: Get.width / 2.3,
                                    margin: EdgeInsets.only(
                                        left:
                                        Get.width / 28,
                                        right:
                                        Get.width / 28,
                                        bottom:
                                        Get.width / 26),
                                    padding:
                                    EdgeInsets.only(
                                        left:
                                        Get.width /
                                            28,
                                        top: Get.width /
                                            26),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height:
                                          Get.width /
                                              28,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                "${_attendanceController.TodaysAbsents_totals.toString()}",
                                                style:
                                                TextStyle(
                                                  color: AppColors
                                                      .dash_1,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appTitleHeaderTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                  letterSpacing:
                                                  1.0,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height:
                                          Get.width /
                                              10,
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              decoration:
                                              BoxDecoration(),
                                              child: Image
                                                  .asset(
                                                'assets/images/tab5.png',
                                                color:
                                                AppColors
                                                    .cyan,
                                                width:
                                                Get.width /
                                                    12,
                                                height:
                                                Get.width /
                                                    16,
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                              Get.width /
                                                  45,
                                            ),
                                            Flexible(
                                              child: Text(
                                                "Today's Total Absent",
                                                style:
                                                TextStyle(
                                                  color: Colors
                                                      .black,
                                                  fontSize: Get
                                                      .width /
                                                      AppFontsSize
                                                          .appRegularTextSize1,
                                                  fontWeight:
                                                  FontWeight
                                                      .bold,
                                                  fontFamily:
                                                  "roboto",
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  onTap: () {
                                    // Get.to(SiteVisitScreen(from: "Followup_DateVisit",));
                                    // Get.to(FollowUpVisit());
                                    // Get.to(TodayFollowVisitListScreen(from: "Followup_DateVisit",));
                                  },
                                ),
                              ),


                            ],
                          ),
                        ],
                      );
                    },
                  );
                }
              }),
              Obx(() => _dashBoardController.isLoading.value ? displayLoader() : Container()),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomAppBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(size.width / 2, size.height, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}