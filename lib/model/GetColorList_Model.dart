/// get_color_list_model.dart
class GetColorListModel {
  List<ColorData>? data;
  String? message;
  int? status;

  GetColorListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetColorListModel.fromJson(Map<String, dynamic> json) {
    return GetColorListModel(
      data: (json['data'] as List?)
          ?.map((e) => ColorData.fromJson(e as Map<String, dynamic>))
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

/// Single color entry
class ColorData {
  String? colorId;
  String? colorName;

  ColorData({
    this.colorId,
    this.colorName,
  });

  factory ColorData.fromJson(Map<String, dynamic> json) {
    return ColorData(
      colorId: json['ColorID'] as String?,
      colorName: json['ColorName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ColorID': colorId,
      'ColorName': colorName,
    };
  }
}
