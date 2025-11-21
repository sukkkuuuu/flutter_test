import 'package:flutter/material.dart';

class BottomNavigate extends StatelessWidget {
  const BottomNavigate({super.key});

  @override
  Widget build(BuildContext context) {
    return 
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Text("카테고리")
          ],
          
        ),
        Column(
          children: [
            Text("이벤트")
          ],  
        ),
        Column(
          children: [
            Text("홈")
          ],
          
        ),
        Column(
          children: [
            Text("찜")
          ],
          
        ),
        Column(
          children: [
            Text("마이페이지")
          ],
          
        ),
      ],
    );
  }
}