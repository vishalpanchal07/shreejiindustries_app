class PreviousMonthDashboardModel {
  Data? data;
  String? message;
  int? status;

  PreviousMonthDashboardModel({this.data, this.message, this.status});

  PreviousMonthDashboardModel.fromJson(Map<String, dynamic> json) {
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
  Attendance? attendance;
  Orders? orders;
  Payments? payments;
  Sales? sales;
  Visit? visit;
  VisitDetails? visitDetails;

  Data(
      {this.attendance,
        this.orders,
        this.payments,
        this.sales,
        this.visit,
        this.visitDetails});

  Data.fromJson(Map<String, dynamic> json) {
    attendance = json['attendance'] != null
        ? new Attendance.fromJson(json['attendance'])
        : null;
    orders =
    json['orders'] != null ? new Orders.fromJson(json['orders']) : null;
    payments = json['payments'] != null
        ? new Payments.fromJson(json['payments'])
        : null;
    sales = json['sales'] != null ? new Sales.fromJson(json['sales']) : null;
    visit = json['visit'] != null ? new Visit.fromJson(json['visit']) : null;
    visitDetails = json['visitDetails'] != null
        ? new VisitDetails.fromJson(json['visitDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.attendance != null) {
      data['attendance'] = this.attendance!.toJson();
    }
    if (this.orders != null) {
      data['orders'] = this.orders!.toJson();
    }
    if (this.payments != null) {
      data['payments'] = this.payments!.toJson();
    }
    if (this.sales != null) {
      data['sales'] = this.sales!.toJson();
    }
    if (this.visit != null) {
      data['visit'] = this.visit!.toJson();
    }
    if (this.visitDetails != null) {
      data['visitDetails'] = this.visitDetails!.toJson();
    }
    return data;
  }
}

class Attendance {
  String? endTime;
  String? startTime;

  Attendance({this.endTime, this.startTime});

  Attendance.fromJson(Map<String, dynamic> json) {
    endTime = json['EndTime'];
    startTime = json['StartTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['EndTime'] = this.endTime;
    data['StartTime'] = this.startTime;
    return data;
  }
}

class Orders {
  String? prevOrder;
  String? totalOrder;

  Orders({this.prevOrder, this.totalOrder});

  Orders.fromJson(Map<String, dynamic> json) {
    prevOrder = json['PrevOrder'] ?? "";
    totalOrder = json['TotalOrder'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PrevOrder'] = this.prevOrder;
    data['TotalOrder'] = this.totalOrder;
    return data;
  }
}

class Payments {
  String? paymentTarget;
  String? prevPayment;
  String? targetStatus;
  String? totalPayment;

  Payments(
      {this.paymentTarget,
        this.prevPayment,
        this.targetStatus,
        this.totalPayment});

  Payments.fromJson(Map<String, dynamic> json) {
    paymentTarget = json['PaymentTarget'] ?? "";
    prevPayment = json['PrevPayment'] ?? "";
    targetStatus = json['TargetStatus'] ?? "";
    totalPayment = json['TotalPayment'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PaymentTarget'] = this.paymentTarget;
    data['PrevPayment'] = this.prevPayment;
    data['TargetStatus'] = this.targetStatus;
    data['TotalPayment'] = this.totalPayment;
    return data;
  }
}

class Sales {
  String? prevSales;
  String? salesTarget;
  String? targetStatus;
  String? totalSales;

  Sales({this.prevSales, this.salesTarget, this.targetStatus, this.totalSales});

  Sales.fromJson(Map<String, dynamic> json) {
    prevSales = json['PrevSales'] ?? "";
    salesTarget = json['SalesTarget'] ?? "";
    targetStatus = json['TargetStatus'] ?? "";
    totalSales = json['TotalSales'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PrevSales'] = this.prevSales;
    data['SalesTarget'] = this.salesTarget;
    data['TargetStatus'] = this.targetStatus;
    data['TotalSales'] = this.totalSales;
    return data;
  }
}

class Visit {
  String? prevVisit;
  String? targetStatus;
  String? totalVisit;
  String? visitTarget;

  Visit({this.prevVisit, this.targetStatus, this.totalVisit, this.visitTarget});

  Visit.fromJson(Map<String, dynamic> json) {
    prevVisit = json['PrevVisit'] ?? "";
    targetStatus = json['TargetStatus'] ?? "";
    totalVisit = json['TotalVisit'] ?? "";
    visitTarget = json['VisitTarget'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PrevVisit'] = this.prevVisit;
    data['TargetStatus'] = this.targetStatus;
    data['TotalVisit'] = this.totalVisit;
    data['VisitTarget'] = this.visitTarget;
    return data;
  }
}

class VisitDetails {
  String? address;
  String? customerName;
  String? visitEntryID;
  String? managerUserID;
  String? managerUserName;
  String? visitStartTime;
  String? visitType;

  VisitDetails(
      {this.address,
        this.customerName,
        this.visitEntryID,
        this.managerUserID,
        this.managerUserName,
        this.visitStartTime,
        this.visitType});

  VisitDetails.fromJson(Map<String, dynamic> json) {
    address = json['Address'] ?? "";
    customerName = json['CustomerName'] ?? "";
    visitEntryID = json['VisitEntryID'] ?? "";
    managerUserID = json['ManagerUserID'] ?? "";
    managerUserName = json['ManagerUserName'] ?? "";
    visitStartTime = json['VisitStartTime'] ?? "";
    visitType = json['VisitType'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Address'] = this.address;
    data['CustomerName'] = this.customerName;
    data['VisitEntryID'] = this.visitEntryID;
    data['VisitStartTime'] = this.visitStartTime;
    data['VisitType'] = this.visitType;
    return data;
  }
}