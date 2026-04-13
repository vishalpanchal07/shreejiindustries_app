class AddLeaveRequestModel {
  LeaveRequestData? list;
  String? message;
  int? status;

  AddLeaveRequestModel({this.list, this.message, this.status});

  AddLeaveRequestModel.fromJson(Map<String, dynamic> json) {
    list = json['List'] != null ? LeaveRequestData.fromJson(json['List']) : null;
    message = json['message'] ?? "";
    status = json['status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (list != null) {
      data['List'] = list!.toJson();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class LeaveRequestData {
  String? leaveRequestID;

  LeaveRequestData({this.leaveRequestID});

  LeaveRequestData.fromJson(Map<String, dynamic> json) {
    leaveRequestID = json['LeaveRequestID'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['LeaveRequestID'] = leaveRequestID;
    return data;
  }
}
