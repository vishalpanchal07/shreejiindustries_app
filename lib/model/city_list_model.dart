class CityListModel {
  List<Data>? data;
  String? message;
  int? status;

  CityListModel({this.data, this.message, this.status});

  CityListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? cityID;
  String? cityName;
  String? stateID;

  Data({this.cityID, this.cityName, this.stateID});

  Data.fromJson(Map<String, dynamic> json) {
    cityID = json['CityID'];
    cityName = json['CityName'];
    stateID = json['StateID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['CityID'] = this.cityID;
    data['CityName'] = this.cityName;
    data['StateID'] = this.stateID;
    return data;
  }
}