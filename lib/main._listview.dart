import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // สร้างรายการ 100 ไอเท็ม
    List<String> items = List.generate(100, (i) => 'Item ${i + 1}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 6 - GridView.builder'),
        backgroundColor: Colors.blue,
      ),
      body: GridView.builder(
        // กำหนดจำนวนคอลัมน์ใน Grid
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing:8.0,
          
          crossAxisCount: 3, // กำหนดให้มี 5 คอลัมน์
          childAspectRatio: 1.5, // กำหนดให้ cell กว้างมากกว่าความสูง
          crossAxisSpacing: 1,
        ),
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          // สร้างสีไล่ลำดับจาก 6 สี
          Color cellColor = Colors.teal[100 + (index % 6) * 100]!;
          
          return Container(
            margin: const EdgeInsets.all(4),
            color: cellColor,
            child: Center(
              child: Text(
                items[index],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

