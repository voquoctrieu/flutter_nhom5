import 'package:flutter/material.dart';

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(
      children: [
        block1(),
        block2(),
        block3(),
        block4()
      ],
    );
  }

  Widget block1() {
    var src =
        'https://cdnphoto.dantri.com.vn/V_rzTznNCAYsElIqgrsewJkoIdc=/thumb_w/1020/2022/06/20/co-gi-trong-thap-dong-ho-dat-do-chinh-xac-tung-giay-suot-hon-150-namdocx-1655735472674.jpeg';
    return Image.network(src);
  }

  Widget block2() {
  return Padding(
    padding: const EdgeInsets.all(18.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hoang mạc Sahara", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),
            Text("Phía Bắc Châu phi", style: TextStyle(color: Colors.grey),),
          ],
        ),
        Row(
          children: [
            Icon(Icons.star, color: Colors.red),
            Text("41"),
          ],
        ),
      ],
    ),
  );
}
Widget block3(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Column(
        children: [
          Icon(Icons.phone, color: Colors.blue),
          Text("CALL"),
        ],
      ),
      Column(
        children: [
          Icon(Icons.near_me, color: Colors.blue),
          Text("Router"),
        ],
      ),
      Column(
        children: [
          Icon(Icons.share, color: Colors.blue),
          Text("Share"),
        ],
      ),
    ],
  );
}

  Widget block4() {
    var str =
        "Tháp đồng hồ là một loại công trình cụ thể chứa đồng hồ tháp pháo và có một hoặc nhiều mặt đồng hồ trên các bức tường bên ngoài phía trên. Nhiều tháp đồng hồ là các cấu trúc độc lập nhưng chúng cũng có thể liền kề hoặc nằm trên đỉnh của một tòa nhà khác.Tháp đồng hồ là một cảnh tượng phổ biến ở nhiều nơi trên thế giới với một số tòa nhà mang tính biểu tượng. Một ví dụ là tháp Elizabeth ở Luân Đôn (thường được gọi là Big Ben, mặc dù đúng ra tên này chỉ thuộc về tiếng chuông bên trong tòa tháp).";
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Text(str, textAlign: TextAlign.justify),
    );
  }
}
