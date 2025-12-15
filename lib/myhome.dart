import 'package:flutter/material.dart';

class MyLab extends StatelessWidget {
  const MyLab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }

  Widget myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        Text(
          'Hello World',
          style: TextStyle(color: Colors.red, fontSize: 40),
        ),
        Icon(
          Icons.heart_broken,
          color: Colors.pink,
          size: 150,
        ),
        Text(
          "Chúng tôi là lớp LTDĐ - Nhóm 5",
          style: TextStyle(color: Colors.blue, fontSize: 20),
        ),
      ],
    );
  }
}
