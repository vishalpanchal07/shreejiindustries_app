class GetUserListModel {
  List<Data>? data;
  String? message;
  int? status;

  GetUserListModel({this.data, this.message, this.status});

  GetUserListModel.fromJson(Map<String, dynamic> json) {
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
  String? acNo;
  String? address;
  String? adharNo;
  String? bankName;
  String? bonusDate;
  String? bonusType;
  String? branch;
  String? branchChildId;
  String? branchId;
  String? breakHours;
  String? catAddress;
  String? cityID;
  String? createdBy;
  String? createdDate;
  String? customerID;
  String? dateofBirth;
  String? departmentId;
  String? email;
  String? employeeCode;
  String? employeeCodeNo;
  String? experience;
  String? fAtherNAme;
  String? gender;
  String? iFSCCode;
  String? isActive;
  String? loan;
  String? maritalStatus;
  String? markOfIdentification;
  String? mobileNo;
  String? nationality;
  String? parmenantAddress;
  String? personName;
  String? refUserID;
  String? remarks;
  String? salary;
  String? salaryType;
  String? serviceBookNo;
  String? stateID;
  String? surname;
  String? type;
  String? typeOfEmp;
  String? userID;
  String? userName;
  String? usertype;
  String? weeklyOff;

  Data(
      {this.acNo,
        this.address,
        this.adharNo,
        this.bankName,
        this.bonusDate,
        this.bonusType,
        this.branch,
        this.branchChildId,
        this.branchId,
        this.breakHours,
        this.catAddress,
        this.cityID,
        this.createdBy,
        this.createdDate,
        this.customerID,
        this.dateofBirth,
        this.departmentId,
        this.email,
        this.employeeCode,
        this.employeeCodeNo,
        this.experience,
        this.fAtherNAme,
        this.gender,
        this.iFSCCode,
        this.isActive,
        this.loan,
        this.maritalStatus,
        this.markOfIdentification,
        this.mobileNo,
        this.nationality,
        this.parmenantAddress,
        this.personName,
        this.refUserID,
        this.remarks,
        this.salary,
        this.salaryType,
        this.serviceBookNo,
        this.stateID,
        this.surname,
        this.type,
        this.typeOfEmp,
        this.userID,
        this.userName,
        this.usertype,
        this.weeklyOff});

  Data.fromJson(Map<String, dynamic> json) {
    acNo = json['AcNo'];
    address = json['Address'];
    adharNo = json['AdharNo'];
    bankName = json['BankName'];
    bonusDate = json['BonusDate'];
    bonusType = json['BonusType'];
    branch = json['Branch'];
    branchChildId = json['BranchChildId'];
    branchId = json['BranchId'];
    breakHours = json['BreakHours'];
    catAddress = json['CatAddress'];
    cityID = json['CityID'];
    createdBy = json['CreatedBy'];
    createdDate = json['CreatedDate'];
    customerID = json['CustomerID'];
    dateofBirth = json['DateofBirth'];
    departmentId = json['DepartmentId'];
    email = json['Email'];
    employeeCode = json['EmployeeCode'];
    employeeCodeNo = json['EmployeeCodeNo'];
    experience = json['Experience'];
    fAtherNAme = json['FAtherNAme'];
    gender = json['Gender'];
    iFSCCode = json['IFSCCode'];
    isActive = json['IsActive'];
    loan = json['Loan'];
    maritalStatus = json['MaritalStatus'];
    markOfIdentification = json['MarkOfIdentification'];
    mobileNo = json['MobileNo'];
    nationality = json['Nationality'];
    parmenantAddress = json['ParmenantAddress'];
    personName = json['PersonName'];
    refUserID = json['RefUserID'];
    remarks = json['Remarks'];
    salary = json['Salary'];
    salaryType = json['SalaryType'];
    serviceBookNo = json['ServiceBookNo'];
    stateID = json['StateID'];
    surname = json['Surname'];
    type = json['Type'];
    typeOfEmp = json['TypeOfEmp'];
    userID = json['UserID'];
    userName = json['UserName'];
    usertype = json['Usertype'];
    weeklyOff = json['WeeklyOff'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AcNo'] = this.acNo;
    data['Address'] = this.address;
    data['AdharNo'] = this.adharNo;
    data['BankName'] = this.bankName;
    data['BonusDate'] = this.bonusDate;
    data['BonusType'] = this.bonusType;
    data['Branch'] = this.branch;
    data['BranchChildId'] = this.branchChildId;
    data['BranchId'] = this.branchId;
    data['BreakHours'] = this.breakHours;
    data['CatAddress'] = this.catAddress;
    data['CityID'] = this.cityID;
    data['CreatedBy'] = this.createdBy;
    data['CreatedDate'] = this.createdDate;
    data['CustomerID'] = this.customerID;
    data['DateofBirth'] = this.dateofBirth;
    data['DepartmentId'] = this.departmentId;
    data['Email'] = this.email;
    data['EmployeeCode'] = this.employeeCode;
    data['EmployeeCodeNo'] = this.employeeCodeNo;
    data['Experience'] = this.experience;
    data['FAtherNAme'] = this.fAtherNAme;
    data['Gender'] = this.gender;
    data['IFSCCode'] = this.iFSCCode;
    data['IsActive'] = this.isActive;
    data['Loan'] = this.loan;
    data['MaritalStatus'] = this.maritalStatus;
    data['MarkOfIdentification'] = this.markOfIdentification;
    data['MobileNo'] = this.mobileNo;
    data['Nationality'] = this.nationality;
    data['ParmenantAddress'] = this.parmenantAddress;
    data['PersonName'] = this.personName;
    data['RefUserID'] = this.refUserID;
    data['Remarks'] = this.remarks;
    data['Salary'] = this.salary;
    data['SalaryType'] = this.salaryType;
    data['ServiceBookNo'] = this.serviceBookNo;
    data['StateID'] = this.stateID;
    data['Surname'] = this.surname;
    data['Type'] = this.type;
    data['TypeOfEmp'] = this.typeOfEmp;
    data['UserID'] = this.userID;
    data['UserName'] = this.userName;
    data['Usertype'] = this.usertype;
    data['WeeklyOff'] = this.weeklyOff;
    return data;
  }
}
