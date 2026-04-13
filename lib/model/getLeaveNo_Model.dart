class GetLeaveNoModel {
  List<LeaveNoData>? data;
  String? message;
  int? status;

  GetLeaveNoModel({this.data, this.message, this.status});

  GetLeaveNoModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <LeaveNoData>[];
      json['data'].forEach((v) {
        data!.add(LeaveNoData.fromJson(v));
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

class LeaveNoData {
  String? leaveRequestNo;

  LeaveNoData({this.leaveRequestNo});

  LeaveNoData.fromJson(Map<String, dynamic> json) {
    leaveRequestNo = json['LeaveRequestNo'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['LeaveRequestNo'] = leaveRequestNo;
    return map;
  }
}
