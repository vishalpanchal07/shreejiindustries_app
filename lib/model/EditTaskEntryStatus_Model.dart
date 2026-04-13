class EditTaskEntryStatusModel {
  Data? data;
  String? message;
  int? status;

  EditTaskEntryStatusModel({this.data, this.message, this.status});

  EditTaskEntryStatusModel.fromJson(Map<String, dynamic> json) {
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
  List<DoneList>? doneList;
  List<PendingList>? pendingList;

  Data({this.doneList, this.pendingList});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['DoneList'] != null) {
      doneList = <DoneList>[];
      json['DoneList'].forEach((v) {
        doneList!.add(new DoneList.fromJson(v));
      });
    }
    if (json['PendingList'] != null) {
      pendingList = <PendingList>[];
      json['PendingList'].forEach((v) {
        pendingList!.add(new PendingList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.doneList != null) {
      data['DoneList'] = this.doneList!.map((v) => v.toJson()).toList();
    }
    if (this.pendingList != null) {
      data['PendingList'] = this.pendingList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DoneList {
  String? remarks;
  String? startDate;
  String? status;
  String? taskEntryID;
  String? userID;

  DoneList(
      {this.remarks,
        this.startDate,
        this.status,
        this.taskEntryID,
        this.userID});

  DoneList.fromJson(Map<String, dynamic> json) {
    remarks = json['Remarks'] ?? "";
    startDate = json['StartDate'] ?? "";
    status = json['Status'] ?? "";
    taskEntryID = json['TaskEntryID'] ?? "";
    userID = json['UserID'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Remarks'] = this.remarks;
    data['StartDate'] = this.startDate;
    data['Status'] = this.status;
    data['TaskEntryID'] = this.taskEntryID;
    data['UserID'] = this.userID;
    return data;
  }
}
class PendingList {
  String? remarks;
  String? startDate;
  String? status;
  String? taskEntryID;
  String? userID;

  PendingList(
      {this.remarks,
        this.startDate,
        this.status,
        this.taskEntryID,
        this.userID});

  PendingList.fromJson(Map<String, dynamic> json) {
    remarks = json['Remarks'] ?? "";
    startDate = json['StartDate'] ?? "";
    status = json['Status'] ?? "";
    taskEntryID = json['TaskEntryID'] ?? "";
    userID = json['UserID'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Remarks'] = this.remarks;
    data['StartDate'] = this.startDate;
    data['Status'] = this.status;
    data['TaskEntryID'] = this.taskEntryID;
    data['UserID'] = this.userID;
    return data;
  }
}