import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shreejiindustries/authitication/login_screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'app_font_size.dart';

class Utils {

  String companyValue = '--Select--';
  String companyID = "";
  var salary = "0";
  List<String> list = [
    'Developer',
    'Designer',
    'Consultant',
    'Student',
  ];
  Future<bool> showExitPopup(BuildContext context) async {
    bool exitConfirmed = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Exit App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: MediaQuery.sizeOf(context).width / 20,
            fontFamily: "Sans",
            color: Colors.black,
          ),
        ),
        content: Text(
          'Do You Want To Exit The App?',
          style: TextStyle(
            fontSize: MediaQuery.sizeOf(context).width / 25,
            fontFamily: "Sans",
            color: Colors.black,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (Platform.isAndroid) {
                SystemNavigator.pop(); // Closes the app on Android
              } else if (Platform.isIOS) {
                exit(0); // Closes the app on iOS
              }
            },
            child: Text(
              "Yes",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "Roboto",
                fontSize: MediaQuery.sizeOf(context).width / 25,
              ),
            ),
            style: TextButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: Text(
              "No",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "Roboto",
                fontSize: MediaQuery.sizeOf(context).width / 25,
              ),
            ),
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );

    return exitConfirmed ?? false;
  }
  showSnackBar(BuildContext context, String message, Color backgroundColor, {Duration duration = const Duration(seconds: 3)}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            color: Colors.white,
            fontSize: Get.width / AppFontsSize.appRegularTextSize,
            fontFamily: 'roboto',
            fontWeight: FontWeight.w400,
          ),
        ),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating, // Makes snackbar float above content
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Get.width / 30), // Rounded corners
        ),
        margin: EdgeInsets.symmetric(
          horizontal: Get.width / 20,
          vertical: Get.width / 20,
        ),
        elevation: 6, // Shadow effect
      ),
    );
  }

  void showLogOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final bottomSheetContext = context;
        return AlertDialog(
          title: Text("Alert",
              style: TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                fontFamily: "roboto",
              )
          ),
          content: Text("Are you sure you want to logout?",
              style: TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize1,
                fontFamily: "roboto",
              )),
          actions: [
            Container(
              width: MediaQuery.sizeOf(context).width / 5,
              height: MediaQuery.sizeOf(context).width / 10,
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
              ),
              child: TextButton(
                onPressed: () async {
                  Navigator.of(bottomSheetContext).pop();
                  GetStorage().erase();
                  Get.offAll(LoginScreen());
                },
                child: Text(
                  "Yes",
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: "roboto",
                    fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                  ),
                ),
              ),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width / 5,
              height: MediaQuery.sizeOf(context).width / 10,
              decoration: BoxDecoration(
                color: AppColors.appColor,
                borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
              ),
              child: TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                },
                child: Text(
                  "No",
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: "roboto",
                    fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String getFinancialYear() {
    final now = DateTime.now();
    final year = now.year;
    final month = now.month;
    int startYear;
    int endYear;

    if (month >= 4) {
      // If the current month is April or later, the financial year starts this year
      startYear = year;
      endYear = year + 1;
    } else {
      // If the current month is before April, the financial year started last year
      startYear = year - 1;
      endYear = year;
    }

    // Format as YYYYYY (full startYear and last two digits of endYear)
    final endYearShort = endYear % 100;
    return '${startYear.toString()}${endYearShort.toString().padLeft(2, '0')}';
  }

  void showDeleteDialog({
    required BuildContext context,
    required String id,
    required VoidCallback onYesPressed,
    required VoidCallback onNoPressed,
    required String name,
  }) {
    Get.defaultDialog(
      title: "Delete ${name}",
      middleText: "Are you sure you want to delete this ${name}",
      actions: [
        Container(
          width: MediaQuery.sizeOf(context).width / 5,
          height: MediaQuery.sizeOf(context).width / 10,
          decoration: BoxDecoration(
            color: AppColors.appColor,
            borderRadius:
            BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
          ),
          child: TextButton(
            onPressed: onYesPressed,
            child: Text(
              "Yes",
              style: TextStyle(
                color: AppColors.white,
                fontFamily: "roboto",
                fontSize: MediaQuery.sizeOf(context).width /
                    AppFontsSize.appRegularTextSize,
              ),
            ),
          ),
        ),
        Container(
          width: MediaQuery.sizeOf(context).width / 5,
          height: MediaQuery.sizeOf(context).width / 10,
          decoration: BoxDecoration(
            color: AppColors.appColor,
            borderRadius:
            BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
          ),
          child: TextButton(
            onPressed: onNoPressed,
            child: Text(
              "No",
              style: TextStyle(
                color: AppColors.white,
                fontFamily: "roboto",
                fontSize: MediaQuery.sizeOf(context).width /
                    AppFontsSize.appRegularTextSize,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildLabel(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
            fontSize: Get.width / AppFontsSize.appRegularTextSize,
            fontFamily: "roboto",
          ),
        ),
      ],
    );
  }

  Widget buildSizeBox(){
    return SizedBox(
      height: Get.height/80,
    );
  }
  Widget buildTextField({
    required TextEditingController controller,
    GestureTapCallback? onTap,
    String? hintText,
    String? label,
    int? maxLines,
    int? maxLength,
    Color? color,
    bool readOnly = false,
    final ValueChanged<String>? onChanged,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter> inputFormatters = const [],
    bool obscureText = false,
    bool passwordVisible = false,
    VoidCallback? onSuffixIconTap,
    FocusNode? focusNode,
    Function(String)? onSubmitted,
    textInputAction
  }) {
    return TextFormField(
      focusNode: focusNode,
      onFieldSubmitted: onSubmitted,
      maxLines: maxLines,
      maxLength: maxLength,
      autofocus: false,
      controller: controller,
      onChanged: onChanged,
      readOnly: readOnly,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      onTap: onTap,
      obscureText: obscureText,
      decoration: InputDecoration(
        focusColor: color,
        labelText: label,
        hintText: hintText,
        labelStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: Get.width / 28),
        fillColor:color,
        filled: true,
        // hintText: hintText,
        suffixIcon: obscureText
            ? GestureDetector(
          onTap: onSuffixIconTap,
          child: Padding(
            padding: EdgeInsets.only(right: Get.width / 18),
            child: SizedBox(
              height: Get.width / 28,
              width: Get.width / 28,
              child: passwordVisible
                  ? Icon(
                Icons.visibility_sharp,
                color: AppColors.appColor,
              )
                  : Icon(
                Icons.visibility_off,
                color: AppColors.appColor,
              ),
            ),
          ),
        )
            : null, // Hide the suffixIcon if it's not a password field
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blueAccent),
          borderRadius: BorderRadius.circular(Get.width / 28),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Colors.black26),
          borderRadius: BorderRadius.circular(Get.width / 28),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Colors.purple),
          borderRadius: BorderRadius.circular(Get.width / 28),
        ),

        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black87),
          borderRadius: BorderRadius.circular(Get.width / 28),
        ),
      ),
    );
  }

  TextStyle heading = GoogleFonts.oxygen(
    fontSize: Get.width / 12,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );
  TextStyle subheading = GoogleFonts.lato(
    fontSize: Get.width / 15,
    // fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
  TextStyle bodyhader = GoogleFonts.roboto(
    fontSize: Get.width / 18,
    fontWeight: FontWeight.normal,
    color: Colors.white,
  );

  TextStyle button = GoogleFonts.lato(
    fontSize: Get.width / 26,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );
  TextStyle text = GoogleFonts.oxygen(
    fontSize: Get.width / 22,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  TextStyle text1 = GoogleFonts.lato(
    fontSize: Get.width / 19,
    fontWeight: FontWeight.w600,
    color: Colors.orange,
  );
  TextStyle textSub = GoogleFonts.lato(
    fontSize: Get.width / 26,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  TextStyle textTransferColor = GoogleFonts.oxygen(
    fontSize: Get.width / 26,
    fontWeight: FontWeight.w600,
    color: Colors.grey.shade500,
  );
  // void loadSites() {
  //   final leadController = Get.find<LeadController>();
  //   final storedSites = GetStorage().read<List<dynamic>>('Sites') ?? [];
  //
  //   print("Stored Sites: $storedSites");
  //
  //   // Filter out invalid sites and populate items2
  //   leadController.items2.clear();
  //   leadController.items2.addAll(storedSites
  //       .where((site) =>
  //   site['id'] != 0 && site['companyName'] != 'Select Site')
  //       .map((site) => {
  //     'id': site['id'].toString(),
  //     'companyName': site['companyName'].toString(),
  //   })
  //       .toList());
  //
  //   print("leadController.items2: ${leadController.items2}");
  //
  //   // Initialize companyValue and selectedSiteID only if not set
  //   if (leadController.companyValue.isEmpty &&
  //       leadController.selectedSiteID.isEmpty) {
  //     leadController.companyValue = '';
  //     leadController.selectedSiteID = '';
  //   }
  // }
// void loadSites() {
//   final storedSites = GetStorage().read<List<dynamic>>('Sites') ?? [];
//
//   print("storedSites: $storedSites");
//
//   leadController.items2 = [
//
//     ...storedSites.map((site) => {
//       'id': site['id'].toString(),
//       'companyName': site['companyName'].toString(),
//     }),
//   ];
//
//   print("leadController.items2: ${leadController. items2}");
//
//   companyValue = GetStorage().read("companyName") ?? "";
//   companyID = GetStorage().read("id") ?? "";
//
//   GetStorage().write("companyName", companyValue);
//   GetStorage().write("id", companyID);
//
//   print("company_ID: $companyID");
//
//   if (companyID == "") {
//     GetStorage().write("SiteID", false);
//     GetStorage().write("siteIds", true);
//   } else {
//     GetStorage().write("SiteID", true);
//     GetStorage().write("siteIds", false);
//   }
// }

// void loadSites() {
//   final storedSites = GetStorage().read<List<dynamic>>('Sites') ?? [];
//
//   print("storedSites: $storedSites");
//
//   // First create items2 list with dummy ""
//   // leadController.items2 = [
//   //   // {'id': '-1', 'name': ''},
//   //   ...storedSites.map(
//   //         (site) => {
//   //       'id': site['id'].toString(),
//   //       'companyName': site['companyName'].toString(),
//   //     },
//   //   ),
//   // ];
//   leadController.items2 = [
//     {'id': '0', 'companyName': ' Name'},  // Add this
//     ...storedSites.map((site) => {
//       'companyName': site['companyName'].toString(),
//       'id': site['id'].toString(),
//     }),
//   ];
//   print("leadController.items2: ${leadController.items2}");
//   print("leadController.companyValue: ${leadController.companyValue}");
//
//   print("items2: ${leadController.items2}");
//
//   // Set default or stored value
//   companyValue = GetStorage().read("companyName") ?? "";
//   companyID = GetStorage().read("id") ?? "0";
//
//   GetStorage().write("companyName", companyValue);
//   GetStorage().write("id", companyID);
//
//   print("company_ID + $companyID");
//
//  // Control siteId / siteIds based on selection
//   if (companyID == "0") {
//     print("test_case_1");
//     GetStorage().write("SiteID", false);
//
//   } else {
//     print("test_case_2");
//     GetStorage().write("SiteID", true);
//
//   }
// }

}
