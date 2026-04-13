class GetItemListModel {
  List<ItemData>? data;
  String? message;
  int? status;

  GetItemListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetItemListModel.fromJson(Map<String, dynamic> json) {
    return GetItemListModel(
      data: (json['data'] as List?)
          ?.map((e) => ItemData.fromJson(e as Map<String, dynamic>))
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

class ItemData {
  String? itemId;
  String? itemName;

  ItemData({
    this.itemId,
    this.itemName,
  });

  factory ItemData.fromJson(Map<String, dynamic> json) {
    return ItemData(
      itemId: json['ItemID'] as String?,
      itemName: json['ItemName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ItemID': itemId,
      'ItemName': itemName,
    };
  }
}
