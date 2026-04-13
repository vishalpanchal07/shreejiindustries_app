/// add_production_model.dart
class AddProductionModel {
  ProductionIdList? list;
  String? message;
  int? status;

  AddProductionModel({
    this.list,
    this.message,
    this.status,
  });

  factory AddProductionModel.fromJson(Map<String, dynamic> json) {
    return AddProductionModel(
      list: json['List'] != null
          ? ProductionIdList.fromJson(json['List'] as Map<String, dynamic>)
          : null,
      message: json['message'] as String?,
      status: json['status'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'List': list?.toJson(),
      'message': message,
      'status': status,
    };
  }
}

/// Inner object under "List"
class ProductionIdList {
  String? productionId;

  ProductionIdList({this.productionId});

  factory ProductionIdList.fromJson(Map<String, dynamic> json) {
    return ProductionIdList(
      productionId: json['ProductionID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ProductionID': productionId,
    };
  }
}
