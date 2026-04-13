class ProfileImageUploadModel {
  String? imagePath;
  String? message;
  int? status;

  ProfileImageUploadModel({this.imagePath, this.message, this.status});

  ProfileImageUploadModel.fromJson(Map<String, dynamic> json) {
    imagePath = json['imagePath'] ?? "";
    message = json['message'] ?? "";
    status = json['status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['imagePath'] = this.imagePath;
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}
