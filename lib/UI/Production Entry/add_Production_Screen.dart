import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shreejiindustries/UI/Production%20Entry/production_List_Screen.dart';
import 'package:shreejiindustries/common/app_colors.dart';
import 'package:shreejiindustries/common/utils.dart';
import 'package:shreejiindustries/controller/leave_Controller.dart';
import 'package:shreejiindustries/controller/production_Controller.dart';
import 'package:shreejiindustries/model/GetProcessList_Model.dart';

class Add_Production_Screen extends StatefulWidget {
  String? CustomerID;
  Add_Production_Screen({
    Key? key,
    this.CustomerID,
  }) : super(key: key);

  @override
  State<Add_Production_Screen> createState() => _Add_Production_ScreenState();
}

class _Add_Production_ScreenState extends State<Add_Production_Screen> {
  ProductionController productionController = Get.put(ProductionController());
  LeaveController leaveController = Get.put(LeaveController());
  Utils _utils = Utils();
  final _formKey = GlobalKey<FormState>();
  bool _showProcessList = false;
  final FocusNode _taskFocus = FocusNode();
  final FocusNode _cNoFocus = FocusNode();
  final FocusNode _aWireFocus = FocusNode();
  final FocusNode _itemFocus = FocusNode();
  final FocusNode _mouldFocus = FocusNode();
  final FocusNode _machineFocus = FocusNode();
  final FocusNode _colorFocus = FocusNode();
  final FocusNode _sealSizeFocus = FocusNode();
  final FocusNode _purchaseOrderFocus = FocusNode();
  final FocusNode _srStartFocus = FocusNode();
  final FocusNode _srEndFocus = FocusNode();
  final FocusNode _qtyFocus = FocusNode();
  final FocusNode _wastageFocus = FocusNode();
  final FocusNode _sealInsertFocus = FocusNode();
  final FocusNode _otherSideLogoFocus = FocusNode();
  final FocusNode _codeFocus = FocusNode();
  final FocusNode _srFromFocus = FocusNode();
  final FocusNode _srToFocus = FocusNode();
  final FocusNode _remarksFocus = FocusNode();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      leaveController.getEmployeeData("1");
      productionController.getCustomerData("1");
      productionController.getColorData("1");
      productionController.getItemData("1");
      productionController.getMachineData("1");
      productionController.getMouldData("1");
      productionController.getPurchaseOrderData("1", widget.CustomerID ?? "");
      productionController.getProcessData("1");
      productionController.getSealData("1");
      productionController.readyProcessController.clear();
      productionController.qtyController.clear();
      productionController.wastageController.clear();
      productionController.sealInsertController.clear();
      productionController.otherSideLogoController.clear();
      productionController.cNoController.clear();
      productionController.aWireController.clear();
      productionController.srStartController.clear();
      productionController.srEndController.clear();
      productionController.codeController.clear();
      productionController.selectedCustomer.value = 'Select Company Name';
      productionController.selectedColor.value = 'Select Color';
      productionController.selectedProcess.value = 'Select Process';
      productionController.selectedSealSize.value = 'Select Seal Size';
      productionController.selectedMachine.value = 'Select Machine';
      productionController.selectedItem.value = 'Select Item';
      productionController.selectedMould.value = 'Select Mould';
      productionController.selectedPurchaseOrder.value = 'Select PurchaseOrder';
      leaveController.selectedEmployeeName.value = 'Select Employee Name';
      productionController.CustomerID.value = '';
      productionController.ProductionChildSavedList.clear();
      productionController.productionChilds.clear();
    });
  }
  @override
  void dispose() async{
    _taskFocus.dispose();
    _cNoFocus.dispose();
    _aWireFocus.dispose();
    _itemFocus.dispose();
    _mouldFocus.dispose();
    _machineFocus.dispose();
    _colorFocus.dispose();
    _sealSizeFocus.dispose();
    _purchaseOrderFocus.dispose();
    _srStartFocus.dispose();
    _srEndFocus.dispose();
    _qtyFocus.dispose();
    _wastageFocus.dispose();
    _sealInsertFocus.dispose();
    _otherSideLogoFocus.dispose();
    _remarksFocus.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey1,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: Text(
          "Add Production",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () {
            Get.to(Production_List_Screen());
          },
          icon: Icon(CupertinoIcons.back, color: AppColors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => Container(
                    width: Get.width / 1.1,
                    margin:  EdgeInsets.symmetric(vertical: 5),
                    child: DropdownSearch<String>(
                      items: productionController.customerList
                          .expand((customer) => customer.data!)
                          .map((customerList) => customerList.companyName ?? '')
                          .toList(),
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        constraints: BoxConstraints(
                          maxHeight: Get.height / 5,
                          minWidth: Get.width / 8,
                        ),
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        baseStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          filled: true,
                          labelText: "Select Company Name",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blueAccent),
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.black26),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.purple),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),

                        ),
                      ),
                      selectedItem: productionController.selectedCustomer.value,
                      onChanged: (value) {
                        if (value != null && value.isNotEmpty) {
                          final selectCustomer = productionController
                              .customerList
                              .expand((c) => c.data!)
                              .firstWhere((c) => c.companyName == value);
                          productionController.selectedCustomer.value =
                              selectCustomer.companyName!;
                          productionController.getPurchaseOrderData(
                              "1", selectCustomer.customerId ?? "");
                          productionController.CustomerID.value =
                              selectCustomer.customerId ?? "";

                          productionController.selectedPurchaseOrder.value =
                              "Select PurchaseOrder";
                          productionController.PurchaseOrderID.value = "";
                        }
                      },
                      validator: (value) {
                        if (value == null || value == 'Select Company Name') {
                          return 'Please select an Company Name';
                        }
                        return null;
                      },
                    ),
                  )),
              _utils.buildSizeBox(),
              // Machine, C No., A.Wire
              Obx(() => Container(
                    width: Get.width / 1.1,
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: DropdownSearch<String>(
                      items: productionController.purchaseOrderList
                          .expand((purchaseOrder) => purchaseOrder.data!)
                          .map((purchaseOrderList) =>
                              purchaseOrderList.orderNo ?? '')
                          .toList(),
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        constraints: BoxConstraints(
                          maxHeight: Get.height / 5,
                          minWidth: Get.width / 8,
                        ),
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        baseStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          filled: true,
                          labelText: "Select PurchaseOrder",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blueAccent),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.black26),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.purple),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                        ),
                      ),
                      selectedItem:
                          productionController.selectedPurchaseOrder.value,
                      onChanged: (value) {
                        FocusScope.of(context).requestFocus(_cNoFocus);
                        if (value != null && value.isNotEmpty) {
                          final selectPurchaseOrder = productionController
                              .purchaseOrderList
                              .expand((i) => i.data ?? [])
                              .firstWhere((i) => i.orderNo == value);
                          productionController.selectedPurchaseOrder.value =
                              selectPurchaseOrder.orderNo!;

                          productionController.PurchaseOrderID.value =
                              selectPurchaseOrder.purchaseOrderId.toString();
                        }
                      },
                      // validator: (value) {
                      //   if (value == null || value == 'Select PurchaseOrder') {
                      //     return 'Please select a purchase order';
                      //   }
                      //   return null;
                      // },
                    ),
                  )),
              _utils.buildSizeBox(),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: productionController.cNoController,
                      focusNode: _cNoFocus,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context).requestFocus(_aWireFocus);
                      },
                      decoration: InputDecoration(
                        labelText: 'C No.',
                        fillColor: AppColors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter C No.';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: productionController.aWireController,
                      focusNode: _aWireFocus,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context).requestFocus(_otherSideLogoFocus);
                      },
                      decoration: InputDecoration(
                        labelText: 'A.Wire',
                        fillColor: AppColors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter A.Wire';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                ],
              ),
              _utils.buildSizeBox(),
              // Item Dropdown
              Obx(() => Container(
                    width: Get.width / 1.1,
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: DropdownSearch<String>(
                      items: productionController.itemList
                          .expand((item) => item.data!)
                          .map((itemList) => itemList.itemName ?? '')
                          .toList(),
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        constraints: BoxConstraints(
                          maxHeight: Get.height / 5,
                          minWidth: Get.width / 8,
                        ),
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        baseStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          filled: true,
                          labelText: "Select Item",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blueAccent),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.black26),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.purple),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                        ),
                      ),
                      selectedItem: productionController.selectedItem.value,
                      onChanged: (value) {
                        if (value != null && value.isNotEmpty) {
                          final selectItem = productionController.itemList
                              .expand((i) => i.data ?? [])
                              .firstWhere((i) => i.itemName == value);
                          productionController.selectedItem.value =
                              selectItem.itemName!;
                          productionController.ItemID.value =
                              selectItem.itemId.toString();
                        }
                      },
                      // validator: (value) {
                      //   if (value == null || value == 'Select Item') {
                      //     return 'Please select an item';
                      //   }
                      //   return null;
                      // },
                    ),
                  )),

              _utils.buildSizeBox(),
              // Mould Dropdown
              Obx(() => Container(
                    width: Get.width / 1.1,
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: DropdownSearch<String>(
                      items: productionController.mouldList
                          .expand((mould) => mould.data!)
                          .map((mouldList) => mouldList.mouldName ?? '')
                          .toList(),
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        constraints: BoxConstraints(
                          maxHeight: Get.height / 5,
                          minWidth: Get.width / 8,
                        ),
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        baseStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          filled: true,
                          labelText: "Select Mould",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blueAccent),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.black26),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.purple),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                        ),
                      ),
                      selectedItem: productionController.selectedMould.value,
                      onChanged: (value) {
                        if (value != null && value.isNotEmpty) {
                          final selectMould = productionController.mouldList
                              .expand((m) => m.data ?? [])
                              .firstWhere((m) => m.mouldName == value);
                          productionController.selectedMould.value =
                              selectMould.mouldName!;
                          productionController.MouldID.value =
                              selectMould.mouldId.toString();
                        }
                      },
                      // validator: (value) {
                      //   if (value == null || value == 'Select Mould') {
                      //     return 'Please select a mould';
                      //   }
                      //   return null;
                      // },
                    ),
                  )),
              _utils.buildSizeBox(),
              // Machine Dropdown
              Obx(() => Container(
                    width: Get.width / 1.1,
                    child: DropdownSearch<String>(
                      items: productionController.machineList
                          .expand((machine) => machine.data!)
                          .map((machineList) => machineList.machineName ?? '')
                          .toList(),
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        constraints: BoxConstraints(
                          maxHeight: Get.height / 5,
                          minWidth: Get.width / 8,
                        ),
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        baseStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          filled: true,
                          labelText: "Select Machine",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          // contentPadding: EdgeInsets.symmetric(
                          //     vertical: 10, horizontal: 10),
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blueAccent),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.black26),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.purple),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                        ),
                      ),
                      selectedItem: productionController.selectedMachine.value,
                      onChanged: (value) {
                        if (value != null && value.isNotEmpty) {
                          final selectMachine = productionController.machineList
                              .expand((m) => m.data ?? [])
                              .firstWhere((m) => m.machineName == value);
                          productionController.selectedMachine.value =
                              selectMachine.machineName!;
                          productionController.MachineID.value =
                              selectMachine.machineId.toString();
                        }
                      },
                      validator: (value) {
                        if (value == null || value == 'Select Machine') {
                          return 'Please select a machine';
                        }
                        return null;
                      },
                    ),
                  )),
              _utils.buildSizeBox(),
              // Color Dropdown
              Obx(() => Container(
                    width: Get.width / 1.1,
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: DropdownSearch<String>(
                      items: productionController.colorList
                          .expand((color) => color.data!)
                          .map((colorList) => colorList.colorName ?? '')
                          .toList(),
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        constraints: BoxConstraints(
                          maxHeight: Get.height / 5,
                          minWidth: Get.width / 8,
                        ),
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        baseStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          filled: true,
                          labelText: "Select Color",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blueAccent),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.black26),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.purple),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                        ),
                      ),
                      selectedItem: productionController.selectedColor.value,
                      onChanged: (value) {
                        if (value != null && value.isNotEmpty) {
                          final selectColor = productionController.colorList
                              .expand((c) => c.data ?? [])
                              .firstWhere((c) => c.colorName == value);
                          productionController.selectedColor.value =
                              selectColor.colorName!;
                          productionController.ColorID.value =
                              selectColor.colorId.toString();
                        }
                      },
                      // validator: (value) {
                      //   if (value == null || value == 'Select Color') {
                      //     return 'Please select a color';
                      //   }
                      //   return null;
                      // },
                    ),
                  )),
              _utils.buildSizeBox(),
              // Seal Size Dropdown
              Obx(() => Container(
                    width: Get.width / 1.1,
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: DropdownSearch<String>(
                      items: productionController.sealSizeList
                          .expand((sealSize) => sealSize.data!)
                          .map((sealSizeList) => sealSizeList.sealSize ?? '')
                          .toList(),
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        constraints: BoxConstraints(
                          maxHeight: Get.height / 5,
                          minWidth: Get.width / 8,
                        ),
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        baseStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          filled: true,
                          labelText: "Select Seal Size",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blueAccent),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.black26),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.purple),
                            borderRadius: BorderRadius.circular(Get.width / 28),
                          ),
                        ),
                      ),
                      selectedItem: productionController.selectedSealSize.value,
                      onChanged: (value) {
                        FocusScope.of(context).requestFocus(_otherSideLogoFocus);
                        if (value != null && value.isNotEmpty) {
                          final selectSealSize = productionController
                              .sealSizeList
                              .expand((s) => s.data ?? [])
                              .firstWhere((s) => s.sealSize == value);
                          productionController.selectedSealSize.value =
                              selectSealSize.sealSize!;
                          productionController.SealSizeID.value =
                              selectSealSize.sealSizeId.toString();
                        }
                      },
                      // validator: (value) {
                      //   if (value == null || value == 'Select Seal Size') {
                      //     return 'Please select a seal size';
                      //   }
                      //   return null;
                      // },
                    ),
                  )),
              _utils.buildSizeBox(),
              TextFormField(
                controller: productionController.otherSideLogoController,
                focusNode: _otherSideLogoFocus,
                onFieldSubmitted: (value) {
                  FocusScope.of(context).requestFocus(_codeFocus);
                },
                decoration: InputDecoration(
                  labelText: 'Other Side Logo',
                  fillColor: AppColors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                // validator: (value) {
                //   if (value == null || value.isEmpty) {
                //     return 'Please enter Other Side Logo';
                //   }
                //   return null;
                // },
              ),
              _utils.buildSizeBox(),
              // Sr.Start, Sr.End
              TextFormField(
                controller: productionController.codeController,
                focusNode: _codeFocus,
                onFieldSubmitted: (value) {
                  FocusScope.of(context).requestFocus(_srFromFocus);
                },
                decoration: InputDecoration(
                  fillColor: AppColors.white,
                  filled: true,
                  labelText: 'Code',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                // validator: (value) {
                //   if (value == null || value.isEmpty) {
                //     return 'Please enter Code';
                //   }
                //   return null;
                // },
              ),
              _utils.buildSizeBox(),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      focusNode: _srFromFocus,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context).requestFocus(_srToFocus);
                      },
                      controller: productionController.srStartController,
                      decoration: InputDecoration(
                        fillColor: AppColors.white,
                        filled: true,
                        labelText: 'Sr. From',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter Sr. From';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      focusNode: _srToFocus,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context).unfocus();
                      },
                      controller: productionController.srEndController,
                      decoration: InputDecoration(
                        fillColor: AppColors.white,
                        filled: true,
                        labelText: 'Sr. To',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter Sr. To';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                ],
              ),
              _utils.buildSizeBox(),
              // Seal Insert
              // TextFormField(
              //   controller: productionController.sealInsertController,
              //   decoration: InputDecoration(
              //     labelText: 'Seal Insert Name',
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(10),
              //     ),
              //   ),
              //   // validator: (value) {
              //   //   if (value == null || value.isEmpty) {
              //   //     return 'Please enter Seal Insert Name';
              //   //   }
              //   //   return null;
              //   // },
              // ),
              // _utils.buildSizeBox(),
              // Other Side Logo

              // Process List Button
              Center(
                child: Container(
                  width: Get.width,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _showProcessList = !_showProcessList;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Process List',
                          style: TextStyle(
                            fontSize: Get.width / 20,
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.add_circle_outline,
                          size: Get.width / 12,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                  ),
                ),
              ),
              if (_showProcessList) ...[
                _utils.buildSizeBox(),
                Obx(() => Container(
                  width: Get.width / 1.1,
                  margin: EdgeInsets.symmetric(vertical: 5),
                  child: DropdownSearch<String>(
                    items: productionController.processList
                        .expand((process) => process.data!)
                        .where((processList) => !productionController.productionChilds
                        .any((child) => child.ProcessID == processList.processId.toString()))
                        .map((processList) => processList.processName ?? '')
                        .toList(),
                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      constraints: BoxConstraints(
                        maxHeight: Get.height / 3.5,
                        minWidth: Get.width / 8,
                      ),
                    ),
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      baseStyle: TextStyle(
                        fontSize: 16,
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      dropdownSearchDecoration: InputDecoration(
                        filled: true,
                        labelText: "Select Process",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blueAccent),
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 1, color: Colors.black26),
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 1, color: Colors.purple),
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                      ),
                    ),
                    selectedItem: productionController.selectedProcess.value,
                    onChanged: (value) {
                      if (value != null && value.isNotEmpty) {
                        final selectProcessName = productionController.processList
                            .expand((i) => i.data!)
                            .firstWhere((i) => i.processName == value);
                        productionController.selectedProcess.value = selectProcessName.processName!;
                        productionController.ProcessID.value = selectProcessName.processId.toString();
                      }
                    },
                    validator: (value) {
                      if (value == null || value == 'Select Process') {
                        return 'Please select a process';
                      }
                      return null;
                    },
                  ),
                )),
                _utils.buildSizeBox(),
                Obx(() => Container(
                  width: Get.width / 1.1,
                  margin: EdgeInsets.symmetric(vertical: 5),
                  child: DropdownSearch<String>(
                    items: leaveController.employeeList
                        .expand((e) => e.data!)
                        .map((employee) => employee.personName ?? '')
                        .toList(),
                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      constraints: BoxConstraints(
                        maxHeight: Get.height / 3.5,
                        minWidth: Get.width / 8,
                      ),
                    ),
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      baseStyle: TextStyle(
                        fontSize: 16,
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      dropdownSearchDecoration: InputDecoration(
                        filled: true,
                        labelText: "Select Employee",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blueAccent),
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 1, color: Colors.black26),
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 1, color: Colors.purple),
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                      ),
                    ),
                    selectedItem: leaveController.selectedEmployeeName.value,
                    onChanged: (value) {
                      FocusScope.of(context).requestFocus(_qtyFocus);
                      if (value != null && value.isNotEmpty) {
                        final selectEmployeeName = leaveController.employeeList
                            .expand((i) => i.data!)
                            .firstWhere((i) => i.personName == value);
                        leaveController.selectedEmployeeName.value = selectEmployeeName.personName!;
                        leaveController.EmployeeID.value = selectEmployeeName.userID.toString();
                      }
                    },
                    validator: (value) {
                      if (value == null || value == 'Select Employee Name') {
                        return 'Please select an Employee Name';
                      }
                      return null;
                    },
                  ),
                )),
                _utils.buildSizeBox(),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: productionController.qtyController,
                        focusNode: _qtyFocus,
                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(_wastageFocus);
                        },
                        decoration: InputDecoration(
                          labelText: 'Qty',
                          fillColor: AppColors.white,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Qty';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: Get.width / 30),
                    Expanded(
                      child: TextFormField(
                        controller: productionController.wastageController,
                        focusNode: _wastageFocus,
                        onFieldSubmitted: (value) {
                          FocusScope.of(context).unfocus();
                        },
                        decoration: InputDecoration(
                          labelText: 'Wastage',
                          fillColor: AppColors.white,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        // validator: (value) {
                        //   if (value == null || value.isEmpty) {
                        //     return 'Please enter Wastage';
                        //   }
                        //   return null;
                        // },
                      ),
                    ),
                  ],
                ),
                _utils.buildSizeBox(),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      // Validate the process form fields
                      if (_formKey.currentState!.validate()) {
                        double wastage = productionController.wastageController.text.trim().isEmpty
                            ? 0.0
                            : double.tryParse(productionController.wastageController.text.trim()) ?? 0.0;

                        if (productionController.selectedProcess.value != 'Select Process' &&
                            productionController.qtyController.text.isNotEmpty &&
                            leaveController.selectedEmployeeName.value != 'Select Employee Name') {
                          // Store the current quantity before clearing
                          String lastQty = productionController.qtyController.text;

                          // Add the process to the productionChilds list
                          productionController.addProductionChild(
                            leaveController.EmployeeID.toString(),
                            productionController.ProcessID.value,
                            '0', // Assuming lums is not used; adjust as needed
                            productionController.qtyController.text,
                            wastage.toString(),
                            productionController.readyProcessController.text,
                            (productionController.productionChilds.length + 1).toString(),
                          );

                          Get.snackbar(
                            'Success',
                            'Process added to list!',
                            backgroundColor: Colors.green,
                            colorText: Colors.white,
                            snackPosition: SnackPosition.TOP,
                          );

                          // Clear fields after adding, but set qtyController to the last added quantity
                          productionController.selectedProcess.value = 'Select Process';
                          leaveController.selectedEmployeeName.value = 'Select Employee Name';
                          leaveController.EmployeeID.value = '';
                          productionController.ProcessID.value = '';
                          productionController.readyProcessController.clear();
                          productionController.wastageController.clear();
                          productionController.qtyController.text = lastQty; // Set default qty for next entry
                        } else {
                          Get.snackbar(
                            'Error',
                            'Please fill all process fields',
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                            snackPosition: SnackPosition.TOP,
                          );
                        }
                      } else {
                        Get.snackbar(
                          'Error',
                          'Please fill all required process fields',
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.TOP,
                        );
                      }
                    },
                    child: Text(
                      'Add Process',
                      style: TextStyle(
                        fontSize: Get.width / 22,
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                  ),
                ),
                _utils.buildSizeBox(),
                Obx(() => productionController.productionChilds.isNotEmpty
                    ? Container(
                  margin: EdgeInsets.symmetric(horizontal: Get.width * 0.03, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title with a modern style
                      Text(
                        'Added Processes',
                        style: TextStyle(
                          fontSize: Get.width * 0.05, // Responsive font size
                          fontWeight: FontWeight.w700,
                          color: AppColors.black,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: Get.height * 0.015), // Responsive spacing
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: productionController.productionChilds.length,
                        itemBuilder: (context, index) {
                          final child = productionController.productionChilds[index];
                          final processName = productionController.processList
                              .expand((p) => p.data!)
                              .firstWhere(
                                (p) => p.processId.toString() == child.ProcessID,
                            orElse: () => GetProcessListModel(data: []).data!.first,
                          )
                              .processName ?? 'Unknown Process';

                          return Padding(
                            padding: EdgeInsets.only(bottom: Get.height * 0.01),
                            child: Card(
                              elevation: 4, // Reduced elevation for a flatter, modern look
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              color: AppColors.white,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () {
                                  // Optional: Add tap action to view/edit process details
                                  Get.snackbar(
                                    'Info',
                                    'Tapped on Process: $processName',
                                    backgroundColor: AppColors.appColor,
                                    colorText: AppColors.white,
                                    snackPosition: SnackPosition.TOP,
                                  );
                                },
                                child: ListTile(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: Get.width * 0.04,
                                       vertical: Get.height * 0.01,
                                  ),
                                  title: Row(
                                    children: [
                                      // SrNo Badge
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: Get.width * 0.025,
                                          vertical: Get.height * 0.005,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.appColor.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          'SrNo: ${child.SrNo}',
                                             style: TextStyle(
                                            fontSize: Get.width * 0.035,
                                                fontWeight: FontWeight.w600,
                                            color: AppColors.appColor,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: Get.width * 0.02),
                                      // Process Name
                                      Expanded(
                                        child: Text(
                                          processName,
                                          style: TextStyle(
                                            fontSize: Get.width * 0.04,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.black,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  subtitle: Padding(
                                    padding: EdgeInsets.only(top: Get.height * 0.005),
                                    child: Text(
                                      'Qty: ${child.Qty}  |  Wastage: ${child.Totalwaste}',
                                      style: TextStyle(
                                        fontSize: Get.width * 0.035,
                                        color: AppColors.black.withOpacity(0.7),
                                      ),
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: Colors.redAccent,
                                      size: Get.width * 0.06,
                                    ),
                                    onPressed: () {
                                      // Show confirmation dialog before deletion
                                      Get.dialog(
                                        AlertDialog(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          title: Text(
                                            'Confirm Deletion',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.black,
                                            ),
                                          ),
                                          content: Text(
                                            'Are you sure you want to delete the process "$processName" (SrNo: ${child.SrNo})?',
                                            style: TextStyle(
                                              fontSize: Get.width * 0.04,
                                              color: AppColors.black.withOpacity(0.7),
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Get.back(),
                                              child: Text(
                                                'Cancel',
                                                style: TextStyle(
                                                  color: AppColors.appColor,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                productionController.removeProductionChild(child.SrNo.toString());
                                                Get.back();
                                                Get.snackbar(
                                                  'Success',
                                                  'Process ${child.SrNo} removed!',
                                                  backgroundColor: Colors.redAccent,
                                                  colorText: AppColors.white,
                                                  snackPosition: SnackPosition.TOP,
                                                  duration: Duration(seconds: 2),
                                                );
                                              },
                                              child: Text(
                                                'Delete',
                                                style: TextStyle(
                                                  color: Colors.redAccent,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                )
                    : Padding(
                  padding: EdgeInsets.symmetric(vertical: Get.height * 0.02),
                  child: Text(
                    'No processes added yet.',
                    style: TextStyle(
                      fontSize: Get.width * 0.04,
                      color: AppColors.black.withOpacity(0.5),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                )),
                // Obx(() => productionController.productionChilds.isNotEmpty
                //     ? Column(
                //   children: [
                //     Text(
                //       'Added Processes',
                //       style: TextStyle(
                //         fontSize: Get.width / 20,
                //         fontWeight: FontWeight.bold,
                //         color: AppColors.black,
                //       ),
                //     ),
                //     SizedBox(height: 10),
                //     ListView.builder(
                //       shrinkWrap: true,
                //       physics: NeverScrollableScrollPhysics(),
                //       itemCount: productionController.productionChilds.length,
                //       itemBuilder: (context, index) {
                //         final child = productionController.productionChilds[index];
                //         final processName = productionController.processList
                //             .expand((p) => p.data!)
                //             .firstWhere(
                //               (p) => p.processId.toString() == child.ProcessID,
                //           orElse: () => GetProcessListModel(data: []).data!.first,
                //         )
                //             .processName;
                //         return Card(
                //           elevation: 11,
                //           margin: EdgeInsets.symmetric(vertical: 5),
                //           child: ListTile(
                //             title: Text('Process: $processName (SrNo: ${child.SrNo})'),
                //             subtitle: Text('Qty: ${child.Qty}, Wastage: ${child.Totalwaste}'),
                //             trailing: IconButton(
                //               icon: Icon(Icons.delete, color: Colors.red),
                //               onPressed: () {
                //                 productionController.removeProductionChild(child.SrNo.toString());
                //                 Get.snackbar(
                //                   'Success',
                //                   'Process ${child.SrNo} removed!',
                //                   backgroundColor: Colors.red,
                //                   colorText: Colors.white,
                //                   snackPosition: SnackPosition.TOP,
                //                 );
                //               },
                //             ),
                //           ),
                //         );
                //       },
                //     ),
                //   ],
                // )
                //     : SizedBox.shrink()),

              ],
              // if (_showProcessList) ...[
              //   _utils.buildSizeBox(),
              //   Obx(() => Container(
              //         width: Get.width / 1.1,
              //         margin: EdgeInsets.symmetric(vertical: 5),
              //         child: DropdownSearch<String>(
              //           items: productionController.processList
              //               .expand((process) => process.data!)
              //               .map((processList) => processList.processName ?? '')
              //               .toList(),
              //           popupProps: PopupProps.menu(
              //             showSearchBox: true,
              //             constraints: BoxConstraints(
              //               maxHeight: Get.height / 3.5,
              //               minWidth: Get.width / 8,
              //             ),
              //           ),
              //           dropdownDecoratorProps: DropDownDecoratorProps(
              //             baseStyle: TextStyle(
              //               fontSize: 16,
              //               color: AppColors.black,
              //               fontWeight: FontWeight.bold,
              //             ),
              //             dropdownSearchDecoration: InputDecoration(
              //               filled: true,
              //               labelText: "Select Process",
              //               hintStyle: TextStyle(
              //                 fontWeight: FontWeight.bold,
              //                 color: AppColors.black,
              //               ),
              //               fillColor: AppColors.white,
              //               border: OutlineInputBorder(
              //                 borderRadius: BorderRadius.circular(10),
              //               ),
              //               enabledBorder: OutlineInputBorder(
              //                 borderSide: BorderSide(color: Colors.grey),
              //               ),
              //               focusedBorder: OutlineInputBorder(
              //                 borderSide: BorderSide(color: Colors.blueAccent),
              //               ),
              //             ),
              //           ),
              //           selectedItem:
              //               productionController.selectedProcess.value,
              //           onChanged: (value) {
              //             if (value != null && value.isNotEmpty) {
              //               final selectProcessName = productionController
              //                   .processList
              //                   .expand((i) => i.data!)
              //                   .firstWhere((i) => i.processName == value);
              //               productionController.selectedProcess.value =
              //                   selectProcessName.processName!;
              //               productionController.ProcessID.value =
              //                   selectProcessName.processId.toString();
              //             }
              //           },
              //           validator: (value) {
              //             if (value == null || value == 'Select Process') {
              //               return 'Please select a process';
              //             }
              //             return null;
              //           },
              //         ),
              //       )),
              //   _utils.buildSizeBox(),
              //   Obx(() => Container(
              //         width: Get.width / 1.1,
              //         margin: EdgeInsets.symmetric(vertical: 5),
              //         child: DropdownSearch<String>(
              //           items: leaveController.employeeList
              //               .expand((e) => e.data!)
              //               .map((employee) => employee.personName ?? '')
              //               .toList(),
              //           popupProps: PopupProps.menu(
              //             showSearchBox: true,
              //             constraints: BoxConstraints(
              //               maxHeight: Get.height / 3.5,
              //               minWidth: Get.width / 8,
              //             ),
              //           ),
              //           dropdownDecoratorProps: DropDownDecoratorProps(
              //             baseStyle: TextStyle(
              //               fontSize: 16,
              //               color: AppColors.black,
              //               fontWeight: FontWeight.bold,
              //             ),
              //             dropdownSearchDecoration: InputDecoration(
              //               filled: true,
              //               labelText: "Select Employee",
              //               hintStyle: TextStyle(
              //                 fontWeight: FontWeight.bold,
              //                 color: AppColors.black,
              //               ),
              //               fillColor: AppColors.white,
              //               border: OutlineInputBorder(
              //                 borderRadius: BorderRadius.circular(10),
              //               ),
              //               enabledBorder: OutlineInputBorder(
              //                 borderSide: BorderSide(color: Colors.grey),
              //               ),
              //               focusedBorder: OutlineInputBorder(
              //                 borderSide: BorderSide(color: Colors.blueAccent),
              //               ),
              //             ),
              //           ),
              //           selectedItem:
              //               leaveController.selectedEmployeeName.value,
              //           onChanged: (value) {
              //             if (value != null && value.isNotEmpty) {
              //               final selectEmployeeName = leaveController
              //                   .employeeList
              //                   .expand((i) => i.data!)
              //                   .firstWhere((i) => i.personName == value);
              //               leaveController.selectedEmployeeName.value =
              //                   selectEmployeeName.personName!;
              //               leaveController.EmployeeID.value =
              //                   selectEmployeeName.userID.toString();
              //             }
              //           },
              //           validator: (value) {
              //             if (value == null ||
              //                 value == 'Select Employee Name') {
              //               return 'Please select a Employee Name';
              //             }
              //             return null;
              //           },
              //         ),
              //       )),
              //   _utils.buildSizeBox(),
              //   Row(
              //     children: [
              //       Expanded(
              //         child: TextFormField(
              //           controller: productionController.qtyController,
              //           decoration: InputDecoration(
              //             labelText: 'Qty',
              //             border: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(10),
              //             ),
              //           ),
              //           validator: (value) {
              //             if (value == null || value.isEmpty) {
              //               return 'Please enter Qty';
              //             }
              //             return null;
              //           },
              //         ),
              //       ),
              //       SizedBox(width: Get.width / 30),
              //       Expanded(
              //         child: TextFormField(
              //           controller: productionController.wastageController,
              //           decoration: InputDecoration(
              //             labelText: 'Wastage',
              //             border: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(10),
              //             ),
              //           ),
              //           // validator: (value) {
              //           //   if (value == null || value.isEmpty) {
              //           //     return 'Please enter Wastage';
              //           //   }
              //           //   return null;
              //           // },
              //         ),
              //       ),
              //     ],
              //   ),
              //   _utils.buildSizeBox(),
              //   Center(
              //     child: ElevatedButton(
              //       onPressed: () {
              //         double wastage = productionController
              //                 .wastageController.text
              //                 .trim()
              //                 .isEmpty
              //             ? 0.0
              //             : double.tryParse(productionController
              //                     .wastageController.text
              //                     .trim()) ??
              //                 0.0; // Then pass `wastage` to API
              //
              //         if (productionController.selectedProcess.value !=
              //                 'Select Process' &&
              //             productionController.qtyController.text.isNotEmpty &&
              //             leaveController.selectedEmployeeName.value !=
              //                 'Select Employee Name') {
              //           productionController.addProductionChild(
              //             leaveController.EmployeeID
              //                 .toString(), // Assuming userID is '1' for now; replace with actual user ID
              //             productionController.ProcessID.value,
              //             '0', // Assuming lums is not used; adjust as needed
              //             productionController.qtyController.text,
              //             wastage.toString(),
              //             productionController.readyProcessController.text,
              //             (productionController.productionChilds.length + 1)
              //                 .toString(),
              //           );
              //           Get.snackbar(
              //             'Success',
              //             'Process added to list!',
              //             backgroundColor: Colors.green,
              //             colorText: Colors.white,
              //             snackPosition: SnackPosition.TOP,
              //           );
              //           // Clear fields after adding
              //           productionController.selectedProcess.value =
              //               'Select Process';
              //           leaveController.selectedEmployeeName.value =
              //               "Select Employee Name";
              //           leaveController.EmployeeID.value = '';
              //           productionController.ProcessID.value = '';
              //           productionController.qtyController.clear();
              //           productionController.readyProcessController.clear();
              //           productionController.wastageController.clear();
              //         } else {
              //           if (productionController.ProcessID.value.isEmpty) {
              //             Get.snackbar(
              //               'Error',
              //               'Please fill all process fields',
              //               backgroundColor: Colors.red,
              //               colorText: Colors.white,
              //               snackPosition: SnackPosition.TOP,
              //             );
              //           }
              //         }
              //       },
              //       child: Text(
              //         'Add Process',
              //         style: TextStyle(
              //           fontSize: Get.width / 22,
              //           color: AppColors.white,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //       style: ElevatedButton.styleFrom(
              //         backgroundColor: AppColors.appColor,
              //         shape: RoundedRectangleBorder(
              //           borderRadius: BorderRadius.circular(10),
              //         ),
              //         padding:
              //             EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //       ),
              //     ),
              //   ),
              //   _utils.buildSizeBox(),
              //   // Display added processes
              //   Obx(() => productionController.productionChilds.isNotEmpty
              //       ? Column(
              //           children: [
              //             Text(
              //               'Added Processes',
              //               style: TextStyle(
              //                 fontSize: Get.width / 20,
              //                 fontWeight: FontWeight.bold,
              //                 color: AppColors.black,
              //               ),
              //             ),
              //             SizedBox(height: 10),
              //             ListView.builder(
              //               shrinkWrap: true,
              //               physics: NeverScrollableScrollPhysics(),
              //               itemCount:
              //                   productionController.productionChilds.length,
              //               itemBuilder: (context, index) {
              //                 final child =
              //                     productionController.productionChilds[index];
              //                 final processName =
              //                     productionController.processList
              //                         .expand((p) => p.data!)
              //                         .firstWhere(
              //                           (p) =>
              //                               p.processId.toString() ==
              //                               child.ProcessID,
              //                           orElse: () =>
              //                               GetProcessListModel(data: [])
              //                                   .data!
              //                                   .first,
              //                         )
              //                         .processName;
              //                 return Card(
              //                   margin: EdgeInsets.symmetric(vertical: 5),
              //                   child: ListTile(
              //                     title: Text('Process: $processName'),
              //                     subtitle: Text(
              //                         'Qty: ${child.Qty}, Wastage: ${child.Totalwaste}'),
              //                     trailing: IconButton(
              //                       icon: Icon(Icons.delete, color: Colors.red),
              //                       onPressed: () {
              //                         productionController
              //                             .removeProductionChild(
              //                                 child.SrNo.toString());
              //                         Get.snackbar(
              //                           'Success',
              //                           'Process removed!',
              //                           backgroundColor: Colors.red,
              //                           colorText: Colors.white,
              //                           snackPosition: SnackPosition.TOP,
              //                         );
              //                       },
              //                     ),
              //                   ),
              //                 );
              //               },
              //             ),
              //           ],
              //         )
              //       : SizedBox.shrink()),
              // ],
              SizedBox(height: Get.width / 12),
              //  Submit Button
              Center(
                child: Container(
                  width: Get.width / 2,
                  height: Get.width / 7,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate() ||
                          productionController.productionChilds.isEmpty) {
                        // saveProduction();
                        Get.snackbar(
                          'Alert',
                          'Please Fill Process List Required Fields',
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.TOP,
                        );
                      } else {
                        saveProduction();
                      }
                    },
                    child: Text(
                      'Submit',
                      style: TextStyle(
                        fontSize: Get.width / 16,
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                  ),
                ),
              ),
              // Center(
              //   child: Container(
              //     width: Get.width / 2,
              //     height: Get.width / 7,
              //     child: ElevatedButton(
              //       onPressed: () {
              //         // Validate the form and check process list requirements
              //         if (_formKey.currentState!.validate()) {
              //           if (_showProcessList && productionController.productionChilds.isEmpty) {
              //             Get.snackbar(
              //               'Error',
              //               'Please add at least one process to the process list',
              //               backgroundColor: Colors.red,
              //               colorText: Colors.white,
              //               snackPosition: SnackPosition.TOP,
              //             );
              //           } else {
              //             saveProduction();
              //           }
              //         } else {
              //           Get.snackbar(
              //             'Error',
              //             'Please fill all required fields',
              //             backgroundColor: Colors.red,
              //             colorText: Colors.white,
              //             snackPosition: SnackPosition.TOP,
              //           );
              //         }
              //       },
              //       child: Text(
              //         'Submit',
              //         style: TextStyle(
              //           fontSize: Get.width / 16,
              //           color: AppColors.white,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //       style: ElevatedButton.styleFrom(
              //         backgroundColor: AppColors.appColor,
              //         shape: RoundedRectangleBorder(
              //           borderRadius: BorderRadius.circular(10),
              //         ),
              //         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //       ),
              //     ),
              //   ),
              // ),
              SizedBox(height: Get.height / 8),
            ],
          ),
        ),
      ),
    );
  }

  void saveProduction() {
    // Validate that at least one process is added if process list is shown
    // if ( productionController.CustomerID.isEmpty) {
    //   Get.snackbar(
    //     'Error',
    //     'Please Select Customer',
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //     snackPosition: SnackPosition.TOP,
    //   );
    //   return;
    // }
    // if ( productionController.MachineID.isEmpty) {
    //   Get.snackbar(
    //     'Error',
    //     'Please Select Machine',
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //     snackPosition: SnackPosition.TOP,
    //   );
    //   return;
    // }

    // Prepare production data
    String productionID =
        '0'; // Assuming new production entry, adjust as needed
    String productionNo = ''; // Generate unique production number
    String productionDate =
        productionController.selectedDate.toIso8601String().split('T')[0];
    String customerID = productionController.CustomerID.value;
    String purchaseOrderID = productionController.PurchaseOrderID.value;
    String itemID = productionController.ItemID.value;
    String machineID = productionController.MachineID.value;
    String mouldID = productionController.MouldID.value;
    String colorID = productionController.ColorID.value;
    String cNo = productionController.cNoController.text;
    String fromSrNo = productionController.srStartController.text;
    String toSrNo = productionController.srEndController.text;
    String srCode = productionController.codeController.text;
    String aWire = productionController.aWireController.text;
    String sealSizeID = productionController.SealSizeID.value;
    String sealInsertName = productionController.sealInsertController.text;
    String otherSideLogo = productionController.otherSideLogoController.text;
    String financialYear = getFinancialYear();
    String createdBy = GetStorage()
        .read("name"); // Assuming user ID, replace with actual user ID
    String createdDate =
        DateFormat('yyyy/MM/dd').format(DateTime.now()); // CreatedDate;
    List<Map<String, dynamic>> productionChilds =
        productionController.ProductionChildSavedList;

    // Call the addProductionCall method
    productionController.addProductionCall(
      productionID,
      productionNo,
      productionDate,
      customerID,
      purchaseOrderID,
      itemID,
      machineID,
      mouldID,
      colorID,
      cNo,
      fromSrNo,
      toSrNo,
      srCode,
      aWire,
      sealSizeID,
      sealInsertName,
      otherSideLogo,
      financialYear,
      createdBy,
      createdDate,
      productionChilds,
    );
  }
  String getFinancialYear() {
    DateTime now = DateTime.now();

    int startYear;
    int endYear;

    // Financial year starts from April
    if (now.month >= 4) {
      startYear = now.year;
      endYear = now.year + 1;
    } else {
      // Jan, Feb, March
      startYear = now.year - 1;
      endYear = now.year;
    }

    return "${startYear.toString().substring(2)}${endYear.toString().substring(2)}";
  }
  // String getFinancialYear() {
  //   DateTime now = DateTime.now();
  //   int currentYear = now.year;
  //   int nextYear = currentYear + 1;
  //   String shortFinancialYear =
  //       "${currentYear.toString().substring(2)}${nextYear.toString().substring(2)}";
  //   return shortFinancialYear;
  // }
}
