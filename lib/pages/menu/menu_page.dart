import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:komavo_seller/utils/buttons.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:http/http.dart' as http;

import '../../utils/variables.dart';
import '../../utils/providers.dart';
import '../../screens/screen2.dart';
import '../../utils/shared_preferences.dart';
import 'add_menu_item.dart';
import 'api.dart';

class MenuPage extends StatefulWidget {
  final onAddMenuItem;
  MenuPage({Key? key, required this.onAddMenuItem}) : super(key: key);

  @override
  _MenuPageState createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String _image(dynamic menuItem) {
    if (menuItem['image'] == null) {
      return '';
    }
    return menuItem['image'];
  }

  String _name(dynamic menuItem) {
    return menuItem['name'];
  }

  String _section(dynamic menuItem) {
    if (menuItem['section'] == null) {
      return '';
    }
    return menuItem['section'];
  }

  String _price(dynamic menuItem) {
    return menuItem['price'].toString();
  }

  @override
  Widget build(BuildContext context) {
    return Provider<MenuProvider>(
<<<<<<< HEAD
        create: (_) => MenuProvider(),
        builder: (context, _) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30)),
              color: darkBGColor,
              boxShadow: [
                new BoxShadow(
                  color: Colors.black,
                  offset: Offset(0, 2),
                  blurRadius: 15.0,
                )
              ],
            ),
            width: double.infinity,
            margin: EdgeInsets.only(bottom: 20),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(height: 50),
              Container(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                child: Row(
                  children: [
                    Text('Menu',
                        style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: lightText)),
                    Spacer(),
                    CustomButton(
                        buttonText: 'Add item',
                        type: 'primary',
                        callback: widget.onAddMenuItem,
                        icon: Icon(Feather.plus))
                  ],
                ),
              ),
              Expanded(
                child: FutureBuilder<List<dynamic>>(
                    future: fetchMenuItem(),
                    builder: (BuildContext context, AsyncSnapshot snapshot) {
                      if (snapshot.hasData) {
                        if (snapshot.data.length == 0) {
                          return Container(
                              margin: EdgeInsets.only(top: 100),
                              child: Column(
                                children: [
                                  Image.asset('assets/images/no-menu.png',
                                      width: 200),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 80, vertical: 20),
                                    child: Center(
                                      child: Text(
                                          'No menu items... yet! Try adding items by pressing the below button',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(fontSize: 25)),
                                    ),
                                  ),
                                  Center(
                                    child: CustomButton(
                                        buttonText: 'Add menu item',
                                        type: 'primary',
                                        callback: widget.onAddMenuItem,
                                        icon: Icon(Feather.plus)),
                                  )
                                ],
                              ));
                        }
                        return ListView.builder(
                            physics: BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            padding: EdgeInsets.all(30),
                            itemCount: snapshot.data.length,
                            itemBuilder: (BuildContext context, int index) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 20),
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  // color: Color(0xffeeeeee),
                                  color: Color(0xff222222),
                                  boxShadow: [
                                    new BoxShadow(
                                      color: Colors.black,
                                      offset: Offset(0, 2),
                                      blurRadius: 10.0,
                                    )
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: SizedBox(
                                        width: 90,
                                        height: 90,
                                        child: _image(snapshot.data[index]) !=
                                                ''
                                            ? Image.network(
                                                '$s3_prefix${_image(snapshot.data[index])}')
                                            : Image.asset(
                                                'assets/images/item-placeholder.png'),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 100,
                                      child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20, vertical: 10),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(_name(snapshot.data[index]),
                                                  style: TextStyle(
                                                      fontSize: 17,
                                                      color: lightText)),
                                              _section(snapshot.data[index]) !=
                                                      ''
                                                  ? MenuSectionBadge(
                                                      badgeText: _section(
                                                          snapshot.data[index]))
                                                  : Container(),
                                              SizedBox(height: 5),
                                              Text(
                                                '\u{20B9} ${_price(snapshot.data[index])}',
                                                style: TextStyle(
                                                    fontSize: 25,
                                                    color: lightText),
                                              )
                                            ],
                                          )),
                                    )
                                  ],
                                ),
                              );
                            });
                      }
                      return Container();
                    }),
              ),
            ]),
          );
        });
=======
      create: (_) => MenuProvider(),
      builder: (context, _) {
        return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
          color: darkBGColor,
          boxShadow: [
            new BoxShadow(
              color: Colors.black,
              offset: Offset(0, 2),
              blurRadius: 15.0,
            )
          ],
        ),
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(height: 50),
          Container(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
            child: Row(
              children: [
                Text('Menu',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: lightText)),
                Spacer(),
                CustomButton(
                    buttonText: 'Add item',
                    type: 'primary',
                    callback: widget.onAddMenuItem,
                    icon: Icon(Feather.plus))
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
                future: fetchMenuItem(),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data.length == 0) {
                      return Container(
                          margin: EdgeInsets.only(top: 200),
                          child: Column(
                            children: [
                              Image.asset('assets/images/no-menu.png',
                                  width: 200),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 80, vertical: 20),
                                child: Center(
                                  child: Text(
                                      'No menu items... yet! Try adding items by pressing the below button',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 25)),
                                ),
                              ),
                              Center(
                                child: CustomButton(
                                    buttonText: 'Add menu item',
                                    type: 'primary',
                                    callback: widget.onAddMenuItem,
                                    icon: Icon(Feather.plus)),
                              )
                            ],
                          ));
                    }
                    return ListView.builder(
                        physics: BouncingScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        padding: EdgeInsets.all(30),
                        itemCount: snapshot.data.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Container(
                            margin: EdgeInsets.only(bottom: 20),
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              // color: Color(0xffeeeeee),
                              color: Color(0xff222222),
                              boxShadow: [
                                new BoxShadow(
                                  color: Colors.black,
                                  offset: Offset(0, 2),
                                  blurRadius: 10.0,
                                )
                              ],
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: SizedBox(
                                    width: 100,
                                    height: 100,
                                    child: _image(snapshot.data[index]) != ''
                                        ? Image.network(
                                            '$s3_prefix${_image(snapshot.data[index])}')
                                        : Image.asset(
                                            'assets/images/item-placeholder.png'),
                                  ),
                                ),
                                SizedBox(
                                  height: 100,
                                  child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 10),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(_name(snapshot.data[index]),
                                              style: TextStyle(
                                                  fontSize: 17,
                                                  color: lightText)),
                                          _section(snapshot.data[index]) != ''
                                              ? MenuSectionBadge(
                                                  badgeText: _section(
                                                      snapshot.data[index]))
                                              : Container(),
                                          SizedBox(height: 7),
                                          Text(
                                            '\u{20B9} ${_price(snapshot.data[index])}',
                                            style: TextStyle(
                                                fontSize: 25, color: lightText),
                                          )
                                        ],
                                      )),
                                )
                              ],
                            ),
                          );
                        });
                  }
                  return Container();
                }),
          ),
        ]),
      );
      });
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
  }
}

class MenuSectionBadge extends StatelessWidget {
  final badgeText;

  MenuSectionBadge({Key? key, required this.badgeText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(top: 5),
        padding: EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            color: primaryColor),
        child: Text(
          badgeText,
          style: TextStyle(color: Colors.white),
        ));
  }
}
