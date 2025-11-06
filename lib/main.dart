import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DefaultTitle',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: InfoResident(title: 'SeneTeranga'),
    );
  }
}

class InfoResident extends StatelessWidget {
  final String title;
  const InfoResident({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
      ),
      body: Center(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          children: [
            SizedBox(
              width: 200,
              child: Column(children: [
                Text('Ibrahima SENE',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        letterSpacing: 1.5,
                        fontFamily: 'Arial')),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.rectangle(
                          borderRadius: BorderRadius.circular(10))),
                  child: Text('Actif',
                      style: TextStyle(
                        color: Color(0xff030303),
                        letterSpacing: 1.5,
                      )),
                )
              ]),
            ),
            // Spacer(),
            SizedBox(
              height: 30,
            ),
            SizedBox(
                width: double.infinity,
                child: Expanded(
                  child: TextButton.icon(
                      style: TextButton.styleFrom(
                          backgroundColor: Color(0xffb8b6b6),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      icon: const Icon(Icons.edit, color: Colors.black),
                      onPressed: null,
                      label: const Text('Modifier',
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold))),
                ))
          ],
        ),
      )),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Text(
          'Welcome',
        ),
      ),
    );
  }
}
