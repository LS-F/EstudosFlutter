import 'package:flutter/material.dart';

class Movies extends StatefulWidget {
  Movies({super.key});
  
  @override
  State<Movies> createState() => _MoviesState();
}

class _MoviesState extends State<Movies> {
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