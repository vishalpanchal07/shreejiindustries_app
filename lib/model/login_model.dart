class LoginModel {
  Data? data;
  String? message;
  int? status;

  LoginModel({this.data, this.message, this.status});

  LoginModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? dOB;
  String? departmentId;
  String? departmentName;
  String? deviceType;
  String? email;
  String? isMultiProduction;
  String? isProduction;
  String? mobileNo;
  String? profileImage;
  String? userID;
  String? userName;
  String? userType;

  Data(
      {this.dOB,
      this.departmentId,
      this.departmentName,
      this.deviceType,
      this.email,
      this.isMultiProduction,
      this.isProduction,
      this.mobileNo,
      this.profileImage,
      this.userID,
      this.userName,
      this.userType});

  Data.fromJson(Map<String, dynamic> json) {
    dOB = json['DOB'] ?? "";
    departmentId = json['DepartmentId'] ?? "";
    departmentName = json['DepartmentName'] ?? "";
    deviceType = json['DeviceType'] ?? "";
    email = json['Email'] ?? "";
    isMultiProduction = json['IsMultiProduction'] ?? "";
    isProduction = json['IsProduction'] ?? "";
    mobileNo = json['MobileNo'] ?? "";
    profileImage = json['ProfileImage'] ?? "";
    userID = json['UserID'] ?? "";
    userName = json['UserName'] ?? "";
    userType = json['UserType'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DOB'] = this.dOB;
    data['DepartmentId'] = this.departmentId;
    data['DepartmentName'] = this.departmentName;
    data['DeviceType'] = this.deviceType;
    data['Email'] = this.email;
    data['IsMultiProduction'] = this.isMultiProduction;
    data['IsProduction'] = this.isProduction;
    data['MobileNo'] = this.mobileNo;
    data['ProfileImage'] = this.profileImage;
    data['UserID'] = this.userID;
    data['UserName'] = this.userName;
    data['UserType'] = this.userType;
    return data;
  }
}
