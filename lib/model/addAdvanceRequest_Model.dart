class AddAdvanceRequestModel {
  AdvanceRequestIDData? list;
  String? message;
  int? status;

  AddAdvanceRequestModel({this.list, this.message, this.status});

  AddAdvanceRequestModel.fromJson(Map<String, dynamic> json) {
    list = json['List'] != null ? AdvanceRequestIDData.fromJson(json['List']) : null;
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

class AdvanceRequestIDData {
  String? advanceRequestID;

  AdvanceRequestIDData({this.advanceRequestID});

  AdvanceRequestIDData.fromJson(Map<String, dynamic> json) {
    advanceRequestID = json['AdvanceRequestID'];
  }

  Map<String, dynamic> toJson() {
    return {
      'AdvanceRequestID': advanceRequestID,
    };
  }
}
