import 'package:flutter/material.dart';
import 'screens/login/login.dart';
import 'package:splashscreen/splashscreen.dart';
import './variables.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() => runApp(new MaterialApp(
      home: new MyApp(),
    ));

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => new _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: Size(414, 896),
        builder: () => new SplashScreen(
            seconds: 5,
            navigateAfterSeconds: new LoginScreen(),
            image: new Image.asset('assets/images/komavo_secondary.png'),
            backgroundColor: primaryColor,
            styleTextUnderTheLoader: new TextStyle(),
            photoSize: 150.0,
            loaderColor: Colors.white));
  }
}
