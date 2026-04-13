import 'dart:io';

class UserProfileDetailsModel {
  String? Name;
  String? BirthDate;
  String? City;
  String? Pincode;
  String? MobileNo;
  String? Address;
  String? UserEmail;
  File? SelectFile;

  UserProfileDetailsModel(
      this.Name,
      this.BirthDate,
      this.City,
      this.Pincode,
      this.MobileNo,
      this.Address,
      this.UserEmail,
      this.SelectFile);
}
