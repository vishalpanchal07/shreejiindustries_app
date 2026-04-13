class AddTaskEntryModel {
  TaskEntryList? list;
  String? message;
  int? status;

  AddTaskEntryModel({this.list, this.message, this.status});

  AddTaskEntryModel.fromJson(Map<String, dynamic> json) {
    list = json['List'] != null ? TaskEntryList.fromJson(json['List']) : null;
    message = json['message'];
    status = json['status'];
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

class TaskEntryList {
  String? taskEntryID;

  TaskEntryList({this.taskEntryID});

  TaskEntryList.fromJson(Map<String, dynamic> json) {
    taskEntryID = json['TaskEntryID'];
  }

  Map<String, dynamic> toJson() {
    return {
      'TaskEntryID': taskEntryID,
    };
  }
}
