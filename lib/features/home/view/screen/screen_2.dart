import 'package:flutter/material.dart';

class My extends StatelessWidget {
  const My({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Image.asset("assets/images/img_3.png"),
          Text("Dr. Crownover"),
          Icon(Icons.favorite,color: Colors.red,)
        ],
      ),
    );
  }
}
