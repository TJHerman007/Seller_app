import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddMenuItem extends StatefulWidget {
  const AddMenuItem({ Key? key }) : super(key: key);

  @override
  _AddMenuItemState createState() => _AddMenuItemState();
}

class _AddMenuItemState extends State<AddMenuItem> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(child: Text('add new item'),)
      ),
    );
  }
}