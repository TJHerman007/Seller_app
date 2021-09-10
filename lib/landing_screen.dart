import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'utils/variables.dart';
import 'utils/buttons.dart';
import 'screens/login/login.dart';
import 'screens/apply/applyAccount.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        backgroundColor: primaryColor,
        body: SingleChildScrollView(
          child: Container(
            alignment: Alignment.center,
            child: Column(
              children: [
                SizedBox(height: 150),
                Container(
                  padding: EdgeInsets.all(20),
                  child: Image.asset('assets/images/landing-hero.png'),
                ),
                Container(
                  padding: EdgeInsets.all(30),
                  color: primaryColor,
                  child: Column(
                    children: [
                      Image.asset('assets/images/komavo_secondary.png',
                          width: 250),
                      SizedBox(height: 50),
                      CustomButton(
                        buttonText: 'I have an account',
                        type: 'secondary',
                        icon: Icon(Feather.chevron_right),
                        callback: () => {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          ),
                        },
                      ),
                      SizedBox(height: 20),
                      CustomButton(
                        buttonText: 'I want to apply',
                        type: 'secondary',
                        icon: Icon(Feather.chevron_right),
                        callback: () => {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ApplyAccount(),
                            ),
                          ),
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
