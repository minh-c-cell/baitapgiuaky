import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String title;

  DetailScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "Đây là hướng dẫn chi tiết cho: $title",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}