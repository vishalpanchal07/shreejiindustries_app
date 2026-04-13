import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shreejiindustries/UI/Production%20Entry/production_List_Screen.dart';
import 'package:shreejiindustries/api/api_call.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/model/AddProduction_Model.dart';
import 'package:shreejiindustries/model/GetColorList_Model.dart';
import 'package:shreejiindustries/model/GetCustomerList_Model.dart';
import 'package:shreejiindustries/model/GetItemList_Model.dart';
import 'package:shreejiindustries/model/GetMachineList_Model.dart';
import 'package:shreejiindustries/model/GetMouldList_Model.dart';
import 'package:shreejiindustries/model/GetProcessList_Model.dart';
import 'package:shreejiindustries/model/GetProductionList_Model.dart';
import 'package:shreejiindustries/model/GetSealSizeList_Model.dart';
import 'package:shreejiindustries/model/ProductionChild_Model.dart';
import 'package:shreejiindustries/model/PurchaseOrderList_Model.dart';

class ProductionController extends GetxController {
// Form field controllers
  final TextEditingController plasticSealController = TextEditingController();
  final TextEditingController machineController = TextEditingController();
  final TextEditingController cNoController = TextEditingController();
  final TextEditingController aWireController = TextEditingController();
  final TextEditingController colourController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  final TextEditingController srStartController = TextEditingController();
  final TextEditingController srEndController = TextEditingController();
  final TextEditingController sealInsertController = TextEditingController();
  final TextEditingController sealSizeController = TextEditingController();
  final TextEditingController otherSideLogoController = TextEditingController();
  final TextEditingController processController = TextEditingController();
  final TextEditingController operatorController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();
  final TextEditingController wastageController = TextEditingController();
  final TextEditingController readyProcessController = TextEditingController();

  RxList<GetProductionListModel> productionList =
      <GetProductionListModel>[].obs;
  late Future<GetProductionListModel> productionListObs;
  RxList<AddProductionModel> addProduction = <AddProductionModel>[].obs;
  late Future<AddProductionModel> addProductionObs;
  RxList<GetCustomerListModel> customerList = <GetCustomerListModel>[].obs;
  late Future<GetCustomerListModel> customerListObs;
  RxList<GetPurchaseOrderListModel> purchaseOrderList =
      <GetPurchaseOrderListModel>[].obs;
  late Future<GetPurchaseOrderListModel> purchaseOrderListObs;
  RxList<GetItemListModel> itemList = <GetItemListModel>[].obs;
  late Future<GetItemListModel> itemListObs;
  RxList<GetMachineListModel> machineList = <GetMachineListModel>[].obs;
  late Future<GetMachineListModel> machineListObs;
  RxList<GetMouldListModel> mouldList = <GetMouldListModel>[].obs;
  late Future<GetMouldListModel> mouldListObs;
  RxList<GetColorListModel> colorList = <GetColorListModel>[].obs;
  late Future<GetColorListModel> colorListObs;
  RxList<GetProcessListModel> processList = <GetProcessListModel>[].obs;
  late Future<GetProcessListModel> processListObs;
  RxList<GetSealSizeListModel> sealSizeList = <GetSealSizeListModel>[].obs;
  late Future<GetSealSizeListModel> sealSizeListObs;

  RxList<ProductionChildModel> productionChilds = <ProductionChildModel>[].obs;
  var ProductionChildSavedList = <Map<String, dynamic>>[].obs;
  DateTime selectedDate = DateTime.now(); // Initialize with current date
  DateTime? selected;
  RxInt srNoCounter = 1.obs;
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;
  var isLoading5 = false.obs;
  var isLoading6 = false.obs;
  var isLoading7 = false.obs;
  var isLoading8 = false.obs;
  var isLoading9 = false.obs;
  var currentMonthYear = '';

