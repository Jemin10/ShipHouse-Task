import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shiphouse_demo/my_app.dart';
import 'package:shiphouse_demo/preference/app_preferences.dart';

void main() {
  runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

      await ScreenUtil.ensureScreenSize();
      await AppPreference.initMySharedPreferences();

      runApp(const MyApp());
    },
    (error, stack) {
      if (kDebugMode) {
        log("error==========>>>>>>>>>\n$error");
        log("stack==========>>>>>>>>>\n$stack");
      }
    },
  );
}
