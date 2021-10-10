import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:komavo_seller/pages/menu/edit/api.dart';
import 'package:komavo_seller/utils/buttons.dart';
import 'package:komavo_seller/utils/variables.dart';
import 'package:mime/mime.dart';
import 'package:select_form_field/select_form_field.dart';

class EditMenu extends StatefulWidget {
  final itemId;
  final itemName;

  final inStock;
  final itemPrice;
  final itemCategory;

  const EditMenu({
    required this.itemId,
    required this.itemName,
    required this.inStock,
    required this.itemPrice,
    required this.itemCategory,
  });

  @override
  _EditMenuState createState() => _EditMenuState();
}

class _EditMenuState extends State<EditMenu> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  String? _selectedCategory;
  bool isLoading = false;
  String imagePath = "";

  final picker = ImagePicker();
  List<Map<String, dynamic>>? _categories;
  final _formKey = GlobalKey<FormState>();

  fetchCategories() async {
    var response =
        await http.get(Uri.parse(baseURL + '/business/menu-section'));
    setState(() {
      _categories = (jsonDecode(response.body)["data"] as List)
          .map((e) => e as Map<String, dynamic>)
          .toList();
    });
    return true;
  }

  @override
  void initState() {
    super.initState();
    fetchCategories();
    nameController = TextEditingController(text: widget.itemName);
    priceController = TextEditingController(text: widget.itemPrice.toString());
  }

  sendEditMenuItem() async {
    setState(() {
      isLoading = true;
    });
    var imageMime = null;
    var image64 = null;
    if (imagePath != '') {
      image64 = base64Encode(File(imagePath).readAsBytesSync());
      imageMime = lookupMimeType(imagePath);
    }
    var res = await updateMenu(
      widget.itemId,
      widget.inStock,
      '',
      '',
      nameController.text,
      priceController.text,
      widget.itemCategory,
    );
    print(widget.inStock.toString());
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 1,
        itemBuilder: (context, snapshot) {
          return Container(
            color: Color(0xff111111),
            padding: EdgeInsets.symmetric(
              vertical: 20,
              horizontal: 20,
            ),
            height: 700,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 15,
                ),
                Container(
                  child: Text(
                    'Name :  ${widget.itemName.toString()}',
                    style: TextStyle(
                        color: primaryColor,
                        fontSize: 16,
                        fontFamily: 'assets/fonts/raleway.ttf'),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xff222222),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Center(
                        child: TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This is required';
                        }
                        return null;
                      },
                      textAlign: TextAlign.left,
                      controller: nameController,
                      style: TextStyle(fontSize: 20, color: lightText),
                      decoration: InputDecoration(
                        labelStyle: TextStyle(color: primaryColor),
                        hintText: 'New Name',
                        hintStyle:
                            TextStyle(fontSize: 20, color: Color(0xff666666)),
                        contentPadding: EdgeInsets.all(10),
                        border: InputBorder.none,
                      ),
                      onSaved: (String? value) {},
                    ))),
                SizedBox(
                  height: 20,
                ),
                Container(
                  child: Text(
                    'Price :  \u{20B9} ${widget.itemPrice.toString()}',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xff222222),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Center(
                        child: TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This is required';
                        }
                        return null;
                      },
                      textAlign: TextAlign.left,
                      controller: priceController,
                      style: TextStyle(fontSize: 20, color: lightText),
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        new LengthLimitingTextInputFormatter(10),
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]|10'))
                      ],
                      decoration: InputDecoration(
                        labelStyle: TextStyle(color: primaryColor),
                        hintText: 'New Price',
                        hintStyle:
                            TextStyle(fontSize: 20, color: Color(0xff666666)),
                        contentPadding: EdgeInsets.all(10),
                        border: InputBorder.none,
                      ),
                      onSaved: (String? value) {},
                    ))),
                SizedBox(
                  height: 30,
                ),
                isLoading
                    ? Container(
                        alignment: Alignment.centerRight,
                        child: CustomButton(
                            buttonText: 'Please wait...',
                            type: 'primary',
                            callback: () {},
                            icon: Icon(Feather.loader)),
                      )
                    : Container(
                        alignment: Alignment.centerRight,
                        child: CustomButton(
                          buttonText: 'Add item',
                          type: 'primary',
                          callback: () {
                            sendEditMenuItem();
                          },
                          icon: Icon(Feather.check),
                        ),
                      )
              ],
            ),
          );
        });
  }
}
