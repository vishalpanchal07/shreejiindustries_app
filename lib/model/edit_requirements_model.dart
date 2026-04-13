import 'dart:io';

class EditRequirementDetailsModel {
  String? fromDate;
  String? toDate;
  String? remarks;
  String? totalAmount;
  String? orderDetailsJson;

  EditRequirementDetailsModel(
    this.fromDate,
    this.toDate,
    this.remarks,
    this.totalAmount,
    this.orderDetailsJson,
  );
}
