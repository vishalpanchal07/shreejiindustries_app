/// get_process_list_model.dart
class GetProcessListModel {
  List<ProcessData>? data;
  String? message;
  int? status;

  GetProcessListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetProcessListModel.fromJson(Map<String, dynamic> json) {
    return GetProcessListModel(
      data: (json['data'] as List?)
          ?.map((e) => ProcessData.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      status: json['status'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((e) => e.toJson()).toList(),
      'message': message,
      'status': status,
    };
  }
}

/// Individual process entry
class ProcessData {
  String? processId;
  String? processName;

  ProcessData({
    this.processId,
    this.processName,
  });

  factory ProcessData.fromJson(Map<String, dynamic> json) {
    return ProcessData(
      processId: json['ProcessID'] as String?,
      processName: json['ProcessName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ProcessID': processId,
      'ProcessName': processName,
    };
  }
}
