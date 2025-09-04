import 'package:flutter/material.dart';
import '../../model/model.dart';
import '../widget/custum_widget_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Find Doctors"),
        centerTitle: false,),
      drawer: Drawer(
        child: Column(spacing: 20,
          children: [
            SizedBox(height: 100,),
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/img_4.png"),
            ),
            SizedBox(height: 20,),
            Row(spacing: 20,
              children: [
                Icon(Icons.email_outlined),
                Text("Email",style: TextStyle(fontSize: 18),),
              ],
            ),SizedBox(height: 20,),
            Row(spacing: 20,
              children: [
                Icon(Icons.settings),
                Text("Seting",style: TextStyle(fontSize: 18),),
              ],
            ),SizedBox(height: 20,),
            Row(spacing: 20,
              children: [
                Icon(Icons.help),
                Text("Help",style: TextStyle(fontSize: 18),),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){},
      backgroundColor: Colors.grey,
        child: Icon(Icons.edit,color: Colors.white,),
      ),
      body:
      ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: modelList.length,
        itemBuilder: (context, index) {
          return CustomWidgetCard(model: modelList[index]);
        },
      ),
    );
  }
}
