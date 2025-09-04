
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String x = "Start";
  double border = 30;
  double hight = 100;
  double width = 150;
  Color color = Colors.blue;
  Color appBarColor = Colors.teal; // لون الـ AppBar

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor, // نربط اللون هنا
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          )
        ],
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: hight,
                  width: width,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(border),
                  ),
                  child: Center(
                    child: Text(
                      x,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                IconButton(
                  onPressed: () {
                    hight = 50;
                    width = 120;
                    color = Colors.blue;
                    appBarColor = Colors.blue; // تغيير لون الـ AppBar
                    x = "Home";
                    setState(() {});
                  },
                  icon: const Icon(Icons.home, color: Colors.teal, size: 50),
                ),
                IconButton(
                  onPressed: () {
                    hight = 50;
                    width = 120;
                    color = Colors.indigo;
                    appBarColor = Colors.indigo; // تغيير لون الـ AppBar
                    x = "Face Book";
                    setState(() {});
                  },
                  icon:
                  const Icon(Icons.facebook, color: Colors.teal, size: 50),
                ),
                IconButton(
                  onPressed: () {
                    hight = 50;
                    width = 120;
                    color = Colors.green;
                    appBarColor = Colors.green; // تغيير لون الـ AppBar
                    x = "Search";
                    setState(() {});
                  },
                  icon: const Icon(Icons.search, color: Colors.teal, size: 50),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
