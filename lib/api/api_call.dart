import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/model/AddProduction_Model.dart';
import 'package:shreejiindustries/model/AddTaskEntry_Model.dart';
import 'package:shreejiindustries/model/AdvanceRequestList_Model.dart';
import 'package:shreejiindustries/model/DeleteAdvanceRequest_Model.dart';
import 'package:shreejiindustries/model/DeleteLoanRequest_Model.dart';
import 'package:shreejiindustries/model/EditTaskEntryStatus_Model.dart';
import 'package:shreejiindustries/model/GetColorList_Model.dart';
import 'package:shreejiindustries/model/GetCustomerList_Model.dart';
import 'package:shreejiindustries/model/GetEmployeeList_Model.dart';
import 'package:shreejiindustries/model/GetItemList_Model.dart';
import 'package:shreejiindustries/model/GetMachineList_Model.dart';
import 'package:shreejiindustries/model/GetMouldList_Model.dart';
import 'package:shreejiindustries/model/GetProcessList_Model.dart';
import 'package:shreejiindustries/model/GetProductionList_Model.dart';
import 'package:shreejiindustries/model/GetProfile_Model.dart';
import 'package:shreejiindustries/model/GetSealSizeList_Model.dart';
import 'package:shreejiindustries/model/GetTaskEntryList_Model.dart';
import 'package:shreejiindustries/model/LoanTypeList_Model.dart';
import 'package:shreejiindustries/model/ProfileImageUpload_Model.dart';
import 'package:shreejiindustries/model/PurchaseOrderList_Model.dart';
import 'package:shreejiindustries/model/UpdateProfile_Model.dart';
import 'package:shreejiindustries/model/ViewAdvanceRequest_Model.dart';
import 'package:shreejiindustries/model/ViewLoanRequest_Model.dart';
import 'package:shreejiindustries/model/addAdvanceRequest_Model.dart';
import 'package:shreejiindustries/model/addLeaveRequest_Model.dart';
import 'package:shreejiindustries/model/addLoanRequest_Model.dart';
import 'package:shreejiindustries/model/attendaceDetails_Model.dart';
import 'package:shreejiindustries/model/current_location_model.dart';
import 'package:shreejiindustries/model/deleteLeaveRequest_Model.dart';
import 'package:shreejiindustries/model/getLeaveNo_Model.dart';
import 'package:shreejiindustries/model/getLeaveRequestList_Model.dart';
import 'package:shreejiindustries/model/get_UserList_Model.dart';
import 'package:shreejiindustries/model/loanRequestList_Model.dart';
import '../common/app_string.dart';
import '../common/constant.dart';
import '../model/attendance_model.dart';
import '../model/break_in_attedance_model.dart';
import '../model/change_password_model.dart';
import '../model/city_list_model.dart';
import '../model/current_month_dashboard_model.dart';
import '../model/login_model.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../model/previous_month_dashboard_model.dart';
import '../model/update_visit_model.dart';

class APICall {

