// @dart=2.9
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:komavo_seller/utils/buttons.dart';
import '../../utils/variables.dart';
import '../../screens/screen2.dart';
import 'package:http/http.dart' as http;
import '../../utils/shared_preferences.dart';
import 'add_menu_item.dart';

class MenuPage extends StatefulWidget {
  final Function onAddMenuItem;
  MenuPage({Key key, this.onAddMenuItem}) : super(key: key);

  @override
  _MenuPageState createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  Future<List<dynamic>> fetchMenuItem() async {
    var userId = await MySharedPreferences.instance.getStringValue('id');
    var response =
        await http.get(Uri.parse(baseURL + '/business/menu/$userId'));
    print(json.decode(response.body));
    return json.decode(response.body)['data'];
  }

  String _image(dynamic menuItem) {
    return menuItem['image'];
  }

  String _name(dynamic menuItem) {
    return menuItem['name'];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
          color: Color(0xffeeeeee),
          boxShadow: [
            new BoxShadow(
              color: Colors.black,
              offset: Offset(0, 2),
              blurRadius: 20.0,
            )
          ],
        ),
        height: double.infinity,
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(height: 50),
          Container(
            padding: EdgeInsets.all(30),
            child: Row(
              children: [
                Text('Menu',
                    style:
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                Spacer(),
                CustomButton(buttonText: 'Add item', type: 'primary', callback: widget.onAddMenuItem, icon: Icon(Feather.plus))
                // Icon(Feather.plus)
              ],
            ),
          ),
          // ElevatedButton(
          //   onPressed: widget.onNext,
          //   child: Text('Go to next screen'),
          // ),
          SingleChildScrollView(
            child: FutureBuilder<List<dynamic>>(
                future: fetchMenuItem(),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  if (snapshot.data.length == 0) {
                    return Container(
                        margin: EdgeInsets.only(top: 200),
                        child: Column(
                          children: [
                            Image.asset('assets/images/no-menu-item.png', width: 200),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 80, vertical: 20),
                              child: Center(
                                child: Text('No menu items... yet! Try adding items by pressing the below button or on the right corner', 
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 25)
                                ),
                              ),
                            ),
                            Center(
                              child: CustomButton(buttonText: 'Add menu item', type: 'primary', callback: widget.onAddMenuItem, icon: Icon(Feather.plus)),
                            )
                          ],
                        ));
                  }
                  if (snapshot.hasData) {
                    return ListView.builder(
                        padding: EdgeInsets.all(10),
                        itemBuilder: (BuildContext context, int index) {
                          return Card(
                            child: Text(_name(snapshot.data[index])),
                          );
                        });
                  } else {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                }),
          ),
        ]));
  }
}
