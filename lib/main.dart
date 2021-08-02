import 'package:flutter/material.dart';
import 'screens/login/login.dart';
import 'screens/home/home.dart';
import 'package:splashscreen/splashscreen.dart';
import './variables.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(new MaterialApp(
      home: new MyApp(),
    ));

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => new _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var userLoggedIn = false;

  Future init() async {
    if (await checkAccessToken())
      userLoggedIn = true;
    else
      userLoggedIn = false;
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: Size(414, 896),
        builder: () => new SplashScreen(
            seconds: 2,
            navigateAfterSeconds: (userLoggedIn ? HomeScreen() : LoginScreen()),
            image: new Image.asset('assets/images/komavo_secondary.png'),
            backgroundColor: primaryColor,
            styleTextUnderTheLoader: new TextStyle(),
            photoSize: 150.0,
            loaderColor: Colors.white));
  }
}
