import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:komavo_seller/utils/variables.dart';

updateMenu(bool inStock, itemId, itemName, itemPrice, itemCategory, imageBase64,
    imageMime) async {
  final response = await http.patch(Uri.parse(baseURL + '/business/menu-item'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        'image_mime': imageMime,
        'image_base64': imageBase64,
        'name': itemName,
        'price': itemPrice,
        'item_id': itemId,
        'in_stock': inStock,
        'section': itemCategory,
      }));
  if (response.statusCode == 200) {
    final res = jsonDecode(response.body);
    print(res);

    return true;

    // return Album.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to update menu item');
  }
}
