class ChangePasswordModel {
  String? message;
  int? status;

  ChangePasswordModel({this.message, this.status});

  ChangePasswordModel.fromJson( dynamic json) {
    message = json['message'] ?? "";
    status = json['status'] ?? "";
  }
}