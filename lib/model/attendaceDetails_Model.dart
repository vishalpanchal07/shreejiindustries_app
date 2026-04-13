class AttendanceDetailsModel {
  List<AttendanceData>? data;
  String? message;
  int? status;

  AttendanceDetailsModel({this.data, this.message, this.status});

  AttendanceDetailsModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <AttendanceData>[];
      json['data'].forEach((v) {
        data!.add(AttendanceData.fromJson(v));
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

class AttendanceData {
  String? inTime;
  String? outTime;
  String? present;
  String? dDate;

  AttendanceData({this.inTime, this.outTime, this.present, this.dDate});

  AttendanceData.fromJson(Map<String, dynamic> json) {
    inTime = json['InTime'];
    outTime = json['OutTime'];
    present = json['Present'];
    dDate = json['dDate'];
  }

  Map<String, dynamic> toJson() {
    return {
      'InTime': inTime,
      'OutTime': outTime,
      'Present': present,
      'dDate': dDate,
    };
  }
}
