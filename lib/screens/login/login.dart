import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import './api.dart';
import '../../variables.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final phoneNumberController = TextEditingController();
    return Scaffold(
      backgroundColor: primaryColor,
      body: Container(
        alignment: Alignment.center,
        child: Column(
          children: [
            SizedBox(height: 250),
            Container(
                child: Image.asset('assets/images/komavo_secondary.png',
                    width: 300)),
            SizedBox(height: 70),
            Container(
                padding: EdgeInsets.all(50),
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: Center(
                        child: TextFormField(
                      controller: phoneNumberController,
                      style: TextStyle(
                          fontSize: 30,
                          color: Color(0xff666666),
                          letterSpacing: 3),
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        new LengthLimitingTextInputFormatter(10),
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]|10'))
                      ],
                      decoration: InputDecoration(
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(
                            'assets/images/india_flag.png',
                            width: 20,
                            height: 20,
                            fit: BoxFit.fill,
                          ),
                        ),
                        prefixText: '+91   ',
                        prefixStyle:
                            TextStyle(color: Color(0xff999999), fontSize: 20),
                        // icon: Image.asset(name),
                        hintText: 'Phone Number',
                        hintStyle:
                            TextStyle(fontSize: 20, color: Color(0xffaaaaaa)),
                        contentPadding: EdgeInsets.all(10),
                        border: InputBorder.none,
                      ),
                      onSaved: (String? value) {
                        // This optional block of code can be used to run
                        // code when the user saves the form.
                      },
                      validator: (String? value) {
                        return (value != null && value.contains('@'))
                            ? 'Do not use the @ char.'
                            : null;
                      },
                    )))),
            SizedBox(height: 30),
            Directionality(
              textDirection: TextDirection.rtl,
              child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      primary: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20))),
                  onPressed: () {
                    apiSendOTP(phoneNumberController.text);
                  },
                  label: Text('Send OTP',
                      style: TextStyle(color: Color(0xff666666), fontSize: 25)),
                  icon: Icon(
                    Icons.navigate_before_rounded,
                    color: primaryColor,
                  )),
            )
          ],
        ),
      ),
    );
  }
}
