import 'dart:convert';
import 'package:playgroundflutter/model/get_menus_model.dart';
import 'package:http/http.dart' as http;

class ApiGetMenus {
    final _baseURL = 'http://localhost:9971/rest/wsmenus'; 
    Future <List<GetMenus>>fGetMenus(String token) async{

        try{
            http.Response response = await http.get(Uri.parse(_baseURL),
            headers:<String, String> {
                    'Accept': 'application/json',
                    'Authorization': 'Bearer $token',
                },
            );

            if(response.statusCode != 200){
                print('fGetProds StastusCode: ${response.statusCode}');
                return [];
            }else{
                var json = jsonDecode(utf8.decode(response.bodyBytes));

                List<GetMenus> Menus = [];
                for (var n in json) {
                  Menus.add(GetMenus.fromJson(n));
                }
                return Menus;
            }   
        }catch(e){
            print('fGetProds StastusCode: ${e.toString()}');
            return [ ];
        }
    }
}