  DateTime? Date;
  TextEditingController DateController = TextEditingController();
  DateTime? date;
  Future<ProfileImageUploadModel> userProfileImage(File? data) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
          Uri.parse(
              "${Constant.PROFILE_IMAGE_UPLOAD}/${GetStorage().read('UserID')}"),
          headers: headers,
          body: binaryImage);

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = ProfileImageUploadModel.fromJson(body);
        print("response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ProfileImageUploadModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<UpdateProfileModel> updateProfileResponse(
    String Name,
    String BirthDate,
    String City,
    String Pincode,
    String MobileNo,
    String Address,
    String UserEmail,
  ) async {
    try {
      var response = await http.post(Uri.parse(Constant.EDIT_PROFILE),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'Name': Name,
            'BirthDate': BirthDate,
            'City': City,
            'Pincode': Pincode,
            'MobileNo': MobileNo,
            'Address': Address,
            'UserEmail': UserEmail,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${json.encode({
          'UserID': GetStorage().read('UserID'),
          'Name': Name,
          'BirthDate': BirthDate,
          'City': City,
          'Pincode': Pincode,
          'MobileNo': MobileNo,
          'Address': Address,
          'UserEmail': UserEmail,
        })}");
        print("userProfiledResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = UpdateProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = UpdateProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Profile not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Profile not changed : $e');
    }
  }

  Future<GetProfileModel> getProfileResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.GET_PROFILE),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Get Profile Data wrong');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Get Profile Data : $e');
    }
  }

  Future<AttendanceModel> attendanceResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.Attendance),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Lat": GetStorage().read('lat'),
            "Long": GetStorage().read('long'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("AttendanceResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AttendanceModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AttendanceModel.fromJson(body);
          return user;
        } else {
          throw Exception('Attendance Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Attendance Data : $e');
    }
  }

  Future<LunchModel> breakAttendanceResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.Lunch),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Lat": GetStorage().read('lat'),
            "Long": GetStorage().read('long'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("breakAttendanceResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = LunchModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = LunchModel.fromJson(body);
          return user;
        } else {
          throw Exception('breakAttendanceResponse Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to breakAttendanceResponse Data : $e');
    }
  }

  Future<LoginModel> loginResponse(String UserName, String Password) async {
    try {
      var response = await http.post(Uri.parse(Constant.LOGIN),
          body: json.encode({
            "UserName": UserName,
            "Password": Password,
            // "DeviceType": Platform.isIOS ? '1' : '0',
            // "DeviceToken": GetStorage().read('fcm_token')
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("loginResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = LoginModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = LoginModel.fromJson(body);
          return user;
        } else {
          throw Exception('User Not Login');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to login: $e');
    }
  }

  Future<CurrentMonthDashboardModel> currentMonthDashboardResponse(
      String isCurrentMonth ) async {
    try {
      var response = await http.post(Uri.parse(Constant.CurrentMonthDashboard),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
          //  "UserType": GetStorage().read('UserType'),
          // "isCurrentMonth": isCurrentMonth,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("CurrentMonthDashboard Response: ${response.body}");
        print("CurrentMonthDashboard request_params: ${json.encode({
              "UserID":GetStorage().read('UserID'),
              "UserType": GetStorage().read('UserType'),
             "isCurrentMonth": isCurrentMonth,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CurrentMonthDashboardModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CurrentMonthDashboardModel.fromJson(body);
          return user;
        } else {
          throw Exception('CurrentMonthDashboard Data Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to CurrentMonthDashboard Data : $e');
    }
  }

  // Future<VisitTypeModel> visitTypeListResponse() async {
  //   try {
  //     var response = await http.get(Uri.parse(Constant.GetVisitTypeList),
  //
  //         headers: {
  //           'Content-Type': 'application/json'
  //         }).timeout(const Duration(seconds: 10000));
  //
  //     if (kDebugMode) {
  //       print("VisitTypeListResponse: ${response.body}");
  //     }
  //     final body = json.decode(response.body);
  //     if (response.statusCode == 200) {
  //       var user = VisitTypeModel.fromJson(body);
  //       return user;
  //     } else {
  //       if (body['error'] != null && body['error'].isNotEmpty) {
  //         var user = VisitTypeModel.fromJson(body);
  //         return user;
  //       } else {
  //         throw Exception('Visit Type List  Fail ');
  //       }
  //     }
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print("Error: $e");
  //     }
  //     throw Exception('Failed to Visit Type Data : $e');
  //   }
  // }


  Future<GetUserListModel> getUserListResponse(
      String Status,
      String SearchKeyword) async {
    try {
      var response = await http.post(
        Uri.parse(Constant.GetUserList),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "Status": Status,
          "SearchKeyword": SearchKeyword,
          "Start": 0,
          "Length": 10000
        }),
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(Duration(seconds: 5));

      if (kDebugMode) {
        print("getUserListResponse status: $Status");
        print("getUserListResponse request_params: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "Status": Status,
          "SearchKeyword": SearchKeyword,
          "Start": 0,
          "Length": 10000
        })}");
        print("getUserList Response Status Code: ${response.statusCode}");
        print("getUserList Response Body: ${response.body}");
      }

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        return GetUserListModel.fromJson(body);
      } else {
        if (body["Error"] != null && body["Error"].isNotEmpty) {
          return GetUserListModel.fromJson(body);
        }
        print("API Error: ${body}");
        throw Exception("API returned an error: ${response.statusCode}");
      }
    } catch (e) {
      print("get User List error: $e");
    }
    throw Exception("Error fetching User List ");
  }




  Future<ChangePasswordModel> changePasswordResponse(
      String OldPassword, String NewPassword, String ConfirmPassword) async {
    try {
      var response = await http.post(Uri.parse(Constant.CHANGEPASSWORD),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'OldPassword': OldPassword,
            'NewPassword': NewPassword,
            'ConfirmPassword': ConfirmPassword
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("changePasswordResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ChangePasswordModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ChangePasswordModel.fromJson(body);
          return user;
        } else {
          throw Exception('Password not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Password  not changed Data : $e');
    }
  }





  Future<CityListModel> getCityListResponse(String StateID) async {
    var response = await http.post(Uri.parse(Constant.CITY_LIST),
        body: json.encode({"StateID": StateID}),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("cityListResponse: ${response.body}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CityListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CityListModel.fromJson(body);
          return user;
        } else {
          throw Exception('city List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }


  Future<PreviousMonthDashboardModel> previousMonthDashboardResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.PreviousMonthDashboard),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("PreviousMonthDashboardResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = PreviousMonthDashboardModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = PreviousMonthDashboardModel.fromJson(body);
          return user;
        } else {
          throw Exception('PreviousMonthDashboardResponse Data Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to PreviousMonthDashboardResponse Data : $e');
    }
  }

  Future<CurrentLocationModel> currentLocationResponse() async {
    var response = await http.post(Uri.parse(Constant.CurrentLocation),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "Lat": GetStorage().read('lat'),
          "Long": GetStorage().read('long'),
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("currentLocationResponse: ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = CurrentLocationModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = CurrentLocationModel.fromJson(body);
        return user;
      } else {
        throw Exception('CurrentLocationResponse Fail ');
      }
    }
  }



  Future<GetTaskEntryListModel> getTaskEntryListResponse(
      String? Month,
      String? Year
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetTaskEntryList),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Month": Month,
            "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getTaskEntryListResponse: ${response.body}");
        print("getTaskEntryListResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "Month": Month,
          "Year": Year,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetTaskEntryListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetTaskEntryListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getTaskEntryListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getTaskEntryListResponse Data : $e');
    }
  }

  Future<AddTaskEntryModel> addTaskEntryResponse(
      String TaskEntryID,
      String StartDate,
      String Remarks,
      String Status,
      String FinancialYear  ,
      String CreatedBy  ,
      String CreatedDate  ,
      ) async {
    var response = await http.post(Uri.parse(Constant.AddTaskEntry),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "TaskEntryID": TaskEntryID,
          "StartDate": StartDate,
          "Remarks": Remarks,
          "Status": Status,
          "FinancialYear": FinancialYear,
          "CreatedBy": CreatedBy,
          "CreatedDate": CreatedDate,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addTaskEntryResponse ${response.body}");
      print("addTaskEntryResponse statusCode ${response.statusCode}");
      print("addTaskEntryResponse: ${json.encode({
        "UserID": GetStorage().read('UserID'),
        "TaskEntryID": TaskEntryID,
        "StartDate": StartDate,
        "Remarks": Remarks,
        "Status": Status,
        "FinancialYear": FinancialYear,
        "CreatedBy": CreatedBy,
        "CreatedDate": CreatedDate,
      })}");
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddTaskEntryModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddTaskEntryModel.fromJson(body);
        return user;
      } else {
        throw Exception('addTaskEntryResponse Fail ');
      }
    }
  }

  Future<EditTaskEntryStatusModel> getTaskEntryStatusListResponse(String? TaskEntryIDList) async {
    try {
      var response = await http.post(
        Uri.parse(Constant.EditTaskEntry),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "TaskEntryIDList": TaskEntryIDList,
        }),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10)); // Reduced timeout to 10 seconds

      if (kDebugMode) {
        print("getTaskEntryStatusListResponse Status Code: ${response.statusCode}");
        print("getTaskEntryStatusListResponse Body: ${response.body}");
        print("getTaskEntryStatusListResponse Request: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "TaskEntryIDList": TaskEntryIDList,
        })}");
      }

      final body = json.decode(response.body);

      // Always parse the response into EditTaskEntryStatusModel
      var user = EditTaskEntryStatusModel.fromJson(body);

      // Log the parsed status and message for debugging
      if (kDebugMode) {
        print("Parsed EditTaskEntryStatusModel Status: ${user.status}");
        print("Parsed EditTaskEntryStatusModel Message: ${user.message}");
      }

      return user;
    } catch (e) {
      if (kDebugMode) {
        print("Error in getTaskEntryStatusListResponse: $e");
      }
      throw Exception('Failed to getTaskEntryStatusListResponse Data: $e');
    }
  }
  Future<AttendanceDetailsModel> getAttendanceDetailsResponse(
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.AttendaceDetails),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getAttendanceDetailsResponse: ${response.body}");
        print("getAttendanceDetailsResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),

        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AttendanceDetailsModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AttendanceDetailsModel.fromJson(body);
          return user;
        } else {
          throw Exception('getAttendanceDetails List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getAttendanceDetails Data : $e');
    }
  }

  Future<AdvanceRequestListModel> getAdvanceRequestListResponse(
      String? Month,
      String? Year
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.AdvanceRequestList),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Month": Month,
            "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getAdvanceRequestListResponse: ${response.body}");
        print("getAdvanceRequestListResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "Month": Month,
          "Year": Year,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AdvanceRequestListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AdvanceRequestListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getAdvanceRequest List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getAdvanceRequestListResponse Data : $e');
    }
  }

  Future<ViewAdvanceRequestDetailsModel> getViewAdvanceRequestListResponse(
      String? AdvanceRequestID
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.ViewAdvanceRequest),
          body: json.encode({
            // "UserID": GetStorage().read('UserID'),
            "AdvanceRequestID": AdvanceRequestID,
            // "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getViewAdvanceRequestListResponse: ${response.body}");
        print("getViewAdvanceRequestListResponse: ${json.encode({
          "AdvanceRequestID": AdvanceRequestID,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewAdvanceRequestDetailsModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewAdvanceRequestDetailsModel.fromJson(body);
          return user;
        } else {
          throw Exception('getViewAdvanceRequest List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getViewAdvanceRequest Data : $e');
    }
  }


  Future<AddAdvanceRequestModel> addAdvanceRequestResponse(
      String AdvanceRequestID,
      String AdvanceRequestNo,
      String RequestDate,
      String Amount,
      String Remarks  ,
      String Status  ,
      String FinancialYear  ,
      String CreatedBy  ,
      String CreatedDate  ,
      ) async {
    var response = await http.post(Uri.parse(Constant.AddAdvanceRequest),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "AdvanceRequestID": AdvanceRequestID,
          "AdvanceRequestNo": AdvanceRequestNo,
          "RequestDate": RequestDate,
          "Amount": Amount,
          "Remarks": Remarks,
          "Status": Status,
          "FinancialYear": FinancialYear,
          "CreatedBy": CreatedBy,
          "CreatedDate": CreatedDate,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addAdvanceRequestResponse ${response.body}");
      print("addAdvanceRequestResponse statusCode ${response.statusCode}");
      print("addAdvanceRequestResponse: ${json.encode({
        "UserID": GetStorage().read('UserID'),
        "AdvanceRequestID": AdvanceRequestID,
        "AdvanceRequestNo": AdvanceRequestNo,
        "RequestDate": RequestDate,
        "Amount": Amount,
        "Remarks": Remarks,
        "Status": Status,
        "FinancialYear": FinancialYear,
        "CreatedBy": CreatedBy,
        "CreatedDate": CreatedDate,
      })}");
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddAdvanceRequestModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddAdvanceRequestModel.fromJson(body);
        return user;
      } else {
        throw Exception('addAdvanceRequestResponse Fail ');
      }
    }
  }
  Future<DeleteAdvanceRequestModel> deleteAdvanceRequestResponse(String AdvanceRequestID) async {
    try {
      var response = await http.post(
        Uri.parse(Constant.DeleteAdvanceRequest),
        body: json.encode({"AdvanceRequestID": AdvanceRequestID}),
        headers: {"Content-Type": "application/json"},
      ).timeout(Duration(seconds: 5));

      // Print status code and response for debugging
      print(" deleteAdvanceRequestResponse.statusCode: ${response.statusCode}");
      print(" deleteAdvanceRequestResponse.body: ${response.body}");

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        return DeleteAdvanceRequestModel.fromJson(body);
      } else {
        throw Exception(
            "deleteAdvanceRequestResponse HTTP error: ${response.statusCode}");
      }
    } catch (e) {
      print("deleteAdvanceRequestResponse Exception in API: $e");
      throw Exception("deleteBooking Error: $e");
    }
  }

  Future<LoanRequestListModel> getLoanRequestListResponse(
      String? Month,
      String? Year
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.LoanRequestList),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Month": Month,
            "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getLoanRequestListResponse: ${response.body}");
        print("getLoanRequestListResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "Month": Month,
          "Year": Year,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = LoanRequestListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = LoanRequestListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getLoanRequest List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getLoanRequestList Data : $e');
    }
  }

  Future<ViewLoanRequestDetailsModel> getViewLoanRequestListResponse(
      String? LoanRequestID
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.ViewLoanRequest),
          body: json.encode({
            // "UserID": GetStorage().read('UserID'),
            "LoanRequestID": LoanRequestID,
            // "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getViewLoanRequestListResponse: ${response.body}");
        print("getViewLoanRequestListResponse: ${json.encode({
          "LoanRequestID": LoanRequestID,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewLoanRequestDetailsModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewLoanRequestDetailsModel.fromJson(body);
          return user;
        } else {
          throw Exception('getViewLoanRequest List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getViewLoanRequest Data : $e');
    }
  }

  Future<AddLoanRequestModel> addLoanRequestResponse(
      String LoanRequestID,
      String LoanRequestNo,
      String LoanTypeID,
      String RequestDate,
      String Amount  ,
      String Tenure  ,
      String InstallmentAmount  ,
      String Remarks  ,
      String Status  ,
      String FinancialYear  ,
      String CreatedBy    ,
      String CreatedDate    ,
      ) async {
    var response = await http.post(Uri.parse(Constant.AddLoanRequest),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "LoanRequestID": LoanRequestID,
          "LoanRequestNo": LoanRequestNo,
          "LoanTypeID": LoanTypeID,
          "RequestDate": RequestDate,
          "Amount": Amount,
          "Tenure": Tenure,
          "InstallmentAmount": InstallmentAmount,
          "Remarks": Remarks,
          "Status": Status,
          "FinancialYear": FinancialYear,
          "CreatedBy": CreatedBy,
          "CreatedDate": CreatedDate,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addLoanRequestResponse ${response.body}");
      print("addLoanRequestResponse statusCode ${response.statusCode}");
      print("addLoanRequestResponse: ${json.encode({
        "UserID": GetStorage().read('UserID'),
        "LoanRequestID": LoanRequestID,
        "LoanRequestNo": LoanRequestNo,
        "LoanTypeID": LoanTypeID,
        "RequestDate": RequestDate,
        "Amount": Amount,
        "Tenure": Tenure,
        "InstallmentAmount": InstallmentAmount,
        "Remarks": Remarks,
        "Status": Status,
        "FinancialYear": FinancialYear,
        "CreatedBy": CreatedBy,
        "CreatedDate": CreatedDate,
      })}");
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLoanRequestModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLoanRequestModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteLoanRequest Fail ');
      }
    }
  }
  Future<DeleteLoanRequestModel> deleteLoanRequestResponse(String LoanRequestID) async {
    try {
      var response = await http.post(
        Uri.parse(Constant.DeleteLoanRequest),
        body: json.encode({"LoanRequestID": LoanRequestID}),
        headers: {"Content-Type": "application/json"},
      ).timeout(Duration(seconds: 5));

      // Print status code and response for debugging
      print(" deleteLoanRequestResponse.statusCode: ${response.statusCode}");
      print(" deleteLoanRequestResponse.body: ${response.body}");

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        return DeleteLoanRequestModel.fromJson(body);
      } else {
        throw Exception(
            "deleteLoanRequestResponse HTTP error: ${response.statusCode}");
      }
    } catch (e) {
      print("deleteLoanRequestResponse Exception in API: $e");
      throw Exception("deleteLoanRequestResponse Error: $e");
    }
  }

  Future<LoanTypeListModel> getLoanTypeListResponse(
      String? Status,
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.LoanTypeList),
          body: json.encode({
            // "UserID": GetStorage().read('UserID'),
            "Status": Status,
            // "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 5));

      if (kDebugMode) {
        print("getLoanTypeListResponse: ${response.body}");
        print("getLoanTypeListResponse: ${json.encode({
          // "UserID": GetStorage().read('UserID'),
          "Status": Status,
          // "Year": Year,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = LoanTypeListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = LoanTypeListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getLoanType List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getLoanTypeList Data : $e');
    }
  }

  Future<GetLeaveRequestListModel> getLeaveRequestListResponse(
      String? Month,
      String? Year
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetLeaveRequestList),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Month": Month,
            "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getLeaveRequestListResponse: ${response.body}");
        print("getLeaveRequestListResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "Month": Month,
          "Year": Year,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetLeaveRequestListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetLeaveRequestListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getLeave List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getLoanRequestList Data : $e');
    }
  }
  Future<AddLeaveRequestModel> addLeaveResponse(
      String LeaveRequestID,
      String LeaveRequestNo,
      String RequestDate,
      String FromDate,
      String ToDate,
      String TotalDays,
      String Remarks,
      String Status,
      String FinancialYear  ,
      String CreatedBy  ,
      String CreatedDate  ,
      ) async {
    var response = await http.post(Uri.parse(Constant.AddLeaveRequest),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "LeaveRequestID": LeaveRequestID,
          "LeaveRequestNo": LeaveRequestNo,
          "RequestDate": RequestDate,
          "FromDate": FromDate,
          "ToDate": ToDate,
          "TotalDays": TotalDays,
          "Remarks": Remarks,
          "Status": Status,
          "FinancialYear": FinancialYear,
          "CreatedBy": CreatedBy,
          "CreatedDate": CreatedDate,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addLeaveResponse ${response.body}");
      print("addLeaveResponse statusCode ${response.statusCode}");
      print("addLeaveResponse: ${json.encode({
        "UserID": GetStorage().read('UserID'),
        "LeaveRequestID": LeaveRequestID,
        "LeaveRequestNo": LeaveRequestNo,
        "RequestDate": RequestDate,
        "FromDate": FromDate,
        "ToDate": ToDate,
        "TotalDays": TotalDays,
        "Remarks": Remarks,
        "Status": Status,
        "FinancialYear": FinancialYear,
        "CreatedBy": CreatedBy,
        "CreatedDate": CreatedDate,
      })}");
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLeaveRequestModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLeaveRequestModel.fromJson(body);
        return user;
      } else {
        throw Exception('addLeaveResponse Fail ');
      }
    }
  }

  Future<GetEmployeeListModel> getEmployeeListResponse(
      String? Status,
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetEmployeeList),
          body: json.encode({
            // "UserID": GetStorage().read('UserID'),
            "Status": Status,
            // "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 5));

      if (kDebugMode) {
        print("getEmployeeListResponse: ${response.body}");
        print("getEmployeeListResponse: ${json.encode({
          // "UserID": GetStorage().read('UserID'),
          "Status": Status,
          // "Year": Year,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetEmployeeListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetEmployeeListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getEmployee List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getLoanTypeList Data : $e');
    }
  }
  Future<GetLeaveNoModel> getLeaveNoResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.GetLeaveNo),
          body: json.encode({"UserId": GetStorage().read("UserID")}),
          headers: {"Content-Type": "application/json"});
      print("response :$response");
      if (kDebugMode) {
        print("getLeaveNoResponse UserId: ${GetStorage().read("UserID")}");
        print("getLeaveNoResponse request_params: ${json.encode({
          "UserId": GetStorage().read("UserID")
        })}");
        print("getLeaveNoResponse Status Code: ${response.statusCode}");
        print("getLeaveNoResponse  Body: ${response}");
        print("getLeaveNoResponse  Body: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetLeaveNoModel.fromJson(body);
        return user;
      } else {
        if (body["Error"] != null && body["Error"].isNotEmpty) {
          var user = GetLeaveNoModel.fromJson(body);
          return user;
        }
      }
    } catch (e) {
      print("getLeaveNoResponse error: $e");
    }
    throw Exception("Error fetching getLeaveNoResponse");
  }


  Future<DeleteLeaveRequestModel> deleteLeaveRequestResponse(String LeaveRequestID) async {
    try {
      var response = await http.post(
        Uri.parse(Constant.DeleteLeaveRequest),
        body: json.encode({"LeaveRequestID": LeaveRequestID}),
        headers: {"Content-Type": "application/json"},
      ).timeout(Duration(seconds: 5));

      // Print status code and response for debugging
      print(" deleteLeaveRequestResponse.statusCode: ${response.statusCode}");
      print(" deleteLeaveRequestResponse.body: ${response.body}");

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        return DeleteLeaveRequestModel.fromJson(body);
      } else {
        throw Exception(
            "deleteLeaveRequestResponse HTTP error: ${response.statusCode}");
      }
    } catch (e) {
      print("deleteLeaveRequestResponse Exception in API: $e");
      throw Exception("deleteLeaveRequest Error: $e");
    }
  }

  Future<GetProductionListModel> getProductionListResponse(
      String? Month,
      String? Year
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetProductionList),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Month": Month,
            "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getProductionListResponse: ${response.body}");
        print("getProductionListResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "Month": Month,
          "Year": Year,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetProductionListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetProductionListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getProductionList  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getProductionList  Data : $e');
    }
  }
  Future<AddProductionModel> addProductionResponse(
      String ProductionID,
      String ProductionNo,
      String ProductionDate,
      String CustomerID,
      String PurchaseOrderID,
      String ItemID,
      String MachineID,
      String MouldID,
      String ColorID,
      String CNo,
      String FromSrNo,
      String ToSrNo,
      String SrCode,
      String AWire,
      String SealSizeID,
      String SealInsertName,
      String OtherSideLogo,
      String FinancialYear  ,
      String CreatedBy  ,
      String CreatedDate  ,
      List<Map<String, dynamic>> productionChilds,
      ) async {
    var response = await http.post(Uri.parse(Constant.AddProduction),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "ProductionID": ProductionID,
          "ProductionNo": ProductionNo,
          "ProductionDate": ProductionDate,
          "CustomerID": CustomerID,
          "PurchaseOrderID": PurchaseOrderID,
          "ItemID": ItemID,
          "MachineID": MachineID,
          "MouldID": MouldID,
          "ColorID": ColorID,
          "CNo": CNo,
          "FromSrNo": FromSrNo,
          "ToSrNo": ToSrNo,
          "SrCode": SrCode,
          "AWire": AWire,
          "SealSizeID": SealSizeID,
          "SealInsertName": SealInsertName,
          "OtherSideLogo": OtherSideLogo,
          "FinancialYear": FinancialYear,
          "CreatedBy": CreatedBy,
          "CreatedDate": CreatedDate,
          "ProductionChilds": productionChilds,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addProductionResponse ${response.body}");
      print("addProductionResponse statusCode ${response.statusCode}");
      print("addProductionResponse: ${json.encode({
        "UserID": GetStorage().read('UserID'),
        "ProductionID": ProductionID,
        "ProductionNo": ProductionNo,
        "ProductionDate": ProductionDate,
        "CustomerID": CustomerID,
        "PurchaseOrderID": PurchaseOrderID,
        "ItemID": ItemID,
        "MachineID": MachineID,
        "MouldID": MouldID,
        "ColorID": ColorID,
        "CNo": CNo,
        "FromSrNo": FromSrNo,
        "ToSrNo": ToSrNo,
        "SrCode": SrCode,
        "AWire": AWire,
        "SealSizeID": SealSizeID,
        "SealInsertName": SealInsertName,
        "OtherSideLogo": OtherSideLogo,
        "FinancialYear": FinancialYear,
        "CreatedBy": CreatedBy,
        "CreatedDate": CreatedDate,
        "ProductionChilds": productionChilds,
      })}");
      print(" addProductionResponse : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddProductionModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddProductionModel.fromJson(body);
        return user;
      } else {
        throw Exception('addProductionResponse Fail ');
      }
    }
  }

  Future<GetCustomerListModel> getCustomerListResponse(
      String? Status
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetCustomerList),
          body: json.encode({

            "Status": Status,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getCustomerListResponse: ${response.body}");
        print("getCustomerListResponse: ${json.encode({
          "Status": Status,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetCustomerListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetCustomerListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getCustomerListResponse Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getCustomerList Data : $e');
    }
  }

  Future<GetPurchaseOrderListModel> getPurchaseOrderListResponse(
      String? Status,
      String? CustomerID,
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.PurchaseOrderList),
          body: json.encode({

            "Status": Status,
            "CustomerID": CustomerID,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getPurchaseOrderListResponse: ${response.body}");
        print("getPurchaseOrderListResponse: ${json.encode({
          "Status": Status,
          "CustomerID": CustomerID,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetPurchaseOrderListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetPurchaseOrderListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getPurchaseOrder Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getPurchaseOrderList Data : $e');
    }
  }

  Future<GetItemListModel> getItemListResponse(
      String? Status
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetItemList),
          body: json.encode({

            "Status": Status,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getItemListResponse: ${response.body}");
        print("getItemListResponse: ${json.encode({
          "Status": Status,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetItemListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetItemListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getItemList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getItemList Data : $e');
    }
  }


  Future<GetMachineListModel> getMachineListResponse(
      String? Status
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetMachineList),
          body: json.encode({

            "Status": Status,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getMachineListResponse: ${response.body}");
        print("getMachineListResponse: ${json.encode({
          "Status": Status,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetMachineListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetMachineListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getMachineList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getMachineList Data : $e');
    }
  }


  Future<GetMouldListModel> getMouldListResponse(
      String? Status
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetMouldList),
          body: json.encode({

            "Status": Status,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getMouldListResponse: ${response.body}");
        print("getMouldListResponse: ${json.encode({
          "Status": Status,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetMouldListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetMouldListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getMouldList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getMouldList Data : $e');
    }
  }

  Future<GetColorListModel> getColorListResponse(
      String? Status
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetColorList),
          body: json.encode({

            "Status": Status,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getColorListResponse: ${response.body}");
        print("getColorListResponse: ${json.encode({
          "Status": Status,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetColorListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetColorListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getColorList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getColorList Data : $e');
    }
  }

  Future<GetSealSizeListModel> getSealSizeListResponse(
      String? Status
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetSealSizeList),
          body: json.encode({

            "Status": Status,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getSealSizeListResponse: ${response.body}");
        print("getSealSizeListResponse: ${json.encode({
          "Status": Status,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetSealSizeListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetSealSizeListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getSealSizeList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getSealSizeList Data : $e');
    }
  }


  Future<GetProcessListModel> getProcessListResponse(
      String? Status
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.GetProcessList),
          body: json.encode({

            "Status": Status,

          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getProcessListResponse: ${response.body}");
        print("getProcessListResponse: ${json.encode({
          "Status": Status,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetProcessListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetProcessListModel.fromJson(body);
          return user;
        } else {
          throw Exception('getProcessList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getProcessLis Data : $e');
    }
  }
}
