import 'package:flutter/material.dart';
import 'detail_screen.dart';

class ListScreen extends StatelessWidget {
  final List<String> guides = [
    "Sửa quạt",
    "Sửa nồi cơm",
    "Sửa TV",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Danh sách hướng dẫn")),
      body: ListView.builder(
        itemCount: guides.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(guides[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    title: guides[index],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}