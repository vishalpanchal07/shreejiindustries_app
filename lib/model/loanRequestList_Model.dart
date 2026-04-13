class LoanRequestListModel {
  List<LoanData>? data;
  String? message;
  int? status;

  LoanRequestListModel({this.data, this.message, this.status});

  LoanRequestListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <LoanData>[];
      json['data'].forEach((v) {
        data!.add(LoanData.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}

class LoanData {
  String? amount;
  String? installmentAmount;
  String? loanRequestID;
  String? loanRequestNo;
  String? loanType;
  String? loanTypeID;
  String? remarks;
  String? requestDate;
  String? status;
  String? tenure;
  String? userID;

  LoanData({
    this.amount,
    this.installmentAmount,
    this.loanRequestID,
    this.loanRequestNo,
    this.loanType,
    this.loanTypeID,
    this.remarks,
    this.requestDate,
    this.status,
    this.tenure,
    this.userID,
  });

  LoanData.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'];
    installmentAmount = json['InstallmentAmount'];
    loanRequestID = json['LoanRequestID'];
    loanRequestNo = json['LoanRequestNo'];
    loanType = json['LoanType'];
    loanTypeID = json['LoanTypeID'];
    remarks = json['Remarks'];
    requestDate = json['RequestDate'];
    status = json['Status'];
    tenure = json['Tenure'];
    userID = json['UserID'];
  }

  Map<String, dynamic> toJson() {
    return {
      'Amount': amount,
      'InstallmentAmount': installmentAmount,
      'LoanRequestID': loanRequestID,
      'LoanRequestNo': loanRequestNo,
      'LoanType': loanType,
      'loanTypeID': loanTypeID,
      'Remarks': remarks,
      'RequestDate': requestDate,
      'Status': status,
      'Tenure': tenure,
      'UserID': userID,
    };
  }
}
