/// get_purchase_order_list_model.dart
class GetPurchaseOrderListModel {
  List<PurchaseOrderData>? data;
  String? message;
  int? status;

  GetPurchaseOrderListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetPurchaseOrderListModel.fromJson(Map<String, dynamic> json) {
    return GetPurchaseOrderListModel(
      data: (json['data'] as List?)
          ?.map((e) =>
          PurchaseOrderData.fromJson(e as Map<String, dynamic>))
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

/// Single purchase‑order entry
class PurchaseOrderData {
  String? orderNo;
  String? purchaseOrderId;

  PurchaseOrderData({
    this.orderNo,
    this.purchaseOrderId,
  });

  factory PurchaseOrderData.fromJson(Map<String, dynamic> json) {
    return PurchaseOrderData(
      orderNo: json['OrderNo'] as String?,
      purchaseOrderId: json['PurchaseOrderID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'OrderNo': orderNo,
      'PurchaseOrderID': purchaseOrderId,
    };
  }
}