  var selectedCustomer = 'Select Company Name'.obs;
  var CustomerID = "".obs;
  var selectedItem = 'Select Item'.obs;
  var ItemID = "".obs;
  var selectedMachine = 'Select Machine'.obs;
  var MachineID = "".obs;
  var selectedPurchaseOrder = 'Select PurchaseOrder'.obs;
  var PurchaseOrderID = "".obs;
  var selectedMould = 'Select Mould'.obs;
  var MouldID = "".obs;
  var selectedColor = 'Select Color'.obs;
  var ColorID = "".obs;
  var selectedProcess = 'Select Process'.obs;
  var ProcessID = "".obs;
  var selectedSealSize = 'Select Seal Size'.obs;
  var SealSizeID = "".obs;
  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];

  addProductionCall(
    String ProductionID,
    String ProductionNo,
    String ProductionDate,
    String CustomerID,
    String PurchaseOrderID,
    String ItemID,
    String MachineID,
    String MouldID,
    String ColorID,
    String CNo,
    String FromSrNo,
    String ToSrNo,
    String SrCode,
    String AWire,
    String SealSizeID,
    String SealInsertName,
    String OtherSideLogo,
    String FinancialYear,
    String CreatedBy,
    String CreatedDate,
    List<Map<String, dynamic>> productionChilds,
  ) {
    isLoading8(true);
    addProductionObs = APICall().addProductionResponse(
        ProductionID,
        ProductionNo,
        ProductionDate,
        CustomerID,
        PurchaseOrderID,
        ItemID,
        MachineID,
        MouldID,
        ColorID,
        CNo,
        FromSrNo,
        ToSrNo,
        SrCode,
        AWire,
        SealSizeID,
        SealInsertName,
        OtherSideLogo,
        FinancialYear,
        CreatedBy,
        CreatedDate,
        productionChilds);
    addProductionObs.then((value) {
      addProduction.add(value);
      isLoading8(false);
      update();
      if (value.status.toString() == "1") {
        Get.snackbar(
          "Success",
          "Production Entry Added Successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        // Get.snackbar('Alert', value.message.toString(),
        //     colorText: AppColors.white, backgroundColor: Colors.green);
        resetProductionChildState();
        Get.to(Production_List_Screen());
      } else if (value.status.toString() == "-1") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

  // void updateProductionChild(String userID, String processID, String lums,
  //     String qty, String totalWaste, String readyProcess, String srno) {
  //   final index = productionChilds.indexWhere((item) => item.SrNo == srno);
  //   if (index != -1) {
  //     productionChilds[index] = ProductionChildModel(
  //       SrNo: srno,
  //       UserID: userID,
  //       ProcessID: processID,
  //       Qty: qty,
  //       Totalwaste: totalWaste,
  //       ReadyProcess: readyProcess,
  //       Lums: lums,
  //     );
  //     ProductionChildSavedList[index] = {
  //       'SrNo': srno,
  //       'UserID': userID,
  //       'ProcessID': processID,
  //       'Qty': qty,
  //       'Totalwaste': totalWaste,
  //       'ReadyProcess': readyProcess,
  //       'Lums': lums,
  //     };
  //     productionChilds.refresh();
  //   }
  // }
  //
  // void addProductionChild(String userID, String processID, String lums,
  //     String qty, String totalWaste, String readyProcess, String srno) {
  //   String newSrNo = (productionChilds.length + 1).toString();
  //   productionChilds.add(ProductionChildModel(
  //     SrNo: newSrNo,
  //     UserID: userID,
  //     ProcessID: processID,
  //     Qty: qty,
  //     Totalwaste: totalWaste,
  //     ReadyProcess: readyProcess,
  //     Lums: lums,
  //   ));
  //   ProductionChildSavedList.add({
  //     'SrNo': newSrNo,
  //     'UserID': userID,
  //     'ProcessID': processID,
  //     'Qty': qty,
  //     'Totalwaste': totalWaste,
  //     'ReadyProcess': readyProcess,
  //     'Lums': lums,
  //   });
  //   print("ProductionChildSavedList --->${ProductionChildSavedList}");
  //   update();
  // }
  //
  // void removeProductionChild(String srNo) {
  //   productionChilds.removeWhere((child) => child.SrNo == srNo);
  //   print('Before removal: $productionChilds');
  //   ProductionChildSavedList.removeWhere((child) => child['SrNo'] == srNo);
  //   print('After removal: $productionChilds');
  //   update();
  // }
  // void removeProductionChild(String srNo) {
  //   print('Before removal: $productionChilds');
  //   productionChilds.removeWhere((child) => child.SrNo == srNo);
  //   print('After removal: $productionChilds');
  // }
  void resetProductionChildState() {
    productionChilds.clear();
    ProductionChildSavedList.clear();
    srNoCounter.value = 1; // Reset SrNo counter to 1
    update();
  }
  void addProductionChild(String userID, String processID, String lums,
      String qty, String totalWaste, String readyProcess, String srno) {
    // Use the srNoCounter for sequential SrNo starting from 1
    String newSrNo = srNoCounter.value.toString();
    productionChilds.add(ProductionChildModel(
      SrNo: newSrNo,
      UserID: userID,
      ProcessID: processID,
      Qty: qty,
      Totalwaste: totalWaste,
      ReadyProcess: readyProcess,
      Lums: lums,
    ));
    ProductionChildSavedList.add({
      'SrNo': newSrNo,
      'UserID': userID,
      'ProcessID': processID,
      'Qty': qty,
      'Totalwaste': totalWaste,
      'ReadyProcess': readyProcess,
      'Lums': lums,
    });
    print("ProductionChildSavedList ---> $ProductionChildSavedList");
    srNoCounter.value++; // Increment the counter for the next item
    update();
  }

  void removeProductionChild(String srNo) {
    print('Before removal: $productionChilds');
    productionChilds.removeWhere((child) => child.SrNo == srNo);
    ProductionChildSavedList.removeWhere((child) => child['SrNo'] == srNo);
    print('After removal: $productionChilds');

    // Reassign SrNo sequentially starting from 1
    _reassignSrNo();
    update();
  }

  void _reassignSrNo() {
    // Reassign SrNo to both productionChilds and ProductionChildSavedList
    for (int i = 0; i < productionChilds.length; i++) {
      productionChilds[i].SrNo = (i + 1).toString();
      ProductionChildSavedList[i]['SrNo'] = (i + 1).toString();
    }
    srNoCounter.value = productionChilds.length + 1; // Set counter for next addition
    productionChilds.refresh(); // Refresh the observable list
    ProductionChildSavedList.refresh();
  }
  getProductionData(String? Month, String? Year) async {
    isLoading(true);
    productionList.clear();
    productionListObs = APICall().getProductionListResponse(Month, Year);
    productionListObs.then((value) {
      if (value.data != null) {
        productionList.addAll(
            value.data!.map((data) => GetProductionListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading(false);
      update();
    });
  }

  getCustomerData(String? Status) async {
    isLoading(true);
    customerList.clear();
    customerListObs = APICall().getCustomerListResponse(Status);
    customerListObs.then((value) {
      if (value.data != null) {
        customerList.addAll(
            value.data!.map((data) => GetCustomerListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading(false);
      update();
    });
  }

  getPurchaseOrderData(String? Status, String CustomerID) async {
    isLoading1(true);
    purchaseOrderList.clear();
    purchaseOrderListObs =
        APICall().getPurchaseOrderListResponse(Status, CustomerID);
    purchaseOrderListObs.then((value) {
      if (value.data != null) {
        purchaseOrderList.addAll(
            value.data!.map((data) => GetPurchaseOrderListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading1(false);
      update();
    });
  }

  getItemData(String? Status) async {
    isLoading2(true);
    itemList.clear();
    itemListObs = APICall().getItemListResponse(Status);
    itemListObs.then((value) {
      if (value.data != null) {
        itemList
            .addAll(value.data!.map((data) => GetItemListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading2(false);
      update();
    });
  }

  getMachineData(String? Status) async {
    isLoading3(true);
    machineList.clear();
    machineListObs = APICall().getMachineListResponse(Status);
    machineListObs.then((value) {
      if (value.data != null) {
        machineList.addAll(
            value.data!.map((data) => GetMachineListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading3(false);
      update();
    });
  }

  getMouldData(String? Status) async {
    isLoading4(true);
    mouldList.clear();
    mouldListObs = APICall().getMouldListResponse(Status);
    mouldListObs.then((value) {
      if (value.data != null) {
        mouldList
            .addAll(value.data!.map((data) => GetMouldListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading4(false);
      update();
    });
  }

  getColorData(String? Status) async {
    isLoading5(true);
    colorList.clear();
    colorListObs = APICall().getColorListResponse(Status);
    colorListObs.then((value) {
      if (value.data != null) {
        colorList
            .addAll(value.data!.map((data) => GetColorListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading5(false);
      update();
    });
  }

  getSealData(String? Status) async {
    isLoading6(true);
    sealSizeList.clear();
    sealSizeListObs = APICall().getSealSizeListResponse(Status);
    sealSizeListObs.then((value) {
      if (value.data != null) {
        sealSizeList.addAll(
            value.data!.map((data) => GetSealSizeListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading6(false);
      update();
    });
  }

  getProcessData(String? Status) async {
    isLoading7(true);
    processList.clear();
    processListObs = APICall().getProcessListResponse(Status);
    processListObs.then((value) {
      if (value.data != null) {
        processList.addAll(
            value.data!.map((data) => GetProcessListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading7(false);
      update();
    });
  }
}
