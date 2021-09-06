<<<<<<< HEAD
//@dart =2.9

=======
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:komavo_seller/pages/menu/menu_page.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'screens/login/login.dart';
import 'pages/home/home.dart';
import 'package:splashscreen/splashscreen.dart';
import 'utils/variables.dart';
import 'utils/shared_preferences.dart';
import 'utils/providers.dart';
import './landing_screen.dart';
import 'screens/apply/holdingScreen.dart';
import 'screens/main_screen.dart';

<<<<<<< HEAD
Future<void> _messageHandler(RemoteMessage message) async {
  print('background message ${message.notification.body}');
=======

Future<void> _messageHandler(RemoteMessage message) async {
  print('background message ${message.notification!.body}');
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_messageHandler);
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('Got a message whilst in the foreground!');
    print('Message data: ${message.data}');

    if (message.notification != null) {
      print('Message also contained a notification: ${message.notification}');
    }
  });
  runApp(MyApp());
<<<<<<< HEAD
  // MultiProvider(
  //   providers: [
  //     ChangeNotifierProvider<OrderProvider>(create: (_) => OrderProvider()),
  //     ChangeNotifierProvider<MenuProvider>(create: (_) => MenuProvider()),
  //   ],
  //   child: new MaterialApp(
  //     home: new MyApp(),
  //   )));
=======
    // MultiProvider(
    //   providers: [
    //     ChangeNotifierProvider<OrderProvider>(create: (_) => OrderProvider()),
    //     ChangeNotifierProvider<MenuProvider>(create: (_) => MenuProvider()),
    //   ],
    //   child: new MaterialApp(
    //     home: new MyApp(),
    //   )));
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => new _MyAppState();
}

class _MyAppState extends State<MyApp> {
<<<<<<< HEAD
  FirebaseMessaging messaging;
  bool userLoggedIn = false;
  bool isVerified = true;
  String token = '';
=======
  late FirebaseMessaging messaging;
  bool userLoggedIn = false;
  bool isVerified = true;
  String? token = '';
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84

  checkVerificationStatus() async {
    var checkId = await MySharedPreferences.instance.containsKey('id');
    if (checkId != false) {
      var userId = await MySharedPreferences.instance.getStringValue('id');
      final response = await http.get(
          Uri.parse(baseURL + '/business/detail/$userId'),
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

  updateDeviceToken() async {
    var checkId = await MySharedPreferences.instance.containsKey('id');
    if (checkId != false) {
      var checkDeviceToken =
          await MySharedPreferences.instance.containsKey('device_token');
      var old_token = null;
      if (checkDeviceToken != false) {
        old_token =
            await MySharedPreferences.instance.getStringValue('device_token');
      }
      var userId = await MySharedPreferences.instance.getStringValue('id');
      var response = await http.post(Uri.parse(baseURL + '/auth/device-token'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(<String, dynamic>{
            'token': token,
            'user_type': 'business',
            'user_id': userId,
            'old_token': old_token
          }));
      if (response.statusCode == 200) {
        final temp = jsonDecode(response.body);
        print(temp);
        await MySharedPreferences.instance
<<<<<<< HEAD
            .setStringValue('device_token', token);
=======
            .setStringValue('device_token', token!);
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
        return true;
      } else {
        throw Exception('There was an error processing');
      }
    } else
      return false;
  }

  void initState() {
    super.initState();
    messaging = FirebaseMessaging.instance;
    messaging.getToken().then((value) {
      print(value);
      setState(() {
        token = value;
      });
    });
    checkVerificationStatus();
    updateDeviceToken();
  }

  _MyAppState() {
    MySharedPreferences.instance
        .getBooleanValue("loggedIn")
        .then((value) => setState(() {
              print(value);
              userLoggedIn = value;
            }));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
<<<<<<< HEAD
      debugShowCheckedModeBanner: false,
      theme: new ThemeData(fontFamily: 'Raleway'),
      home: ScreenUtilInit(
          designSize: Size(414, 896),
          builder: () => new SplashScreen(
              seconds: 2,
              navigateAfterSeconds: (userLoggedIn
                  // ? HomeScreen()
                  ? MainScreen(
                      selectedIndex: 0,
                    )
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
=======
        debugShowCheckedModeBanner: false,
        theme: new ThemeData(fontFamily: 'Raleway'),
        home: ScreenUtilInit(
            designSize: Size(414, 896),
            builder: () => new SplashScreen(
                seconds: 2,
                navigateAfterSeconds: (userLoggedIn
                    // ? HomeScreen()
                    ? MainScreen(
                        selectedIndex: 0,
                      )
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
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
