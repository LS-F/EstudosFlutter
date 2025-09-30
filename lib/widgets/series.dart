import 'package:flutter/material.dart';

class Series extends StatefulWidget {
  Series({super.key});
  
  @override
  State<Series> createState() => _SeriesState();
}

class _SeriesState extends State<Series> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView(
        children: [
          Text("teste12"),
          Text("teste12"),
          Text("teste12"),
          Text("teste12"),
          Text("teste12"),
        ],
      ),
    );
  }
}