import 'package:flutter/material.dart';
import 'package:playgroundflutter/screens/tela_login.dart';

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
    Navigator.push(context, MaterialPageRoute(builder: (context)=> const TelaLogin()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF65CB65),
      body: Center(
        child: Image.asset("assets/gifs/dwalking.gif"),
      ),
    );
  }
}