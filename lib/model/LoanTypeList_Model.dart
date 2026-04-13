class LoanTypeListModel {
  List<LoanType>? data;
  String? message;
  int? status;

  LoanTypeListModel({this.data, this.message, this.status});

  LoanTypeListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <LoanType>[];
      json['data'].forEach((v) {
        data!.add(LoanType.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class LoanType {
  String? loanType;
  String? loanTypeID;

  LoanType({this.loanType, this.loanTypeID});

  LoanType.fromJson(Map<String, dynamic> json) {
    loanType = json['LoanType'] ?? "";
    loanTypeID = json['LoanTypeID'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['LoanType'] = loanType;
    data['LoanTypeID'] = loanTypeID;
    return data;
  }
}
