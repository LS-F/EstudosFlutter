import 'package:flutter/material.dart';
import 'package:playgroundflutter/screens/HomePage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _telaInicial();
    super.initState();
    
  }
  
  _telaInicial() async {
    await Future.delayed(const Duration(milliseconds: 4000),(){});
    Navigator.push(context, MaterialPageRoute(builder: (context)=> const Homepage()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset("assets/images/logo_CineList.png"),
      ),
    );
  }
}

