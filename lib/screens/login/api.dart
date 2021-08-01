import '../../variables.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

fetchAlbum(phone) async {
  final response = await http.post(
    Uri.parse(baseURL + '/auth/login'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, String>{'user_type': 'business', 'phone': phone}),
  );

  if (response.statusCode == 200) {
    final temp = jsonDecode(response.body);
    print(temp);
    return true;
    // return Album.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load album');
  }
}

apiSendOTP(phone) async {
  return await fetchAlbum(phone);
}

class Album {
  final int userId;
  final int id;
  final String title;

  Album({
    required this.userId,
    required this.id,
    required this.title,
  });

  factory Album.fromJson(Map<String, dynamic> json) {
    return Album(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
    );
  }
}
