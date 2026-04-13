class AddLoanRequestModel {
  LoanRequestIDData? list;
  String? message;
  int? status;

  AddLoanRequestModel({this.list, this.message, this.status});

  AddLoanRequestModel.fromJson(Map<String, dynamic> json) {
    list = json['List'] != null ? LoanRequestIDData.fromJson(json['List']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    if (list != null) {
      map['List'] = list!.toJson();
    }
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}

class LoanRequestIDData {
  String? loanRequestID;

  LoanRequestIDData({this.loanRequestID});

  LoanRequestIDData.fromJson(Map<String, dynamic> json) {
    loanRequestID = json['LoanRequestID'] ?? "";
  }

  Map<String, dynamic> toJson() {
    return {
      'LoanRequestID': loanRequestID,
    };
  }
}
