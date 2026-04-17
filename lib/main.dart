import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Repair Guide',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: RepairListPage(),
    );
  }
}

class RepairListPage extends StatelessWidget {
  final List<Map<String, dynamic>> items = [
    {"title": "Sửa quạt", "icon": Icons.air},
    {"title": "Sửa nồi cơm", "icon": Icons.rice_bowl},
    {"title": "Sửa TV", "icon": Icons.tv},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Danh sách hướng dẫn"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),

              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Icon(items[index]["icon"], color: Colors.blue),
              ),

              title: Text(
                items[index]["title"],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              trailing: Icon(Icons.arrow_forward_ios, size: 16),

              // ✅ QUAN TRỌNG: BẤM ĐƯỢC Ở ĐÂY
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      title: items[index]["title"],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String title;

  DetailPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Text(
          "Nội dung hướng dẫn $title",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}