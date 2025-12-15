import 'package:drawer_flutter/new_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:drawer_flutter/home_screen.dart  ';
import 'package:drawer_flutter/myhome.dart';
import 'package:drawer_flutter/mypiace.dart'; 
import 'package:drawer_flutter/home_page.dart'; 
import 'package:drawer_flutter/my_classroom.dart'; 
import 'package:drawer_flutter/my_classroom.dart'; 
import 'package:drawer_flutter/hotel_list_page.dart'; 
import 'package:drawer_flutter/login_form_app.dart'; 
import 'package:drawer_flutter/change_color_app.dart'; 
import 'package:drawer_flutter/registration_form_app.dart'; 
import 'package:drawer_flutter/counter_app.dart';
import 'package:drawer_flutter/countdown_app.dart'; 
import 'package:drawer_flutter/my_product.dart'; 
import 'package:drawer_flutter/login_screen.dart';  

class ExamplePage extends StatelessWidget {
  ExamplePage({super.key});

  final List<Map<String, Widget>> pages = [
    {'Hello': HomeScreen()},
    {'AxisAlignment': MyLab()},
    {'Sahara': MyHome()},   
    {'Picture Place': HomePage()},
    {'MyClassroom': MyClassroom()},
    {'MyTravel': HotelListPage()},
    {'ChangeColor': ChangeColorApp()},
    {'CountNumber': CounterApp()},
    {'TimerApp': CountdownApp()},
    {'LoginApp': LoginFormApp()},
    {'RegisterApp': RegistrationFormApp()},
    {'MyProducts':  MyProduct()},
    {'ArticlePage': NewsListScreen()},
    {'LoginToken': LoginScreen()},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[200],
        title: const Text("Bài Kiểm tra"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Danh sách bài',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

            for (int i = 0; i < pages.length; i++)
              ListTile(
                leading: Text('Bài ${i + 1}', style: TextStyle(fontSize: 20)),
                title: Text(pages[i].keys.first),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => pages[i].values.first),
                  );
                },
              ),
          ],
        ),
      ),
      body: const Center(child: Text('Chọn bài trong Drawer')),
    );
  }
}   