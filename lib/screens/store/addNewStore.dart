import 'dart:ffi';
import 'dart:io';
import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:komavo_seller/utils/buttons.dart';
import 'package:komavo_seller/utils/variables.dart';
import 'package:flutter/cupertino.dart';

class AddNewStore extends StatefulWidget {
  const AddNewStore({Key? key}) : super(key: key);

  @override
  _AddNewStoreState createState() => _AddNewStoreState();
}

class _AddNewStoreState extends State<AddNewStore> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffeeeeee),
      body: Container(
        padding: EdgeInsets.all(30),
        child: Column(children: [
          SizedBox(height: 50),
          Container(
            child: Row(
              children: [
                Text('Add your store',
                    style: TextStyle(
                        fontSize: 30,
                        fontFamily: 'Raleway',
                        color: primaryColor)),
              ],
            ),
          ),
          Column(
            children: <Widget>[
              SizedBox(height: 30),
              Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Image.asset('assets/images/store-placeholder.png',
                      width: double.infinity)),

              // file == null ? Text('No Image Selected') : Image.file(file)
            ],
          ),
        ]),
      ),
    );
  }
}
