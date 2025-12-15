import 'package:flutter/material.dart';
import 'dart:math'; 

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key}); 

  @override

  State<ChangeColorApp> createState() => _ChangeColorAppState(); 
}

class _ChangeColorAppState extends State<ChangeColorApp> {

  Color bgColor = Colors.black; 
  

  List<Color> colorList = [
    Colors.pink,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.brown,
    Colors.cyan,
  ];
  

  final Random _random = Random(); 

  @override
  void initState() {
    super.initState();
 
    bgColor = Colors.pink; 
  }


  void _changeRandomColor(){
    setState(() {
  
      bgColor = colorList[_random.nextInt(colorList.length)]; 
    });
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Ứng dụng Đổi màu nền"),
      centerTitle: true,
      backgroundColor: Colors.teal,
    ),
    body: Container(
      color: bgColor, 
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Màu hiện tại",
            style: TextStyle(fontSize: 22, color: Colors.white),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _changeRandomColor,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            ),
            child: const Text("Đổi màu"),
          ),
        ],
      ),
    ),
  );
}
}