import 'package:flutter/material.dart';
import 'package:playgroundflutter/apis/api_get_menus.dart';

class MenuRotinas extends StatefulWidget {
  const MenuRotinas({super.key});

  @override
  State<MenuRotinas> createState() => _MenuRotinasState();
}

class _MenuRotinasState extends State<MenuRotinas> {
  final ApiGetMenus apimenus =ApiGetMenus();
  List menus =  apimenus.fGetMenus();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  FutureBuilder(
        future: menus(),
        builder: ())
    );
  }
}