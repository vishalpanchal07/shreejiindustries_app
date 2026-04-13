class GetCustomerListModel {
  List<CustomerData>? data;
  String? message;
  int? status;

  GetCustomerListModel({
    this.data,
    this.message,
    this.status,
  });

  factory GetCustomerListModel.fromJson(Map<String, dynamic> json) {
    return GetCustomerListModel(
      data: (json['data'] as List?)
          ?.map((e) => CustomerData.fromJson(e as Map<String, dynamic>))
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

class CustomerData {
  String? companyName;
  String? customerId;
  String? isApproved;
  String? mobileNo;

  CustomerData({
    this.companyName,
    this.customerId,
    this.isApproved,
    this.mobileNo,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) {
    return CustomerData(
      companyName: json['CompanyName'] ?? "",
      customerId: json['CustomerID']  ?? "",
      isApproved: json['IsApproved'] ?? "",
      mobileNo: json['MobileNo']  ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CompanyName': companyName,
      'CustomerID': customerId,
      'IsApproved': isApproved,
      'MobileNo': mobileNo,
    };
  }
}
