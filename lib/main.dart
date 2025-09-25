import 'package:bot_toast/bot_toast.dart';
import 'package:devperstudio_user_app/screen/WASplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:shared_value/shared_value.dart';

void main() {
  runApp(
    SharedValue.wrapApp(
      MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      navigatorKey: navigatorKey,
      builder: BotToastInit(),
      navigatorObservers: [
        GetObserver(),
        BotToastNavigatorObserver(),
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF8CB462)),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      color: Color(0xFF8CB462),
      home: WASplashScreen(),
    );
  }
}
