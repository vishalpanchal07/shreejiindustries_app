class AdvanceRequestListModel {
  List<AdvanceData>? data;
  String? message;
  int? status;

  AdvanceRequestListModel({this.data, this.message, this.status});

  AdvanceRequestListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <AdvanceData>[];
      json['data'].forEach((v) {
        data!.add(AdvanceData.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    if (data != null) {
      result['data'] = data!.map((v) => v.toJson()).toList();
    }
    result['message'] = message;
    result['status'] = status;
    return result;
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
