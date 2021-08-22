import 'package:flutter/material.dart';
import '../../utils/variables.dart';
import './api.dart';
import '../home/home.dart';

class CollectName extends StatelessWidget {
  // const CollectName({Key? key}) : super(key: key);
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  void updateName(firstName, lastName) async {
    print("You have entered $firstName $lastName");
    await apiUpdateName(firstName, lastName);
  }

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
                SizedBox(height: 300),
                Container(
                    child: Image.asset('assets/images/komavo_secondary.png',
                        width: 300)),
                SizedBox(height: 50),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    margin: EdgeInsets.only(top: 50, right: 50, left: 50),
                    child: Center(
                        child: TextFormField(
                      textAlign: TextAlign.center,
                      controller: firstNameController,
                      style: TextStyle(fontSize: 20, color: Color(0xff666666)),
                      decoration: InputDecoration(
                        hintText: 'First name',
                        hintStyle:
                            TextStyle(fontSize: 20, color: Color(0xffaaaaaa)),
                        contentPadding: EdgeInsets.all(10),
                        border: InputBorder.none,
                      ),
                      onSaved: (String? value) {
                        // This optional block of code can be used to run
                        // code when the user saves the form.
                      },
                    ))),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    margin: EdgeInsets.only(
                        top: 20, right: 50, left: 50, bottom: 50),
                    child: Center(
                        child: TextFormField(
                      textAlign: TextAlign.center,
                      controller: lastNameController,
                      style: TextStyle(fontSize: 20, color: Color(0xff666666)),
                      decoration: InputDecoration(
                        hintText: 'Last name',
                        hintStyle:
                            TextStyle(fontSize: 20, color: Color(0xffaaaaaa)),
                        contentPadding: EdgeInsets.all(10),
                        border: InputBorder.none,
                      ),
                      onSaved: (String? value) {
                        // This optional block of code can be used to run
                        // code when the user saves the form.
                      },
                    ))),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          primary: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20))),
                      onPressed: () => {
                            updateName(firstNameController.text,
                                lastNameController.text),
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => HomeScreen())),
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //         builder: (context) => HomeScreen()))
                          },
                      label: Text("Let's get started",
                          style: TextStyle(
                              color: Color(0xff666666), fontSize: 20)),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: primaryColor,
                      )),
                ),
                SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
