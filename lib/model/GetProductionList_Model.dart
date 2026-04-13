/// Model classes generated for the **GetProductionListModel** response.
/// Adjust the field types if any value should be something other than `String`
/// (e.g. `int`, `DateTime`, etc.).  All fields are nullable to match the
/// sample JSON exactly; remove the `?` if you prefer non‑nullable fields.

class GetProductionListModel {
  List<ProductionData>? data;
  String? message;
  int? status;

  GetProductionListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetProductionListModel.fromJson(Map<String, dynamic> json) {
    return GetProductionListModel(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ProductionData.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      status: json['status'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data?.map((e) => e.toJson()).toList(),
    'message': message,
    'status': status,
  };
}

class ProductionData {
  String? aWire;
  String? cNo;
  String? customerID;
  String? customerName;
  String? fromSrNo;
  String? machineID;
  String? machineName;
  String? orderNo;
  String? otherSideLogo;
  String? personName;
  String? productionDate; // consider DateTime if you parse the string
  String? productionID;
  String? productionNo;
  String? purchaseOrderID;
  String? sealInsertName;
  String? sealSize;
  String? sealSizeID;
  String? srCode;
  String? toSrNo;
  String? userID;

  ProductionData({
    this.aWire,
    this.cNo,
    this.customerID,
    this.customerName,
    this.fromSrNo,
    this.machineID,
    this.machineName,
    this.orderNo,
    this.otherSideLogo,
    this.personName,
    this.productionDate,
    this.productionID,
    this.productionNo,
    this.purchaseOrderID,
    this.sealInsertName,
    this.sealSize,
    this.sealSizeID,
    this.srCode,
    this.toSrNo,
    this.userID,
  });

  factory ProductionData.fromJson(Map<String, dynamic> json) {
    return ProductionData(
      aWire: json['AWire'] ?? " ",
      cNo: json['CNo'] ?? " ",
      customerID: json['CustomerID'] ?? " ",
      customerName: json['CustomerName'] ?? " ",
      fromSrNo: json['FromSrNo'] ?? " ",
      machineID: json['MachineID'] ?? " ",
      machineName: json['MachineName'] ?? " ",
      orderNo: json['OrderNo'] ?? " ",
      otherSideLogo: json['OtherSideLogo'] ?? " ",
      personName: json['PersonName'] ?? " ",
      productionDate: json['ProductionDate'] ?? " ",
      productionID: json['ProductionID']?? " ",
      productionNo: json['ProductionNo'] ?? " ",
      purchaseOrderID: json['PurchaseOrderID'] ?? " ",
      sealInsertName: json['SealInsertName'] ?? " ",
      sealSize: json['SealSize'] ?? " ",
      sealSizeID: json['SealSizeID'] ?? " ",
      srCode: json['SrCode'] ?? " ",
      toSrNo: json['ToSrNo'] ?? " ",
      userID: json['UserID'] ?? " ",
    );
  }

  Map<String, dynamic> toJson() => {
    'AWire': aWire,
    'CNo': cNo,
    'CustomerID': customerID,
    'CustomerName': customerName,
    'FromSrNo': fromSrNo,
    'MachineID': machineID,
    'MachineName': machineName,
    'OrderNo': orderNo,
    'OtherSideLogo': otherSideLogo,
    'PersonName': personName,
    'ProductionDate': productionDate,
    'ProductionID': productionID,
    'ProductionNo': productionNo,
    'PurchaseOrderID': purchaseOrderID,
    'SealInsertName': sealInsertName,
    'SealSize': sealSize,
    'SealSizeID': sealSizeID,
    'SrCode': srCode,
    'ToSrNo': toSrNo,
    'UserID': userID,
  };
}
