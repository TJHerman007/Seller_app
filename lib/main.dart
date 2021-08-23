import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'screens/login/login.dart';
import 'screens/home/home.dart';
import 'package:splashscreen/splashscreen.dart';
import 'utils/variables.dart';
import 'utils/shared_preferences.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import './landing_screen.dart';
import 'screens/apply/holdingScreen.dart';
import 'screens/main_screen.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  runApp(new MaterialApp(
    home: new MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => new _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool userLoggedIn = false;
  bool isVerified = true;

  checkVerificationStatus() async {
    var checkId = await MySharedPreferences.instance.containsKey('id');
    if (checkId != false) {
      var userId = await MySharedPreferences.instance.getStringValue('id');
      final response = await http.get(Uri.parse(baseURL + '/business/$userId'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          });
      if (response.statusCode == 200) {
        final temp = jsonDecode(response.body);
        print(temp);
        setState(() {
          isVerified = temp['data']['is_verified'];
        });
        return;
      } else {
        throw Exception('There was an error processing');
      }
    }
  }

  _MyAppState() {
    MySharedPreferences.instance
        .getBooleanValue("loggedIn")
        .then((value) => setState(() {
              print(value);
              userLoggedIn = value;
            }));
    checkVerificationStatus();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: new ThemeData(fontFamily: 'Raleway'),
      home: ScreenUtilInit(
          designSize: Size(414, 896),
          builder: () => new SplashScreen(
              seconds: 2,
              navigateAfterSeconds: (userLoggedIn
                  // ? HomeScreen()
                  ? MainScreen()
                  : isVerified
                      ? LandingScreen()
                      : HoldingScreen()),
              image: new Image.asset('assets/images/komavo_secondary.png'),
              backgroundColor: primaryColor,
              styleTextUnderTheLoader: new TextStyle(),
              photoSize: 150.0,
              loaderColor: Colors.white)),
    );
  }
}
