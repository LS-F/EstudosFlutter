import 'package:flutter/material.dart';
import 'package:playgroundflutter/apis/api_get_menus.dart';
import 'package:playgroundflutter/model/get_menus_model.dart';
import 'package:playgroundflutter/model/authprovider.dart';
import 'package:provider/provider.dart';


class MenuRotinas extends StatefulWidget {
  final String token;
  const MenuRotinas({super.key, required this.token});

  @override
  State<MenuRotinas> createState() => _MenuRotinasState();
}

class _MenuRotinasState extends State<MenuRotinas> {
  
  @override
 Widget build(BuildContext context) {
  final ApiGetMenus apimenus =ApiGetMenus();
  final token = Provider.of<AuthProvider>(context).token;
    return Scaffold(
      appBar: AppBar(
        
      ),
      body: FutureBuilder<List<GetMenus>>(
        future: apimenus.fGetMenus(token!), // chama a API
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: Text("Carregando..."));
          } else if (snapshot.hasError) {
            return Center(child: Text("Erro: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("Nenhum menu encontrado"));
          } else {
            // Aqui já tem dados
            var menus = snapshot.data!;
            return ListView.builder(
              itemCount: menus.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius:BorderRadius.circular(7),
                      border: Border.all(
                        color: Colors.black
                      )
                    ),
                    child: ListTile(
                      title: Text(menus[index].descMenu,
                      style: TextStyle(
                        
                      ),
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}