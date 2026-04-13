import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shreejiindustries/UI/Loan%20Request/addLoanRequest_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/app_font_size.dart';
import 'package:shreejiindustries/common/display_loader.dart';
import 'package:shreejiindustries/controller/loan_Controller.dart';
import 'package:shreejiindustries/dashboard/dashbaord_screen.dart';

class LoanRequestList_Screen extends StatefulWidget {
  const LoanRequestList_Screen({super.key});

  @override
  State<LoanRequestList_Screen> createState() => _LoanRequestList_ScreenState();
}

class _LoanRequestList_ScreenState extends State<LoanRequestList_Screen> {
  LoanController loanController = Get.put(LoanController());
  @override
  void initState() {
    super.initState();
    // Ensure selected has a default value if null
    if (loanController.selected == null) {
      loanController.selected = DateTime.now();
    }
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      loanController.getLoanRequestData(
        loanController.selected!.month.toString(),
        loanController.selected!.year.toString(),
      );
      loanController.dateController.text =
          DateFormat('dd/MM/yyyy').format(DateTime.now());
    },);
  }

  @override
  Widget build(BuildContext context) {
    loanController.currentMonthYear =
        DateFormat.MMM().format(loanController.selected ?? DateTime.now()) +
            '/' +
            DateFormat('yyyy').format(loanController.selected ?? DateTime.now());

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
              'Loan Request List',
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
                                      '${loanController.currentMonthYear}',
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
                      if (loanController.isLoading.value) {
                        return displayLoader();
                      } else {
                        if (loanController.loanRequestList.isEmpty) {
                          return Center(
                            child: Text(
                              'No Loan data  found for\nthis selected month ',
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
                              itemCount: loanController.loanRequestList.length,
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.sizeOf(context).width / 5,
                              ),
                              itemBuilder: (context, index) {
                                final expenseList = loanController.loanRequestList[index];

                                return Column(
                                  children: expenseList.data!.map((expenseList) {
                                    DateTime expenseDate = DateFormat('dd/MM/yyyy').parse(expenseList.requestDate!);
                                    String imagePath = loanController.imageList[index % loanController.imageList.length];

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
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          Get.to(
                                                              AddLoanRequest_Screen(
                                                                from: "Edit",
                                                                LoanRequestID: expenseList.loanRequestID.toString(),
                                                                LoanRequestNo: expenseList.loanRequestNo.toString(),
                                                                Amount: expenseList.amount.toString(),
                                                                Status: expenseList.status.toString(),
                                                                Remarks: expenseList.remarks.toString(),
                                                                RequestDate: expenseList.requestDate.toString(),
                                                                LoanType: expenseList.loanType.toString(),
                                                                LoanTypeID: expenseList.loanTypeID.toString(),
                                                                Tenure: expenseList.tenure,
                                                                InstallmentAmount: expenseList.installmentAmount.toString(),

                                                              ));
                                                        },
                                                        child: Icon(
                                                          Icons.edit_note_outlined,
                                                          color: AppColors.appColor,
                                                          size: Get.width / 12,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: Get.width / 180),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Text(
                                                        expenseList.status.toString(),
                                                        maxLines: 1,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: TextStyle(
                                                          color: expenseList.status.toString() == "Pending"
                                                              ? AppColors.appColor
                                                              : expenseList.status.toString() == "Accepted"
                                                              ? Colors.green[800]
                                                              : expenseList.status.toString() == "Rejected"
                                                              ? Colors.redAccent[800]
                                                              : Colors.red,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          '${expenseList.amount}',
                                                          style: TextStyle(
                                                            color: AppColors.orange,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                            fontFamily: "roboto",
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: Get.width / 180),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          '${expenseList.remarks}',
                                                          style: TextStyle(
                                                            color: AppColors.black,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                            fontFamily: "roboto",
                                                          ),
                                                        ),
                                                      ),
                                                      if (expenseList.status.toString() == "Pending")
                                                        Padding(
                                                          padding: EdgeInsets.only(
                                                            right: Get.width / 44,
                                                            bottom: Get.width / 89,
                                                            top: Get.width / 89,
                                                          ),
                                                          child: CircleAvatar(
                                                            maxRadius: Get.width / 22,
                                                            child: IconButton(
                                                              onPressed: () {
                                                                // GetStorage().write("BookingID", bookingData.bookingID.toString());
                                                                Get.defaultDialog(
                                                                  title: expenseList.loanRequestNo.toString(),
                                                                  middleText:
                                                                  "Are you sure you want to delete ${expenseList.loanRequestNo}?",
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
                                                                          loanController.deleteLoanRequestCAll(expenseList.loanRequestID.toString());
                                                                          print("Deleted advance request: ${expenseList.loanRequestID}");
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
                                                              icon: Icon(
                                                                Icons.delete,
                                                                color: AppColors.red,
                                                                size: Get.width / 22,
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
              Get.to(AddLoanRequest_Screen(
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
      initialDate: loanController.selected ?? DateTime.now(),
      firstDate: DateTime(2019),
      lastDate: DateTime(2030),
    );
    if (selected != null) {
      final selectedMonth = selected.month;
      final selectedYear = selected.year;

      setState(() {
        loanController.selected = selected;
        loanController.getLoanRequestData(
          loanController.selected!.month.toString(),
          loanController.selected!.year.toString(),
        );
      });
    }
  }
}
