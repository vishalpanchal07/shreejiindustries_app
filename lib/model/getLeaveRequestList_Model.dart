class GetLeaveRequestListModel {
  List<LeaveRequestData>? data;
  String? message;
  int? status;

  GetLeaveRequestListModel({this.data, this.message, this.status});

  GetLeaveRequestListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <LeaveRequestData>[];
      json['data'].forEach((v) {
        data!.add(LeaveRequestData.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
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

class LeaveRequestData {
  String? fromDate;
  String? leaveRequestID;
  String? leaveRequestNo;
  String? personName;
  String? remarks;
  String? requestDate;
  String? status;
  String? toDate;
  String? totalDays;
  String? userID;

  LeaveRequestData({
    this.fromDate,
    this.leaveRequestID,
    this.leaveRequestNo,
    this.personName,
    this.remarks,
    this.requestDate,
    this.status,
    this.toDate,
    this.totalDays,
    this.userID,
  });

  LeaveRequestData.fromJson(Map<String, dynamic> json) {
    fromDate = json['FromDate'] ?? "";
    leaveRequestID = json['LeaveRequestID'] ?? "";
    leaveRequestNo = json['LeaveRequestNo'] ?? "";
    personName = json['PersonName'] ?? "";
    remarks = json['Remarks'] ?? "";
    requestDate = json['RequestDate'] ?? "";
    status = json['Status'] ?? "";
    toDate = json['ToDate'] ?? "";
    totalDays = json['TotalDays'] ?? "";
    userID = json['UserID'] ?? "  ";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['FromDate'] = fromDate;
    map['LeaveRequestID'] = leaveRequestID;
    map['LeaveRequestNo'] = leaveRequestNo;
    map['PersonName'] = personName;
    map['Remarks'] = remarks;
    map['RequestDate'] = requestDate;
    map['Status'] = status;
    map['ToDate'] = toDate;
    map['TotalDays'] = totalDays;
    map['UserID'] = userID;
    return map;
  }
}
