class GetEmployeeListModel {
  List<EmployeeData>? data;
  String? message;
  int? status;

  GetEmployeeListModel({this.data, this.message, this.status});

  GetEmployeeListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <EmployeeData>[];
      json['data'].forEach((v) {
        data!.add(EmployeeData.fromJson(v));
      });
    }
    message = json['message'] ?? "";
    status = json['status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}

class EmployeeData {
  String? personName;
  String? userID;

  EmployeeData({this.personName, this.userID});

  EmployeeData.fromJson(Map<String, dynamic> json) {
    personName = json['PersonName'] ?? "";
    userID = json['UserID'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['PersonName'] = personName;
    map['UserID'] = userID;
    return map;
  }
}
