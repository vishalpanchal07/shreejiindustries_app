/// get_mould_list_model.dart
class GetMouldListModel {
  List<MouldData>? data;
  String? message;
  int? status;

  GetMouldListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetMouldListModel.fromJson(Map<String, dynamic> json) {
    return GetMouldListModel(
      data: (json['data'] as List?)
          ?.map((e) => MouldData.fromJson(e as Map<String, dynamic>))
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

/// Individual mould entry
class MouldData {
  String? mouldId;
  String? mouldName;

  MouldData({
    this.mouldId,
    this.mouldName,
  });

  factory MouldData.fromJson(Map<String, dynamic> json) {
    return MouldData(
      mouldId: json['MouldID'] as String?,
      mouldName: json['MouldName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'MouldID': mouldId,
      'MouldName': mouldName,
    };
  }
}
