/// get_machine_list_model.dart
class GetMachineListModel {
  List<MachineData>? data;
  String? message;
  int? status;

  GetMachineListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetMachineListModel.fromJson(Map<String, dynamic> json) {
    return GetMachineListModel(
      data: (json['data'] as List?)
          ?.map((e) => MachineData.fromJson(e as Map<String, dynamic>))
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

/// Single machine entry
class MachineData {
  String? machineId;
  String? machineName;

  MachineData({
    this.machineId,
    this.machineName,
  });

  factory MachineData.fromJson(Map<String, dynamic> json) {
    return MachineData(
      machineId: json['MachineID'] as String?,
      machineName: json['MachineName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'MachineID': machineId,
      'MachineName': machineName,
    };
  }
}
