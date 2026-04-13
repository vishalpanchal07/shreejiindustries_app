class DeleteLoanRequestModel {
  String? message;
  int? status;

  DeleteLoanRequestModel({this.message, this.status});

  DeleteLoanRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}
