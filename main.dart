import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HomeWork',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'HomeWork for MedRocket'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}


  class _MyHomePageState extends State<MyHomePage> {
  bool isRed = false;

  void _contact() {
    setState(() {
      isRed = !isRed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.lightBlue,
              child: Icon(
                Icons.person_rounded,
                size: 90,
                color: Colors.white
              ),
            ),
            const SizedBox(height: 20),
            const Text('Николай Евдокимов',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 50),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.email, size: 25),
                      const SizedBox(width: 10),
                      Text("nikolakola2003@mail.ru", style: TextStyle(fontSize: 15, color: isRed ? Colors.red : Colors.black)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.phone, size: 25),
                      SizedBox(width: 10),
                      Text("+7 918 461 92 88", style: TextStyle(fontSize: 15, color: isRed ? Colors.red : Colors.black)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(onPressed: _contact,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
              ),
              child: const Text('Свяжитесь со мной', style: TextStyle(color:Colors.white,fontSize: 20), )
            )
          ],
        ),
      ),
    );
  }
}
