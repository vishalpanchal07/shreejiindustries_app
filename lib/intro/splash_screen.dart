import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';

import '../authitication/login_screen.dart';
import '../dashboard/dashbaord_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    // final firebaseMessaging = FCM();
    // firebaseMessaging.setNotifications();
    // firebaseMessaging.initNotifications();

    requestLocationPermission();
  }

  Future<void> requestLocationPermission() async {
    var status = await Permission.location.request();
    print('Location Permission Status: $status');

    if (status.isGranted) {
      print('Permission granted, fetching location...');
      fetchLocation();
      checkPermission();
    } else if (status.isPermanentlyDenied) {
      print('Permission permanently denied, showing dialog...');
      showLocationPermissionDeniedDialog();
    } else {
      print('Permission denied, requesting again...');
      requestLocationPermission();
    }
  }

  checkPermission() async {
    var status = await Permission.storage.status;
    final deviceInfo = await DeviceInfoPlugin().androidInfo;
    if (deviceInfo.version.sdkInt! > 32) {
      if (await Permission.photos.status.isDenied &&
          await Permission.videos.status.isDenied &&
          // await Permission.notification.status.isDenied &&
          await Permission.camera.status.isDenied &&
          await Permission.storage.status.isDenied &&
          await Permission.manageExternalStorage.status.isDenied) {
        Map<Permission, PermissionStatus> statuses = await [
          Permission.photos,
          Permission.videos,
          // Permission.notification,
          Permission.camera,
          Permission.storage,
          Permission.manageExternalStorage
        ].request();
      }

      // else if (await Permission.notification.status.isDenied) {
      //   Permission.notification.request();
      // }
      else if (await Permission.photos.status.isDenied) {
        Permission.photos.request();
      } else if (await Permission.videos.status.isDenied) {
        Permission.videos.request();
      } else if (await Permission.camera.status.isDenied) {
        Permission.camera.request();
      } else if (await Permission.storage.status.isDenied) {
        Permission.storage.request();
      } else if (await Permission.manageExternalStorage.status.isDenied) {
        Permission.manageExternalStorage.request();
      }
    } else {
      if (status.isDenied) {
        Map<Permission, PermissionStatus> statuses = await [
          Permission.manageExternalStorage,
          Permission.storage,
        ].request();
      }
    }

    if (deviceInfo.version.sdkInt! > 32) {
      if (
          // await Permission.notification.isPermanentlyDenied ||
          await Permission.photos.isPermanentlyDenied ||
              await Permission.videos.isPermanentlyDenied ||
              await Permission.camera.isPermanentlyDenied ||
              await Permission.storage.status.isPermanentlyDenied ||
              await Permission
                  .manageExternalStorage.status.isPermanentlyDenied) {
        openAppSettings();
      }
    } else if (await Permission.storage.isPermanentlyDenied ||
        await Permission.manageExternalStorage.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  void showLocationPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Location Permission Required'),
        content: Text('Please enable location permission in app settings.'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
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
        moveToNext();
      } else {
        print('Location data is null.');
      }
    } catch (e) {
      // Handle any errors that occur during location retrieval.
      print('Error fetching location: $e');
    }
  }

  Future<void> moveToNext() async {
    setState(() {
      _isLoading = true; // Start loading
    });

    await Future.delayed(const Duration(seconds: 3), () {
      print('GEtStore${GetStorage().read('UserID')}');
      print("GetStorage().read('UserID') +${GetStorage().read('UserID')}");

      if (GetStorage().read('UserID') != null) {
        Get.offAll(() => DashBoardScreen());
      } else {
        Get.offAll(() => LoginScreen());
      }

      setState(() {
        _isLoading = false; // Stop loading
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Scaffold(
        // backgroundColor: Colors.white,
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: MediaQuery.sizeOf(context).width / 5,
                height: MediaQuery.sizeOf(context).width / 5,
                margin: EdgeInsets.only(
                  top: MediaQuery.sizeOf(context).width / 20,
                  bottom: MediaQuery.sizeOf(context).width / 20,
                ),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/images/si_logo.png',
                  height: Get.width / 7,
                ),
              ),
              if (_isLoading)
                CircularProgressIndicator(
                  color: Colors.black87,
                ), // Display CircularProgressIndicator on top
            ],
          ),
        ),
      ),
    );
  }
}
