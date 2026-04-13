import 'package:get/get.dart';
import 'package:shreejiindustries/api/api_call.dart';
import 'package:shreejiindustries/model/attendaceDetails_Model.dart';

class EmployeeController extends GetxController{


  DateTime selectedDate = DateTime.now(); // Initialize with current date
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var currentMonthYear = '';

  RxList<AttendanceDetailsModel>attendanceDetails = <AttendanceDetailsModel>[].obs;
  late Future<AttendanceDetailsModel>attendanceDetailsObs;

  getAttendanceDetails() async {
    isLoading(true);
    attendanceDetails.clear();
    attendanceDetailsObs = APICall().getAttendanceDetailsResponse();
    attendanceDetailsObs.then((value) {
     if(value.status.toString() == "200"){
       attendanceDetails.addAll(value.data!.map((e) => AttendanceDetailsModel(data: [e]),));
     }
      isLoading(false);
      update();
    });
  }

}