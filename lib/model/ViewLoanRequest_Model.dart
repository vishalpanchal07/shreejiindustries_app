class ViewLoanRequestDetailsModel {
  LoanData? data;
  String? message;
  int? status;

  ViewLoanRequestDetailsModel({this.data, this.message, this.status});

  ViewLoanRequestDetailsModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? LoanData.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    if (data != null) {
      map['data'] = data!.toJson();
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
      'Remarks': remarks,
      'RequestDate': requestDate,
      'Status': status,
      'Tenure': tenure,
      'UserID': userID,
    };
  }
}
