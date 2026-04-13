class AttendanceModel {
  Data? data;
  String? message;
  int? status;

  AttendanceModel({this.data, this.message, this.status});

  AttendanceModel.fromJson(Map<String, dynamic> json) {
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
  Absent? absent;
  Attendance? attendance;
  Present? present;

  Data({this.absent, this.attendance, this.present});

  Data.fromJson(Map<String, dynamic> json) {
    absent =
    json['absent'] != null ? new Absent.fromJson(json['absent']) : null;
    attendance = json['attendance'] != null
        ? new Attendance.fromJson(json['attendance'])
        : null;
    present =
    json['present'] != null ? new Present.fromJson(json['present']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.absent != null) {
      data['absent'] = this.absent!.toJson();
    }
    if (this.attendance != null) {
      data['attendance'] = this.attendance!.toJson();
    }
    if (this.present != null) {
      data['present'] = this.present!.toJson();
    }
    return data;
  }
}

class Absent {
  String? totalAbsent;

  Absent({this.totalAbsent});

  Absent.fromJson(Map<String, dynamic> json) {
    totalAbsent = json['TotalAbsent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TotalAbsent'] = this.totalAbsent;
    return data;
  }
}

class Attendance {
  String? endTime;
  String? lunchEndTime;
  String? lunchStartTime;
  String? startTime;

  Attendance(
      {this.endTime, this.lunchEndTime, this.lunchStartTime, this.startTime});

  Attendance.fromJson(Map<String, dynamic> json) {
    endTime = json['EndTime'];
    lunchEndTime = json['LunchEndTime'];
    lunchStartTime = json['LunchStartTime'];
    startTime = json['StartTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['EndTime'] = this.endTime;
    data['LunchEndTime'] = this.lunchEndTime;
    data['LunchStartTime'] = this.lunchStartTime;
    data['StartTime'] = this.startTime;
    return data;
  }
}

class Present {
  String? totalPresent;

  Present({this.totalPresent});

  Present.fromJson(Map<String, dynamic> json) {
    totalPresent = json['TotalPresent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TotalPresent'] = this.totalPresent;
    return data;
  }
}
