
import 'package:flutter/foundation.dart';
import 'features/home/view/screen/home_screen.dart';
import 'features/home/view/screen/screen_2.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

import 'features/home/view/screen/splashScreen.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => MyApp(), // Wrap your app
  ),
);

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home:  splashScreen(),
    );
  }
}
class PageHome extends StatefulWidget {
  PageHome({super.key});

  @override
  State<PageHome> createState() => _PageHomeState();
}

class _PageHomeState extends State<PageHome> {
  List<Widget>Pages=[
    HomeScreen(),

    My(),
  ];

  int currentIndex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:BottomNavigationBar(
        onTap:(val){
          setState(() {
          });
          currentIndex=val;
        },

        currentIndex: currentIndex, items: [

        BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black),  label:"Home",),
        BottomNavigationBarItem(icon: Icon(Icons.search,color: Colors.black),  label:"Search",),

      ],


      ),
      body: Pages[currentIndex],
    );
  }
}












