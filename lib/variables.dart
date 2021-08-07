import 'package:flutter/material.dart'; //no need of materia.dart
import 'package:shared_preferences/shared_preferences.dart';

final primaryColor = Color(0xfffa4248);
final baseURL = 'https://komavo.in/v1';

checkAccessToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  if (prefs.containsKey('accessToken'))
    return true;
  else
    return false;
}

setValues(accessToken, userId, firstName, lastName, phone) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString('accessToken', accessToken);
  await prefs.setInt('userId', userId);
  await prefs.setString('firstName', firstName);
  await prefs.setString('lastName', lastName);
  await prefs.setString('phone', phone);
}

getAccessToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('accessToken');
}

getUserId() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getInt('userId');
}

getFirstName() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('firstName');
}

getLastName() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('lastName');
}

getPhone() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('phone');
}
