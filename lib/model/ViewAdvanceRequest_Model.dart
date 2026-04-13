class ViewAdvanceRequestDetailsModel {
  AdvanceData? data;
  String? message;
  int? status;

  ViewAdvanceRequestDetailsModel({this.data, this.message, this.status});

  ViewAdvanceRequestDetailsModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? AdvanceData.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    if (data != null) {
      map['data'] = data!.toJson();
    }
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}

class AdvanceData {
  String? advanceRequestID;
  String? advanceRequestNo;
  String? amount;
  String? remarks;
  String? requestDate;
  String? status;
  String? userID;

  AdvanceData({
    this.advanceRequestID,
    this.advanceRequestNo,
    this.amount,
    this.remarks,
    this.requestDate,
    this.status,
    this.userID,
  });

  AdvanceData.fromJson(Map<String, dynamic> json) {
    advanceRequestID = json['AdvanceRequestID'];
    advanceRequestNo = json['AdvanceRequestNo'];
    amount = json['Amount'];
    remarks = json['Remarks'];
    requestDate = json['RequestDate'];
    status = json['Status'];
    userID = json['UserID'];
  }

  Map<String, dynamic> toJson() {
    return {
      'AdvanceRequestID': advanceRequestID,
      'AdvanceRequestNo': advanceRequestNo,
      'Amount': amount,
      'Remarks': remarks,
      'RequestDate': requestDate,
      'Status': status,
      'UserID': userID,
    };
  }
}
