import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TimerController extends GetxController with WidgetsBindingObserver {
  Rx<SharedPreferences?> prefs = Rx<SharedPreferences?>(null);
  static const String startTimeKey = 'start_time';

  Rx<CountdownTimer?> countdownTimer = Rx<CountdownTimer?>(null);
  RxInt elapsedSeconds = 0.obs;
  RxBool isTimerRunning = false.obs;

  @override
  void onInit() {
    super.onInit();
    initSharedPreferences();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  Future<void> initSharedPreferences() async {
    final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    prefs.value = sharedPreferences;
    int? storedStartTime = prefs.value!.getInt(startTimeKey);
    if (storedStartTime != null) {
      int currentTime = DateTime.now().millisecondsSinceEpoch;
      int elapsedTimeInMillis = currentTime - storedStartTime;
      int elapsedTimeInSeconds = (elapsedTimeInMillis / 1000).floor();
      elapsedSeconds.value = elapsedTimeInSeconds;
      initTimerOperation();
    }
  }

  void initTimerOperation() {
    countdownTimer.value = CountdownTimer(
      seconds: elapsedSeconds.value,
      onTick: (seconds) {
        elapsedSeconds.value = seconds;
      },
      onFinished: () {
        stopTimer();
        // Handle countdown finished
      },
    );
    isTimerRunning.value = true;
    countdownTimer!.value!.start();
  }

  void startTimer() {
    elapsedSeconds.value = 0; // Ensure the timer starts from zero
    initTimerOperation();
  }

  void stopTimer() {
    isTimerRunning.value = false;
    countdownTimer.value?.stop();
    prefs.value?.remove(startTimeKey);
  }

  void resetTimer() {
    elapsedSeconds.value = 0;
    stopTimer();

  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    handleLifecycle(state);
  }

  void handleLifecycle(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      if (isTimerRunning.value) {
        prefs.value?.setInt(startTimeKey, DateTime.now().millisecondsSinceEpoch - (elapsedSeconds.value * 1000));
        countdownTimer.value?.pause();
      }
    } else if (state == AppLifecycleState.resumed) {
      if (isTimerRunning.value) {
        int? storedStartTime = prefs.value?.getInt(startTimeKey);
        if (storedStartTime != null) {
          int currentTime = DateTime.now().millisecondsSinceEpoch;
          int elapsedTimeInMillis = currentTime - storedStartTime;
          int elapsedTimeInSeconds = (elapsedTimeInMillis / 1000).floor();
          elapsedSeconds.value = elapsedTimeInSeconds;
          countdownTimer.value?.resume(elapsedSeconds.value);
        }
      }
    }
  }

  String formatElapsedSeconds() {
    int seconds = elapsedSeconds.value;
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}

class CountdownTimer {
  final void Function(int) onTick;
  final void Function() onFinished;
  late Timer _timer;
  int _elapsedSeconds;

  CountdownTimer({
    required int seconds,
    required this.onTick,
    required this.onFinished,
  }) : _elapsedSeconds = seconds;

  void start() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _elapsedSeconds++;
      onTick(_elapsedSeconds);
    });
  }

  void stop() {
    _timer.cancel();
  }

  void pause() {
    stop();
  }

  void resume(int elapsedSeconds) {
    _elapsedSeconds = elapsedSeconds;
    start();
  }
}