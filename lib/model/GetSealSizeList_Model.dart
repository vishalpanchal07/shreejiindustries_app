/// get_seal_size_list_model.dart
class GetSealSizeListModel {
  List<SealSizeData>? data;
  String? message;
  int? status;

  GetSealSizeListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetSealSizeListModel.fromJson(Map<String, dynamic> json) {
    return GetSealSizeListModel(
      data: (json['data'] as List?)
          ?.map((e) => SealSizeData.fromJson(e as Map<String, dynamic>))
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

/// Individual seal‑size entry
class SealSizeData {
  String? sealSize;
  String? sealSizeId;

  SealSizeData({
    this.sealSize,
    this.sealSizeId,
  });

  factory SealSizeData.fromJson(Map<String, dynamic> json) {
    return SealSizeData(
      sealSize: json['SealSize'] as String?,
      sealSizeId: json['SealSizeID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'SealSize': sealSize,
      'SealSizeID': sealSizeId,
    };
  }
}
