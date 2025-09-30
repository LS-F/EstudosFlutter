import 'package:flutter/material.dart';
import 'package:playgroundflutter/screens/window2.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center, 
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  height: 40,
                  width: 360,
                  child: TextFormField(
                     decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                      hintText: "Buscar"
                     ),
                  ),
                ),
                IconButton(
                  onPressed:(){}, 
                  icon: Icon(Icons.search),
                  iconSize: 20,
                ),
              ],
            ),
          ),
          Expanded(
            child: Window2()),
        ],
      ),
    );
  }
}