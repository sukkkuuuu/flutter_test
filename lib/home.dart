import 'package:f_test/widgets/c_bottom_nav.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(child: Text("Hello"))),
      bottomNavigationBar: BottomNavigate(),
    );
  }
}
