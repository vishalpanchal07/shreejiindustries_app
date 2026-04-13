class CurrentMonthDashboardModel {
  Data? data;
  String? message;
  int? status;

  CurrentMonthDashboardModel({this.data, this.message, this.status});

  CurrentMonthDashboardModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.toJson(),
      'message': message,
      'status': status,
    };
  }
}

class Data {
  Absent? absent;
  Absents? absents;
  Attendance? attendance;
  Present? present;
  Presents? presents;

  Data({this.absent, this.absents, this.attendance, this.present, this.presents});

  Data.fromJson(Map<String, dynamic> json) {
    absent = json['absent'] != null ? Absent.fromJson(json['absent']) : null;
    absents = json['absents'] != null ? Absents.fromJson(json['absents']) : null;
    attendance = json['attendance'] != null ? Attendance.fromJson(json['attendance']) : null;
    present = json['present'] != null ? Present.fromJson(json['present']) : null;
    presents = json['presents'] != null ? Presents.fromJson(json['presents']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'absent': absent?.toJson(),
      'absents': absents?.toJson(),
      'attendance': attendance?.toJson(),
      'present': present?.toJson(),
      'presents': presents?.toJson(),
    };
  }
}

class Absent {
  String? totalAbsent;

  Absent({this.totalAbsent});

  Absent.fromJson(Map<String, dynamic> json) {
    totalAbsent = json['TotalAbsent'] ?? "";
  }

  Map<String, dynamic> toJson() {
    return {
      'TotalAbsent': totalAbsent,
    };
  }
}

class Absents {
  String? todaysAbsent;

  Absents({this.todaysAbsent});

  Absents.fromJson(Map<String, dynamic> json) {
    todaysAbsent = json['TodaysAbsent'] ?? "";
  }

  Map<String, dynamic> toJson() {
    return {
      'TodaysAbsent': todaysAbsent,
    };
  }
}

class Attendance {
  String? startTime;
  String? endTime;
  String? lunchStartTime;
  String? lunchEndTime;

  Attendance({this.startTime, this.endTime, this.lunchStartTime, this.lunchEndTime});

  Attendance.fromJson(Map<String, dynamic> json) {
    startTime = json['StartTime'] ?? "";
    endTime = json['EndTime'] ?? "";
    lunchStartTime = json['LunchStartTime'] ?? "";
    lunchEndTime = json['LunchEndTime'] ?? "";
  }

  Map<String, dynamic> toJson() {
    return {
      'StartTime': startTime,
      'EndTime': endTime,
      'LunchStartTime': lunchStartTime,
      'LunchEndTime': lunchEndTime,
    };
  }
}

class Present {
  String? totalPresent;

  Present({this.totalPresent});

  Present.fromJson(Map<String, dynamic> json) {
    totalPresent = json['TotalPresent'] ?? "";
  }

  Map<String, dynamic> toJson() {
    return {
      'TotalPresent': totalPresent,
    };
  }
}

class Presents {
  String? todaysPresent;

  Presents({this.todaysPresent});

  Presents.fromJson(Map<String, dynamic> json) {
    todaysPresent = json['TodaysPresent'] ?? "";
  }

  Map<String, dynamic> toJson() {
    return {
      'TodaysPresent': todaysPresent,
    };
  }
}
