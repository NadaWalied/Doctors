import 'package:flutter/material.dart';

import '../../../../main.dart';
import 'home_screen.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  navTo(){
    Future.delayed(Duration(seconds: 5),
        ()=>Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>PageHome()),
        ),
    );
  }
@override
  void initState() {
navTo();
super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/img_8.png"),
          Center(child: Text("Doctor Hunt",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w700),))
          ],
        ),
      ),
    );
  }
}
