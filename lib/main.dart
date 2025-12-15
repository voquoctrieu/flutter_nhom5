import 'package:flutter/material.dart';
import 'example.dart'; // 1. Import file bạn vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Tắt chữ Debug
      title: 'Tổng Hợp Bài Tập',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // 2. Gọi màn hình ExamplePage của bạn làm màn hình chính
      home: ExamplePage(), 
    );
  }
}