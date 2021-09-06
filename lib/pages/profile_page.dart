import 'package:flutter/material.dart';
import '';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: Column(
          children: [
            SizedBox(
              height: 300,
            ),
            Text(
              'Coming Soon',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 30,
                fontFamily: 'Raleway',
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              'Our developers are working on it',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 15,
                fontFamily: 'Raleway',
              ),
            ),
            SizedBox(
              height: 300,
            ),
            Text(
              'App version : Beta \(1.0.0\)',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 15,
              ),
            )
          ],
        ),
      ),
    );
  }
}
