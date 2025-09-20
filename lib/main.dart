import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:playgroundflutter/widgets/splash_screen.dart';
import 'package:playgroundflutter/model/authprovider.dart';

void main()  {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child:
      const MyApp()
    ),                                          
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF65CB65)),
        useMaterial3: true,
      ),
      home: Container(
        child: const SplashScreen(),
      )
    );
  }
}


