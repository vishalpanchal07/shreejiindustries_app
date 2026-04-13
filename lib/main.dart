import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shreejiindustries/intro/splash_screen.dart';
import 'package:workmanager/workmanager.dart';
import 'api/api_call.dart';
import 'common/app_colors.dart';
import 'controller/timer_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  print("UserID from GetStorage in DashBoardScreen: ${GetStorage().read('UserID')}");
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  _startBackgroundTask();

  Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  runApp(const MyApp());
}


Future<void> fetchLocation() async {
  try {
    print('Fetching location...');
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    if (position != null) {
      // Save latitude and longitude in storage.

      print("lat +${position.latitude}");
      print("long +${position.longitude}");
      GetStorage().write("lat", position.latitude);
      GetStorage().write("long", position.longitude);

      // Move to the next screen immediately after fetching the location.
      print('Location fetched. Moving to the next screen...');
    } else {
      print('Location data is null.');
    }
  } catch (e) {
    // Handle any errors that occur during location retrieval.
    print('Error fetching location: $e');
  }
}
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // Initialize GetStorage for background task
    await GetStorage.init();

    // Ensure proper initialization for the API call
    fetchLocation();
    final locationApi = APICall();

    // Make the current location API call

    try {
      final response = await locationApi.currentLocationResponse();
      if (response.status.toString() == "200") {
        print("Background Task: Current location fetched successfully.");
      } else {
        print(
            "Background Task: Failed to fetch current location. Error: ${response.message}");
      }
    } catch (e) {
      print("Background Task: Error occurred - $e");
    }

    return Future.value(true);
  });
}

void _startBackgroundTask() {
  Workmanager().registerPeriodicTask(
    "currentLocationTask",
    "fetchCurrentLocation",
    frequency: const Duration(minutes: 15),
    constraints: Constraints(
      networkType: NetworkType.connected, // Ensure network is available
    ),
  );
  print("Background Task Registered for Current Location");
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final TimerController timerController = Get.put(TimerController());
    return GetMaterialApp(
      title: 'Shreeji Industries',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.appColor,
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor:
          WidgetStateProperty.all(Colors.black12), // Set thumb color
          trackColor:
          WidgetStateProperty.all(Colors.grey[300]), // Set track color

          // trackBorderColor: MaterialStateProperty.all(Colors.black), // Set track border color
        ),
        datePickerTheme: DatePickerThemeData(
            headerBackgroundColor: AppColors.appColor,
            headerForegroundColor: AppColors.white,
            backgroundColor: AppColors.white),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}
