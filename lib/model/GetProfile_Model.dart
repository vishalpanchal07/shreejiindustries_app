class GetProfileModel {
  List<ProfileData>? data;
  String? message;
  int? status;

  GetProfileModel({this.data, this.message, this.status});

  GetProfileModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <ProfileData>[];
      json['data'].forEach((v) {
        data!.add(ProfileData.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    if (data != null) {
      result['data'] = data!.map((v) => v.toJson()).toList();
    }
    result['message'] = message;
    result['status'] = status;
    return result;
  }
}

class ProfileData {
  String? address;
  String? birthDate;
  String? mobileNo;
  String? name;
  String? pincode;
  String? profileImage;
  String? userEmail;
  String? userID;

  ProfileData({
    this.address,
    this.birthDate,
    this.mobileNo,
    this.name,
    this.pincode,
    this.profileImage,
    this.userEmail,
    this.userID,
  });

  ProfileData.fromJson(Map<String, dynamic> json) {
    address = json['Address'] ?? "";
    birthDate = json['BirthDate'] ?? "";
    mobileNo = json['MobileNo'] ?? "";
    name = json['Name'] ?? "";
    pincode = json['Pincode'] ?? "";
    profileImage = json['ProfileImage'] ?? "";
    userEmail = json['UserEmail'] ?? "";
    userID = json['UserID'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['Address'] = address;
    result['BirthDate'] = birthDate;
    result['MobileNo'] = mobileNo;
    result['Name'] = name;
    result['Pincode'] = pincode;
    result['ProfileImage'] = profileImage;
    result['UserEmail'] = userEmail;
    result['UserID'] = userID;
    return result;
  }
}
