import '../../utils/variables.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../utils/shared_preferences.dart';

Future<MenuItem> fetchStoreDetails() async {
  var userId = await MySharedPreferences.instance.getStringValue('id');
  final response = await http.get(Uri.parse(baseURL + '/business/menu/$userId'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      });
  if (response.statusCode == 200) {
    final res = jsonDecode(response.body);
    print(res['data']);
    return MenuItem.fromJson(res['data']);
    // return Album.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load self details');
  }
}

class MenuItem {
  final int id;
  final String image;
  final String name;
  final String description;
  final int price;

  MenuItem({
    required this.id,
    required this.image,
    required this.name,
    required this.description,
    required this.price,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      description: json['descrpition'],
      price: json['price'],
    );
  }
}
