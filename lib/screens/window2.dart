import 'package:flutter/material.dart';
import 'package:playgroundflutter/widgets/movies.dart';
import 'package:playgroundflutter/widgets/series.dart';
import 'package:playgroundflutter/widgets/topList.dart';

class Window2 extends StatelessWidget {
  const Window2({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: AppBar(
            automaticallyImplyLeading: false, 
            // title: Text("Teste de Abas"),         
            bottom: TabBar(tabs: <Widget>[
              Tab(text: "TopList"),
              Tab(text: "Series"),
              Tab(text: "Movies"),
            ],
          ),
          ),
        ),
        body: TabBarView(
          children:<Widget>[
            Toplist(),
            Series(),
            Movies()
          ],
        ),
      ),
    );
  }
}