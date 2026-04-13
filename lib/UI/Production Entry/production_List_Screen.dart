import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shreejiindustries/UI/Production%20Entry/add_Production_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/app_font_size.dart';
import 'package:shreejiindustries/common/display_loader.dart';
import 'package:shreejiindustries/controller/production_Controller.dart';
import 'package:shreejiindustries/dashboard/dashbaord_screen.dart';

class Production_List_Screen extends StatefulWidget {
  const Production_List_Screen({super.key});

  @override
  State<Production_List_Screen> createState() => _Production_List_ScreenState();
}

class _Production_List_ScreenState extends State<Production_List_Screen> {
  ProductionController productionController = Get.put(ProductionController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (productionController.selected == null) {
        productionController.selected = DateTime.now();
      }
      productionController.getProductionData(
        productionController.selected!.month.toString(),
        productionController.selected!.year.toString(),
      );
    },);
  }
  @override
  Widget build(BuildContext context) {
    productionController.currentMonthYear =
        DateFormat.MMM().format(productionController.selected ?? DateTime.now()) +
            '/' +
            DateFormat('yyyy').format(productionController.selected ?? DateTime.now());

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
              'Production List',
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
                                      '${productionController.currentMonthYear}',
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
                      if (productionController.isLoading.value) {
                        return displayLoader();
                      } else {
                        if (productionController.productionList.isEmpty) {
                          return Center(
                            child: Text(
                              'No Production data  found for\nthis selected month ',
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
                              itemCount: productionController.productionList.length,
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.sizeOf(context).width / 5,
                              ),
                              itemBuilder: (context, index) {
                                final productionList = productionController.productionList[index];

                                return Column(
                                  children: productionList.data!.map((productionListData) {
                                    DateTime productionDate = DateFormat('dd/MM/yyyy').parse(productionListData.productionDate!);
                                    String imagePath = productionController.imageList[index % productionController.imageList.length];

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
                                                          '${DateFormat('dd').format(productionDate)}',
                                                          style: TextStyle(
                                                            fontSize: 18,
                                                            color: Colors.deepOrange,
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                        ),
                                                        Text(
                                                          '${DateFormat('MMM,yyyy').format(productionDate)}',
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
                                                    children: [
                                                      // Text("Company Name :",    style: TextStyle(
                                                      //   color: AppColors.grey,
                                                      //   fontWeight: FontWeight.bold,
                                                      //   fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                      //   fontFamily: "roboto",
                                                      // ),),
                                                      Text("${productionListData.customerName}",
                                                        style: TextStyle(
                                                          color: AppColors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Divider(),
                                                  Row(

                                                    children: [
                                                      Text("Machine : ",    style: TextStyle(
                                                        color: AppColors.grey,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: Get.width / 26,
                                                        fontFamily: "roboto",
                                                      ),),
                                                      Text(
                                                        ' ${productionListData.machineName}',
                                                        style: TextStyle(
                                                          color: AppColors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: Get.width / 26,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),

                                                    ],
                                                  ),

                                                  Row(

                                                    children: [
                                                      Text("Sr. To      :  ",    style: TextStyle(
                                                        color: AppColors.grey,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: Get.width / 26,
                                                        fontFamily: "roboto",
                                                      ),),
                                                      Text(
                                                        '${productionListData.toSrNo}',
                                                        style: TextStyle(
                                                          color: AppColors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),

                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text("Sr. From : ",    style: TextStyle(
                                                        color: AppColors.grey,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: Get.width / 26,
                                                        fontFamily: "roboto",
                                                      ),),
                                                      Text(
                                                        ' ${productionListData.fromSrNo}',
                                                        style: TextStyle(
                                                          color: AppColors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),

                                                    ],
                                                  ),
                                                  // Row(
                                                  //   children: [
                                                  //     Text("C. No : ",    style: TextStyle(
                                                  //       color: AppColors.grey,
                                                  //       fontWeight: FontWeight.bold,
                                                  //       fontSize: Get.width / 26,
                                                  //       fontFamily: "roboto",
                                                  //     ),),
                                                  //     Text(
                                                  //       ' ${productionListData.cNo}',
                                                  //       style: TextStyle(
                                                  //         color: AppColors.black,
                                                  //         fontWeight: FontWeight.bold,
                                                  //         fontSize: Get.width / AppFontsSize.appRegularTextSize1,
                                                  //         fontFamily: "roboto",
                                                  //       ),
                                                  //     ),
                                                  //
                                                  //   ],
                                                  // ),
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
              Get.to(Add_Production_Screen(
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
      initialDate: productionController.selected ?? DateTime.now(),
      firstDate: DateTime(2019),
      lastDate: DateTime(2030),
    );
    if (selected != null) {
      final selectedMonth = selected.month;
      final selectedYear = selected.year;

      setState(() {
        productionController.selected = selected;
        productionController.getProductionData(
          productionController.selected!.month.toString(),
          productionController.selected!.year.toString(),
        );
      });
    }
  }
}
